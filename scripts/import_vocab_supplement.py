"""
Incremental Japanese Vocabulary Supplement Importer (Schema V13+)
-----------------------------------------------------------------
Nạp bổ sung từ vựng tiếng Nhật (JSON) vào MySQL mà KHÔNG ghi đè dữ liệu hiện có,
không hardcode ID, tự động bỏ qua các mục đã tồn tại (idempotent), đồng thời
cập nhật bảng `dictionary_search_index` để tìm kiếm hoạt động ngay lập tức.

Cách dùng:
  1. Sinh file SQL tái sử dụng (dùng LAST_INSERT_ID() an toàn cho mọi DB):
     python scripts/import_vocab_supplement.py --output scripts/seed_jmdict_supplement.sql

  2. Sinh file SQL VÀ nạp trực tiếp vào MySQL (đọc DB_PASSWORD hoặc nhập tương tác):
     python scripts/import_vocab_supplement.py --direct
"""

import argparse
import json
import os
import re
import sys
import unicodedata
from pathlib import Path
from typing import Any, Dict, List, Optional, Sequence, Set, Tuple

SCRIPT_DIR = Path(__file__).resolve().parent
if str(SCRIPT_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPT_DIR))

from import_dictionary import escape_sql, resolve_db_password, resolve_pos_categories

DEFAULT_INPUT = SCRIPT_DIR / "data" / "jmdict_supplement_180.json"
DEFAULT_OUTPUT = SCRIPT_DIR / "seed_jmdict_supplement.sql"

POS_BITMASK = {
    "NOUN": 1,
    "VERB": 2,
    "ADJECTIVE": 4,
    "ADVERB": 8,
    "IDIOM": 16,
    "OTHER": 32,
}


def to_hiragana(text: str) -> str:
    """Convert Katakana characters to Hiragana while preserving choonpu and Kanji."""
    if not text:
        return ""
    out: List[str] = []
    for ch in text:
        code = ord(ch)
        if (0x30A1 <= code <= 0x30F6) or code == 0x30F4:
            out.append(chr(code - 0x60))
        else:
            out.append(ch)
    return "".join(out)


def to_ascii_folded(text: str) -> str:
    """Fold Vietnamese/Latin diacritics to lowercase ASCII (matching VietnameseTextNormalizer)."""
    if not text or not text.strip():
        return ""
    replaced = text.replace("đ", "d").replace("Đ", "D")
    decomposed = unicodedata.normalize("NFD", replaced)
    stripped = "".join(ch for ch in decomposed if unicodedata.category(ch) != "Mn")
    return re.sub(r"\s+", " ", stripped).strip().lower()


def join_unique(values: List[str], sep: str = " ") -> str:
    seen: Set[str] = set()
    ordered: List[str] = []
    for v in values:
        clean = (v or "").strip()
        if clean and clean not in seen:
            seen.add(clean)
            ordered.append(clean)
    return sep.join(ordered)


def _truncate_pos(pos_text: str, max_len: int = 50) -> str:
    clean = (pos_text or "").strip()
    if len(clean) <= max_len:
        return clean
    parts = [p.strip() for p in clean.split(",") if p.strip()]
    acc: List[str] = []
    for part in parts:
        candidate = ", ".join(acc + [part])
        if len(candidate) > max_len:
            break
        acc.append(part)
    return ", ".join(acc) if acc else clean[:max_len]


def normalize_senses(item: Dict[str, Any]) -> List[Dict[str, Any]]:
    """Normalize both legacy 1-sense items and multi-sense JMdict items."""
    raw_senses = item.get("senses")
    if isinstance(raw_senses, list) and raw_senses:
        normalized: List[Dict[str, Any]] = []
        for idx, s in enumerate(raw_senses, start=1):
            raw_pos = s.get("pos") or ""
            pos_cats = resolve_pos_categories({
                "source_id": item.get("source_entry_id"),
                "pos": raw_pos,
                "pos_categories": s.get("pos_categories"),
            })
            meanings = _clean_meanings_dict(s.get("meanings") or {})
            if not meanings:
                continue
            normalized.append({
                "sense_order": int(s.get("sense_order") or idx),
                "pos": _truncate_pos(raw_pos, 50),
                "pos_categories": pos_cats,
                "notes": s.get("notes"),
                "meanings": meanings,
            })
        return normalized

    raw_pos = item.get("pos") or ""
    pos_cats = resolve_pos_categories(item)
    meanings = _clean_meanings_dict(item.get("meanings") or {})
    if not meanings:
        return []
    return [{
        "sense_order": 1,
        "pos": _truncate_pos(raw_pos, 50),
        "pos_categories": pos_cats,
        "notes": item.get("notes"),
        "meanings": meanings,
    }]


