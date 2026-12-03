"""
Incremental Japanese Vocabulary Supplement Importer (Schema V13+)
-----------------------------------------------------------------
Nạp bổ sung từ vựng tiếng Nhật (JSON) vào MySQL mà KHÔNG ghi đè dữ liệu hiện có,
không hardcode ID, tự động bỏ qua các mục đã tồn tại (idempotent), đồng thời
cập nhật bảng `dictionary_search_index` để tìm kiếm hoạt động ngay lập tức.

Cách dùng:
  1. Sinh file SQL tái sử dụng (dùng LAST_INSERT_ID() an toàn cho mọi DB):
     python scripts/import_vocab_supplement.py --output scripts/seed_jmdict_supplement.sql

  2. Sinh file SQL VÀ nạp trực tiếp vào MySQL:
     python scripts/import_vocab_supplement.py --direct --password 123456
"""

import argparse
import json
import os
import re
import sys
import unicodedata
from pathlib import Path
from typing import Any, Dict, List, Set, Tuple

SCRIPT_DIR = Path(__file__).resolve().parent
if str(SCRIPT_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPT_DIR))

from import_dictionary import escape_sql, resolve_pos_categories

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


def build_search_index_fields(item: Dict[str, Any], pos_cats: List[str]) -> Dict[str, Any]:
    """Compute flattened search index fields matching DictionarySearchIndexServiceImpl."""
    forms = item.get("forms", [])
    readings = item.get("readings", [])
    meanings = item.get("meanings", {})

    primary_form = next((f["text"] for f in forms if f.get("primary")), forms[0]["text"] if forms else "")
    primary_reading_obj = next((r for r in readings if r.get("primary")), readings[0] if readings else None)
    primary_reading = primary_reading_obj.get("reading", "") if primary_reading_obj else ""
    primary_romaji = primary_reading_obj.get("romaji", "") if primary_reading_obj else ""

    vi_meaning = (meanings.get("vi") or "").strip()
    en_meaning = (meanings.get("en") or "").strip()
    primary_meaning = (vi_meaning or en_meaning)[:500]

    forms_text = join_unique([f.get("text", "") for f in forms], " ")
    readings_text = join_unique([r.get("reading", "") for r in readings], " ")
    romaji_text = join_unique([r.get("romaji", "") for r in readings], " ")
    meanings_text = join_unique([vi_meaning, en_meaning], "; ")
    meanings_ascii = to_ascii_folded(meanings_text)

    pos_mask = 0
    for cat in pos_cats:
        pos_mask |= POS_BITMASK.get(cat, 0)

    return {
        "jlpt_level": item.get("jlpt"),
        "pos_mask": pos_mask,
        "primary_form": primary_form,
        "primary_reading": primary_reading,
        "primary_romaji": primary_romaji,
        "primary_meaning": primary_meaning,
        "forms_text": forms_text,
        "readings_text": readings_text,
        "romaji_text": romaji_text,
        "meanings_text": meanings_text,
        "meanings_ascii": meanings_ascii,
    }


def validate_item(item: Dict[str, Any]) -> None:
    sid = item.get("source_entry_id")
    if not sid:
        raise ValueError("Missing source_entry_id")
    pos = item.get("pos") or ""
    if len(pos) > 50:
        raise ValueError(f"part_of_speech exceeds 50 chars for {sid}: {pos}")
    if not item.get("forms"):
        raise ValueError(f"Missing forms for {sid}")
    if not item.get("readings"):
        raise ValueError(f"Missing readings for {sid}")
    meanings = item.get("meanings") or {}
    if not meanings.get("vi") or not meanings.get("en"):
        raise ValueError(f"Missing vi/en meanings for {sid}")