def _clean_meanings_dict(raw_meanings: Dict[str, Any]) -> Dict[str, str]:
    cleaned: Dict[str, str] = {}
    for lang, val in raw_meanings.items():
        text = str(val or "").strip()
        if text:
            cleaned[str(lang).strip().lower()] = text
    return cleaned


def build_search_index_fields(
    item: Dict[str, Any],
    pos_cats: Optional[List[str]] = None,
) -> Dict[str, Any]:
    """Compute flattened search index fields matching DictionarySearchIndexServiceImpl."""
    forms = item.get("forms", [])
    readings = item.get("readings", [])
    senses = normalize_senses(item)

    primary_form = next((f["text"] for f in forms if f.get("primary")), forms[0]["text"] if forms else "")
    primary_reading_obj = next((r for r in readings if r.get("primary")), readings[0] if readings else None)
    primary_reading = primary_reading_obj.get("reading", "") if primary_reading_obj else ""
    primary_romaji = primary_reading_obj.get("romaji", "") if primary_reading_obj else ""

    first_meanings = senses[0]["meanings"] if senses else {}
    primary_meaning = (first_meanings.get("vi") or first_meanings.get("en") or "")[:500]

    vi_list = [s["meanings"]["vi"] for s in senses if s["meanings"].get("vi")]
    en_list = [s["meanings"]["en"] for s in senses if s["meanings"].get("en")]
    meanings_vi_text = join_unique(vi_list, "; ")
    meanings_vi_ascii = to_ascii_folded(meanings_vi_text)
    meanings_en_text = join_unique(en_list, "; ")

    forms_text = join_unique([f.get("text", "") for f in forms], " ")
    readings_text = join_unique([r.get("reading", "") for r in readings], " ")
    forms_kana_norm = to_hiragana(forms_text)
    readings_kana_norm = to_hiragana(readings_text)
    romaji_text = join_unique([r.get("romaji", "") for r in readings], " ")

    all_cats: List[str] = list(pos_cats) if pos_cats is not None else [
        cat for s in senses for cat in s["pos_categories"]
    ]
    pos_mask = 0
    for cat in all_cats:
        pos_mask |= POS_BITMASK.get(cat, 0)

    return {
        "jlpt_level": item.get("jlpt"),
        "frequency_rank": item.get("frequency_rank"),
        "pos_mask": pos_mask,
        "primary_form": primary_form,
        "primary_reading": primary_reading,
        "primary_romaji": primary_romaji,
        "primary_meaning": primary_meaning,
        "forms_text": forms_text,
        "readings_text": readings_text,
        "forms_kana_norm": forms_kana_norm,
        "readings_kana_norm": readings_kana_norm,
        "romaji_text": romaji_text,
        "meanings_vi_text": meanings_vi_text,
        "meanings_vi_ascii": meanings_vi_ascii,
        "meanings_en_text": meanings_en_text,
    }


def validate_item(item: Dict[str, Any]) -> None:
    sid = item.get("source_entry_id")
    if not sid:
        raise ValueError("Missing source_entry_id")
    if not item.get("forms"):
        raise ValueError(f"Missing forms for {sid}")
    if not item.get("readings"):
        raise ValueError(f"Missing readings for {sid}")
    senses = normalize_senses(item)
    if not senses:
        raise ValueError(f"Missing meanings (vi/en) for {sid}")