def generate_incremental_sql(vocab_list: List[Dict[str, Any]]) -> str:
    """Generate auto-increment-safe SQL (Schema V13+) using LAST_INSERT_ID()."""
    lines = [
        "-- ========================================================",
        "-- Incremental JMDict Vocabulary Supplement (Schema V13+)",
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
        pos_cats = resolve_pos_categories(item)
        idx = build_search_index_fields(item, pos_cats)

        lines.append(f"-- {source_id}: {idx['primary_form']} ({idx['primary_reading']})")
        lines.append(
            "INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) "
            f"VALUES ({jlpt}, NULL, {escape_sql(source_code)}, {escape_sql(source_id)});"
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

        lines.append(
            "INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) "
            f"VALUES (@entry_id, 1, {escape_sql(item.get('pos'))}, {escape_sql(item.get('notes'))});"
        )
        lines.append("SET @sense_id = LAST_INSERT_ID();")

        cat_vals = ", ".join(f"(@sense_id, {escape_sql(c)})" for c in pos_cats)
        lines.append(
            f"INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES {cat_vals};"
        )

        gloss_vals = []
        for g_order, (lang, meaning) in enumerate(item["meanings"].items(), start=1):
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
            "primary_romaji, primary_meaning, forms_text, readings_text, romaji_text, "
            "meanings_text, meanings_ascii, ascii_synced, meili_synced, meili_synced_at) VALUES ("
            f"@entry_id, {jlpt}, {idx['pos_mask']}, NULL, "
            f"{escape_sql(idx['primary_form'])}, {escape_sql(idx['primary_reading'])}, "
            f"{escape_sql(idx['primary_romaji'])}, {escape_sql(idx['primary_meaning'])}, "
            f"{escape_sql(idx['forms_text'])}, {escape_sql(idx['readings_text'])}, "
            f"{escape_sql(idx['romaji_text'])}, {escape_sql(idx['meanings_text'])}, "
            f"{escape_sql(idx['meanings_ascii'])}, TRUE, FALSE, NULL"
            ") ON DUPLICATE KEY UPDATE "
            "jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), "
            "primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), "
            "primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), "
            "forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), "
            "romaji_text=VALUES(romaji_text), meanings_text=VALUES(meanings_text), "
            "meanings_ascii=VALUES(meanings_ascii), ascii_synced=TRUE, meili_synced=FALSE;"
        )
        lines.append("")

    lines.append("COMMIT;")
    lines.append("")
    return "\n".join(lines)


def import_directly_to_mysql(
    vocab_list: List[Dict[str, Any]],
    host: str,
    port: int,
    user: str,
    password: str,
    db: str,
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
            existing_pairs = {(row[0], row[1]) for row in cur.fetchall()}

            for item in vocab_list:
                validate_item(item)
                source_code = item.get("source_code", "JMDICT")
                source_id = item["source_entry_id"]
                pos_cats = resolve_pos_categories(item)
                idx = build_search_index_fields(item, pos_cats)

                if (source_code, source_id) in existing_sources or (
                    idx["primary_form"],
                    idx["primary_reading"],
                ) in existing_pairs:
                    skipped += 1
                    continue

                cur.execute(
                    "INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) "
                    "VALUES (%s, %s, %s, %s)",
                    (item.get("jlpt"), None, source_code, source_id),
                )
                entry_id = cur.lastrowid

                for order, f in enumerate(item.get("forms", []), start=1):
                    cur.execute(
                        "INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) "
                        "VALUES (%s, %s, %s, %s, %s)",
                        (entry_id, f["text"], f.get("type", "KANJI"), bool(f.get("primary", False)), order),
                    )

                for order, r in enumerate(item.get("readings", []), start=1):
                    cur.execute(
                        "INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) "
                        "VALUES (%s, %s, %s, %s, %s, %s)",
                        (
                            entry_id,
                            r["reading"],
                            r.get("romaji"),
                            r.get("pitch_accent"),
                            bool(r.get("primary", False)),
                            order,
                        ),
                    )

                cur.execute(
                    "INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) "
                    "VALUES (%s, %s, %s, %s)",
                    (entry_id, 1, item.get("pos"), item.get("notes")),
                )
                sense_id = cur.lastrowid

                for cat in pos_cats:
                    cur.execute(
                        "INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (%s, %s)",
                        (sense_id, cat),
                    )

                for g_order, (lang, meaning) in enumerate(item["meanings"].items(), start=1):
                    cur.execute(
                        "INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) "
                        "VALUES (%s, %s, %s, %s)",
                        (sense_id, lang, meaning, g_order),
                    )

                for ex in item.get("examples", []):
                    cur.execute(
                        "INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) "
                        "VALUES (%s, %s, %s, %s)",
                        (entry_id, ex["ja"], ex.get("reading"), "TATOEBA"),
                    )
                    example_id = cur.lastrowid
                    if ex.get("vi"):
                        cur.execute(
                            "INSERT INTO example_translations (example_sentence_id, language_code, translated_text) "
                            "VALUES (%s, %s, %s)",
                            (example_id, "vi", ex["vi"]),
                        )
                    if ex.get("en"):
                        cur.execute(
                            "INSERT INTO example_translations (example_sentence_id, language_code, translated_text) "
                            "VALUES (%s, %s, %s)",
                            (example_id, "en", ex["en"]),
                        )

                for s_order, syn in enumerate(item.get("synonyms", []), start=1):
                    cur.execute(
                        "INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) "
                        "VALUES (%s, %s, %s, %s, %s, %s)",
                        (
                            entry_id,
                            syn["word"],
                            syn.get("reading", ""),
                            syn["meaning"],
                            syn.get("relation_type", "synonym"),
                            s_order,
                        ),
                    )

                cur.execute(
                    "INSERT INTO dictionary_search_index "
                    "(entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, "
                    "primary_romaji, primary_meaning, forms_text, readings_text, romaji_text, "
                    "meanings_text, meanings_ascii, ascii_synced, meili_synced, meili_synced_at) "
                    "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
                    (
                        entry_id,
                        idx["jlpt_level"],
                        idx["pos_mask"],
                        None,
                        idx["primary_form"],
                        idx["primary_reading"],
                        idx["primary_romaji"],
                        idx["primary_meaning"],
                        idx["forms_text"],
                        idx["readings_text"],
                        idx["romaji_text"],
                        idx["meanings_text"],
                        idx["meanings_ascii"],
                        True,
                        False,
                        None,
                    ),
                )

                existing_sources.add((source_code, source_id))
                existing_pairs.add((idx["primary_form"], idx["primary_reading"]))
                inserted += 1

        conn.commit()
        return inserted, skipped
    except Exception:
        conn.rollback()
        raise
    finally:
        conn.close()


def main() -> None:
    parser = argparse.ArgumentParser(description="Incremental JMDict Vocabulary Supplement Importer")
    parser.add_argument("--file", "-f", default=str(DEFAULT_INPUT), help="Path to JSON vocabulary file")
    parser.add_argument("--output", "-o", default=str(DEFAULT_OUTPUT), help="Path to output SQL file")
    parser.add_argument("--direct", action="store_true", help="Import directly into MySQL")
    parser.add_argument("--host", default=os.environ.get("DB_HOST", "localhost"))
    parser.add_argument("--port", type=int, default=int(os.environ.get("DB_PORT", "3306")))
    parser.add_argument("--user", default=os.environ.get("DB_USERNAME", "root"))
    parser.add_argument("--password", default=os.environ.get("DB_PASSWORD", "123456"))
    parser.add_argument("--db", default=os.environ.get("DB_NAME", "japanese_learning_db"))
    args = parser.parse_args()

    with open(args.file, "r", encoding="utf-8") as f:
        vocab_list = json.load(f)

    sql_content = generate_incremental_sql(vocab_list)
    with open(args.output, "w", encoding="utf-8") as f:
        f.write(sql_content)
    print(f"[OK] Generated reusable SQL file ({len(vocab_list)} entries): {args.output}")

    if args.direct:
        inserted, skipped = import_directly_to_mysql(
            vocab_list, args.host, args.port, args.user, args.password, args.db
        )
        print(f"[OK] MySQL import complete: inserted={inserted}, skipped={skipped}")


if __name__ == "__main__":
    main()