def generate_incremental_sql(vocab_list: List[Dict[str, Any]]) -> str:
    """Generate auto-increment-safe SQL (Schema V25+) using LAST_INSERT_ID()."""
    lines = [
        "-- ========================================================",
        "-- Incremental JMDict Vocabulary Supplement (Schema V25+)",
        f"-- Total entries: {len(vocab_list)}",
        "-- Safe for existing databases (uses AUTO_INCREMENT + LAST_INSERT_ID)",
        "-- ========================================================",
        "",
        "SET NAMES utf8mb4;",
        "START TRANSACTION;",
        "",
    ]

    for item in vocab_list:
        validate_item(item)
        source_code = item.get("source_code", "JMDICT")
        source_id = item["source_entry_id"]
        jlpt = "NULL" if item.get("jlpt") is None else str(int(item["jlpt"]))
        senses = normalize_senses(item)
        idx = build_search_index_fields(item)
        freq_rank = "NULL" if idx["frequency_rank"] is None else str(int(idx["frequency_rank"]))

        lines.append(f"-- {source_id}: {idx['primary_form']} ({idx['primary_reading']})")
        lines.append(
            "INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) "
            f"VALUES ({jlpt}, {freq_rank}, {escape_sql(source_code)}, {escape_sql(source_id)});"
        )
        lines.append("SET @entry_id = LAST_INSERT_ID();")

        forms_vals = []
        for order, f in enumerate(item.get("forms", []), start=1):
            is_prim = "TRUE" if f.get("primary", False) else "FALSE"
            forms_vals.append(
                f"(@entry_id, {escape_sql(f['text'])}, {escape_sql(f.get('type', 'KANJI'))}, {is_prim}, {order})"
            )
        lines.append(
            "INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES "
            + ", ".join(forms_vals) + ";"
        )

        readings_vals = []
        for order, r in enumerate(item.get("readings", []), start=1):
            is_prim = "TRUE" if r.get("primary", False) else "FALSE"
            readings_vals.append(
                f"(@entry_id, {escape_sql(r['reading'])}, {escape_sql(r.get('romaji'))}, "
                f"{escape_sql(r.get('pitch_accent'))}, {is_prim}, {order})"
            )
        lines.append(
            "INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES "
            + ", ".join(readings_vals) + ";"
        )

        for sense in senses:
            lines.append(
                "INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) "
                f"VALUES (@entry_id, {sense['sense_order']}, {escape_sql(sense['pos'])}, {escape_sql(sense['notes'])});"
            )
            lines.append("SET @sense_id = LAST_INSERT_ID();")

            cat_vals = ", ".join(f"(@sense_id, {escape_sql(c)})" for c in sense["pos_categories"])
            lines.append(
                f"INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES {cat_vals};"
            )

            gloss_vals = []
            for g_order, (lang, meaning) in enumerate(sense["meanings"].items(), start=1):
                gloss_vals.append(f"(@sense_id, {escape_sql(lang)}, {escape_sql(meaning)}, {g_order})")
            lines.append(
                "INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES "
                + ", ".join(gloss_vals) + ";"
            )

        for ex in item.get("examples", []):
            lines.append(
                "INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) "
                f"VALUES (@entry_id, {escape_sql(ex['ja'])}, {escape_sql(ex.get('reading'))}, 'TATOEBA');"
            )
            lines.append("SET @example_id = LAST_INSERT_ID();")
            tr_vals = []
            if ex.get("vi"):
                tr_vals.append(f"(@example_id, 'vi', {escape_sql(ex['vi'])})")
            if ex.get("en"):
                tr_vals.append(f"(@example_id, 'en', {escape_sql(ex['en'])})")
            if tr_vals:
                lines.append(
                    "INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES "
                    + ", ".join(tr_vals) + ";"
                )

        synonyms = item.get("synonyms", [])
        if synonyms:
            syn_vals = []
            for s_order, syn in enumerate(synonyms, start=1):
                syn_vals.append(
                    f"(@entry_id, {escape_sql(syn['word'])}, {escape_sql(syn.get('reading', ''))}, "
                    f"{escape_sql(syn['meaning'])}, {escape_sql(syn.get('relation_type', 'synonym'))}, {s_order})"
                )
            lines.append(
                "INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES "
                + ", ".join(syn_vals) + ";"
            )

        lines.append(
            "INSERT INTO dictionary_search_index "
            "(entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, "
            "primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, "
            "readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, "
            "ascii_synced, meili_synced, meili_synced_at) VALUES ("
            f"@entry_id, {jlpt}, {idx['pos_mask']}, {freq_rank}, "
            f"{escape_sql(idx['primary_form'])}, {escape_sql(idx['primary_reading'])}, "
            f"{escape_sql(idx['primary_romaji'])}, {escape_sql(idx['primary_meaning'])}, "
            f"{escape_sql(idx['forms_text'])}, {escape_sql(idx['readings_text'])}, "
            f"{escape_sql(idx['forms_kana_norm'])}, {escape_sql(idx['readings_kana_norm'])}, "
            f"{escape_sql(idx['romaji_text'])}, {escape_sql(idx['meanings_vi_text'])}, "
            f"{escape_sql(idx['meanings_vi_ascii'])}, {escape_sql(idx['meanings_en_text'])}, "
            "TRUE, FALSE, NULL"
            ") ON DUPLICATE KEY UPDATE "
            "jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), "
            "frequency_rank=VALUES(frequency_rank), "
            "primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), "
            "primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), "
            "forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), "
            "forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), "
            "romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), "
            "meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), "
            "ascii_synced=TRUE, meili_synced=FALSE;"
        )
        lines.append("")

    lines.append("COMMIT;")
    lines.append("")
    return "\n".join(lines)


def summarize_vocab(vocab_list: List[Dict[str, Any]]) -> Dict[str, int]:
    """Validate and compute summary stats for dry-run inspection."""
    with_vi = 0
    en_only = 0
    with_rank = 0
    total_senses = 0
    for item in vocab_list:
        validate_item(item)
        senses = normalize_senses(item)
        total_senses += len(senses)
        has_vi = any(s["meanings"].get("vi") for s in senses)
        if has_vi:
            with_vi += 1
        else:
            en_only += 1
        if item.get("frequency_rank") is not None:
            with_rank += 1
    return {
        "entries": len(vocab_list),
        "senses": total_senses,
        "with_vi": with_vi,
        "en_only": en_only,
        "with_rank": with_rank,
    }


def import_directly_to_mysql(
    vocab_list: List[Dict[str, Any]],
    host: str,
    port: int,
    user: str,
    password: str,
    db: str,
    batch_size: int = 500,
    skip_index: bool = False,
) -> Tuple[int, int]:
    import pymysql

    conn = pymysql.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        database=db,
        charset="utf8mb4",
        autocommit=False,
    )
    inserted = 0
    skipped = 0
    safe_batch = max(1, batch_size)
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT source_code, source_entry_id FROM dictionary_entries WHERE source_entry_id IS NOT NULL")
            existing_sources = {(row[0], row[1]) for row in cur.fetchall()}

            cur.execute(
                "SELECT f.written_form, r.reading "
                "FROM dictionary_forms f "
                "JOIN dictionary_readings r ON r.entry_id = f.entry_id "
                "WHERE f.is_primary = TRUE AND r.is_primary = TRUE"
            )
            existing_pairs: Set[Tuple[str, str]] = set()
            for form_val, read_val in cur.fetchall():
                existing_pairs.add((form_val, read_val))
                existing_pairs.add((to_hiragana(form_val), to_hiragana(read_val)))

            for item in vocab_list:
                validate_item(item)
                source_code = item.get("source_code", "JMDICT")
                source_id = item["source_entry_id"]
                senses = normalize_senses(item)
                idx = build_search_index_fields(item)
                kana_pair = (to_hiragana(idx["primary_form"]), to_hiragana(idx["primary_reading"]))

                if (
                    (source_code, source_id) in existing_sources
                    or (idx["primary_form"], idx["primary_reading"]) in existing_pairs
                    or kana_pair in existing_pairs
                ):
                    skipped += 1
                    continue

                cur.execute(
                    "INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) "
                    "VALUES (%s, %s, %s, %s)",
                    (item.get("jlpt"), idx["frequency_rank"], source_code, source_id),
                )
                entry_id = cur.lastrowid

                form_rows = [
                    (entry_id, f["text"], f.get("type", "KANJI"), bool(f.get("primary", False)), order)
                    for order, f in enumerate(item.get("forms", []), start=1)
                ]
                cur.executemany(
                    "INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) "
                    "VALUES (%s, %s, %s, %s, %s)",
                    form_rows,
                )

                reading_rows = [
                    (
                        entry_id,
                        r["reading"],
                        r.get("romaji"),
                        r.get("pitch_accent"),
                        bool(r.get("primary", False)),
                        order,
                    )
                    for order, r in enumerate(item.get("readings", []), start=1)
                ]
                cur.executemany(
                    "INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) "
                    "VALUES (%s, %s, %s, %s, %s, %s)",
                    reading_rows,
                )

                for sense in senses:
                    cur.execute(
                        "INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) "
                        "VALUES (%s, %s, %s, %s)",
                        (entry_id, sense["sense_order"], sense["pos"], sense["notes"]),
                    )
                    sense_id = cur.lastrowid

                    cur.executemany(
                        "INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (%s, %s)",
                        [(sense_id, cat) for cat in sense["pos_categories"]],
                    )
                    cur.executemany(
                        "INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) "
                        "VALUES (%s, %s, %s, %s)",
                        [
                            (sense_id, lang, meaning, g_order)
                            for g_order, (lang, meaning) in enumerate(sense["meanings"].items(), start=1)
                        ],
                    )

                for ex in item.get("examples", []):
                    cur.execute(
                        "INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) "
                        "VALUES (%s, %s, %s, %s)",
                        (entry_id, ex["ja"], ex.get("reading"), "TATOEBA"),
                    )
                    example_id = cur.lastrowid
                    tr_rows = []
                    if ex.get("vi"):
                        tr_rows.append((example_id, "vi", ex["vi"]))
                    if ex.get("en"):
                        tr_rows.append((example_id, "en", ex["en"]))
                    if tr_rows:
                        cur.executemany(
                            "INSERT INTO example_translations (example_sentence_id, language_code, translated_text) "
                            "VALUES (%s, %s, %s)",
                            tr_rows,
                        )

                synonyms = item.get("synonyms", [])
                if synonyms:
                    cur.executemany(
                        "INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) "
                        "VALUES (%s, %s, %s, %s, %s, %s)",
                        [
                            (
                                entry_id,
                                syn["word"],
                                syn.get("reading", ""),
                                syn["meaning"],
                                syn.get("relation_type", "synonym"),
                                s_order,
                            )
                            for s_order, syn in enumerate(synonyms, start=1)
                        ],
                    )

                if not skip_index:
                    cur.execute(
                        "INSERT INTO dictionary_search_index "
                        "(entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, "
                        "primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, "
                        "readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, "
                        "meanings_en_text, ascii_synced, meili_synced, meili_synced_at) "
                        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
                        (
                            entry_id,
                            idx["jlpt_level"],
                            idx["pos_mask"],
                            idx["frequency_rank"],
                            idx["primary_form"],
                            idx["primary_reading"],
                            idx["primary_romaji"],
                            idx["primary_meaning"],
                            idx["forms_text"],
                            idx["readings_text"],
                            idx["forms_kana_norm"],
                            idx["readings_kana_norm"],
                            idx["romaji_text"],
                            idx["meanings_vi_text"],
                            idx["meanings_vi_ascii"],
                            idx["meanings_en_text"],
                            True,
                            False,
                            None,
                        ),
                    )

                existing_sources.add((source_code, source_id))
                existing_pairs.add((idx["primary_form"], idx["primary_reading"]))
                existing_pairs.add(kana_pair)
                inserted += 1

                if inserted % safe_batch == 0:
                    conn.commit()

        conn.commit()
        return inserted, skipped
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Incremental JMDict Vocabulary Supplement Importer")
    parser.add_argument("--file", "-f", default=str(DEFAULT_INPUT), help="Path to JSON vocabulary file")
    parser.add_argument("--output", "-o", default=str(DEFAULT_OUTPUT), help="Path to output SQL file")
    parser.add_argument("--direct", action="store_true", help="Import directly into MySQL")
    parser.add_argument("--dry-run", action="store_true", help="Validate and print summary stats without writing")
    parser.add_argument("--skip-index", action="store_true", help="Skip dictionary_search_index writes (sync via backend)")
    parser.add_argument("--batch-size", type=int, default=500, help="Entries per MySQL commit batch")
    parser.add_argument("--host", default=os.environ.get("DB_HOST", "localhost"))
    parser.add_argument("--port", type=int, default=int(os.environ.get("DB_PORT", "3306")))
    parser.add_argument("--user", default=os.environ.get("DB_USERNAME", "root"))
    parser.add_argument(
        "--password",
        default=None,
        help="MySQL password (prefers DB_PASSWORD env var or interactive prompt)",
    )
    parser.add_argument("--db", default=os.environ.get("DB_NAME", "japanese_learning_db"))
    return parser


def main(argv: Optional[Sequence[str]] = None) -> None:
    args = build_arg_parser().parse_args(argv)

    with open(args.file, "r", encoding="utf-8") as f:
        vocab_list = json.load(f)

    if args.dry_run:
        stats = summarize_vocab(vocab_list)
        print(
            f"[DRY-RUN] entries={stats['entries']}, senses={stats['senses']}, "
            f"with_vi={stats['with_vi']}, en_only={stats['en_only']}, with_rank={stats['with_rank']}"
        )
        return

    if not args.direct or args.output != str(DEFAULT_OUTPUT):
        sql_content = generate_incremental_sql(vocab_list)
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(sql_content)
        print(f"[OK] Generated reusable SQL file ({len(vocab_list)} entries): {args.output}")

    if args.direct:
        db_password = resolve_db_password(args.password)
        inserted, skipped = import_directly_to_mysql(
            vocab_list,
            args.host,
            args.port,
            args.user,
            db_password,
            args.db,
            batch_size=args.batch_size,
            skip_index=args.skip_index,
        )
        print(f"[OK] MySQL import complete: inserted={inserted}, skipped={skipped}")


if __name__ == "__main__":
    main()

