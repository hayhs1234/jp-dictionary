"""
JMdict Standard Converter (XML / jmdict-simplified JSON -> Importer JSON)
-----------------------------------------------------------------------
Chuyển đổi dữ liệu từ điển chuẩn JMdict (`JMdict_e.xml` / `.gz` hoặc JSON của
`jmdict-simplified`) sang định dạng JSON tương thích với `import_vocab_supplement.py`.

Tính năng:
  - Streaming XML `iterparse` (tiết kiệm RAM cho file JMdict ~100MB+).
  - Giữ đầy đủ đa nghĩa (`senses`), kế thừa `<pos>` theo chuẩn JMdict.
  - Tính sẵn `romaji` chuẩn Hepburn và `frequency_rank` (>= 2001, tách khỏi dải JLPT 1..1600).
  - Hỗ trợ ghép thêm từ điển đối chiếu tiếng Việt (`--vi-dict` JSON/TSV) và fallback tiếng Anh.

Cách dùng:
  python scripts/convert_jmdict.py --input JMdict_e.xml.gz --output scripts/data/jmdict_common.json --common-only
  python scripts/convert_jmdict.py --input jmdict-eng.json --output scripts/data/jmdict_common.json --common-only --limit 25000
"""

import argparse
import gzip
import json
import re
import sys
import warnings
import xml.etree.ElementTree as stdlib_et
from pathlib import Path
from typing import Any, BinaryIO, Dict, Iterable, List, Optional, Tuple
from xml.etree.ElementTree import Element

SCRIPT_DIR = Path(__file__).resolve().parent
if str(SCRIPT_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPT_DIR))

from import_dictionary import infer_pos_categories  # noqa: E402
from import_vocab_supplement import to_hiragana  # noqa: E402

MAX_POS_LEN = 50
NF_TAG_RE = re.compile(r"^nf(\d{2})$")

DIGRAPH_ROMAJI = {
    "きゃ": "kya", "きゅ": "kyu", "きょ": "kyo",
    "ぎゃ": "gya", "ぎゅ": "gyu", "ぎょ": "gyo",
    "しゃ": "sha", "しゅ": "shu", "しょ": "sho", "しぇ": "she",
    "じゃ": "ja", "じゅ": "ju", "じょ": "jo", "じぇ": "je",
    "ちゃ": "cha", "ちゅ": "chu", "ちょ": "cho", "ちぇ": "che",
    "ぢゃ": "ja", "ぢゅ": "ju", "ぢょ": "jo",
    "にゃ": "nya", "にゅ": "nyu", "にょ": "nyo",
    "ひゃ": "hya", "ひゅ": "hyu", "ひょ": "hyo",
    "びゃ": "bya", "びゅ": "byu", "びょ": "byo",
    "ぴゃ": "pya", "ぴゅ": "pyu", "ぴょ": "pyo",
    "みゃ": "mya", "みゅ": "myu", "みょ": "myo",
    "りゃ": "rya", "りゅ": "ryu", "りょ": "ryo",
    "ふぁ": "fa", "ふぃ": "fi", "ふぇ": "fe", "ふぉ": "fo",
    "てぃ": "ti", "でぃ": "di", "とぅ": "tu", "どぅ": "du",
    "うぃ": "wi", "うぇ": "we", "うぉ": "wo",
    "ゔぁ": "va", "ゔぃ": "vi", "ゔぇ": "ve", "ゔぉ": "vo",
    "つぁ": "tsa", "つぃ": "tsi", "つぇ": "tse", "つぉ": "tso",
}

MONOGRAPH_ROMAJI = {
    "あ": "a", "い": "i", "う": "u", "え": "e", "お": "o",
    "か": "ka", "き": "ki", "く": "ku", "け": "ke", "こ": "ko",
    "が": "ga", "ぎ": "gi", "ぐ": "gu", "げ": "ge", "ご": "go",
    "さ": "sa", "し": "shi", "す": "su", "せ": "se", "そ": "so",
    "ざ": "za", "じ": "ji", "ず": "zu", "ぜ": "ze", "ぞ": "zo",
    "た": "ta", "ち": "chi", "つ": "tsu", "て": "te", "と": "to",
    "だ": "da", "ぢ": "ji", "づ": "zu", "で": "de", "ど": "do",
    "な": "na", "に": "ni", "ぬ": "nu", "ね": "ne", "の": "no",
    "は": "ha", "ひ": "hi", "ふ": "fu", "へ": "he", "ほ": "ho",
    "ば": "ba", "び": "bi", "ぶ": "bu", "べ": "be", "ぼ": "bo",
    "ぱ": "pa", "ぴ": "pi", "ぷ": "pu", "ぺ": "pe", "ぽ": "po",
    "ま": "ma", "み": "mi", "む": "mu", "め": "me", "も": "mo",
    "や": "ya", "ゆ": "yu", "よ": "yo",
    "ら": "ra", "り": "ri", "る": "ru", "れ": "re", "ろ": "ro",
    "わ": "wa", "ゐ": "wi", "ゑ": "we", "を": "wo", "ん": "n",
    "ゔ": "vu",
    "ぁ": "a", "ぃ": "i", "ぅ": "u", "ぇ": "e", "ぉ": "o",
    "ゃ": "ya", "ゅ": "yu", "ょ": "yo",
}

JMDICT_DESC_TO_CODE = (
    ("ichidan verb", "v1"),
    ("godan verb", "v5"),
    ("takes the aux. verb suru", "vs"),
    ("suru verb", "vs"),
    ("kuru verb", "vk"),
    ("adjective (keiyoushi)", "adj-i"),
    ("adjectival nouns", "adj-na"),
    ("nouns which may take the genitive case particle", "adj-no"),
    ("pre-noun adjectival", "adj-pn"),
    ("adverb", "adv"),
    ("expressions", "exp"),
    ("counter", "ctr"),
    ("prefix", "pref"),
    ("pronoun", "pn"),
    ("particle", "prt"),
    ("conjunction", "conj"),
    ("interjection", "int"),
    ("auxiliary verb", "aux-v"),
    ("noun", "n"),
)


def kana_to_romaji(text: str) -> str:
    """Convert Hiragana/Katakana string to Hepburn romaji."""
    hira = to_hiragana(text or "").strip()
    if not hira:
        return ""

    out: List[str] = []
    i = 0
    n = len(hira)
    while i < n:
        ch = hira[i]
        if ch == "っ":
            next_romaji = _peek_romaji(hira, i + 1)
            if next_romaji and next_romaji[0].isalpha():
                out.append("t" if next_romaji.startswith("ch") else next_romaji[0])
            i += 1
            continue

        if ch == "ん":
            next_romaji = _peek_romaji(hira, i + 1)
            out.append("n'" if next_romaji and next_romaji[0] in "aiueoy" else "n")
            i += 1
            continue

        if ch == "ー":
            if out and out[-1] and out[-1][-1] in "aiueo":
                out.append(out[-1][-1])
            i += 1
            continue

        if i + 1 < n and hira[i : i + 2] in DIGRAPH_ROMAJI:
            out.append(DIGRAPH_ROMAJI[hira[i : i + 2]])
            i += 2
            continue

        out.append(MONOGRAPH_ROMAJI.get(ch, ch))
        i += 1

    return "".join(out)


def _peek_romaji(hira: str, index: int) -> str:
    if index >= len(hira):
        return ""
    if index + 1 < len(hira) and hira[index : index + 2] in DIGRAPH_ROMAJI:
        return DIGRAPH_ROMAJI[hira[index : index + 2]]
    return MONOGRAPH_ROMAJI.get(hira[index], "")


def compute_frequency_rank(priorities: Iterable[str]) -> Optional[int]:
    """Map JMdict priority tags into frequency_rank >= 2001 (below core JLPT 1..1600)."""
    tags = [str(p).strip().lower() for p in priorities if p]
    if not tags:
        return None

    nf_ranks: List[int] = []
    for tag in tags:
        m = NF_TAG_RE.match(tag)
        if m:
            nf_num = int(m.group(1))
            nf_ranks.append(2000 + (nf_num - 1) * 500 + 1)
    if nf_ranks:
        return min(nf_ranks)

    if any(t in ("ichi1", "spec1", "news1", "gai1") for t in tags):
        return 3000
    if any(t in ("ichi2", "spec2", "news2", "gai2") for t in tags):
        return 15000
    return None


def normalize_pos_tags(raw_tags: Iterable[str]) -> Tuple[str, List[str]]:
    """Convert raw JMdict POS codes or entity descriptions to concise POS label + PosCategory list."""
    codes: List[str] = []
    for raw in raw_tags:
        clean = str(raw or "").strip()
        if not clean:
            continue
        code = _map_single_pos_tag(clean)
        if code and code not in codes:
            codes.append(code)

    full_pos = ", ".join(codes) if codes else "other"
    pos_categories = infer_pos_categories(full_pos)
    display_pos = _truncate_pos(full_pos, MAX_POS_LEN)
    return display_pos, pos_categories


def _map_single_pos_tag(raw: str) -> str:
    lower = raw.lower()
    if len(lower) <= 10 and " " not in lower and "(" not in lower:
        return lower
    for needle, code in JMDICT_DESC_TO_CODE:
        if needle in lower:
            return code
    return lower[:16]


def _truncate_pos(pos_text: str, max_len: int) -> str:
    if len(pos_text) <= max_len:
        return pos_text
    parts = [p.strip() for p in pos_text.split(",") if p.strip()]
    acc: List[str] = []
    for part in parts:
        candidate = ", ".join(acc + [part])
        if len(candidate) > max_len:
            break
        acc.append(part)
    return ", ".join(acc) if acc else pos_text[:max_len]


def _lookup_vi_meaning(vi_dict: Optional[Dict[str, str]], forms: List[Dict[str, Any]], readings: List[Dict[str, Any]]) -> str:
    if not vi_dict:
        return ""
    primary_form = forms[0]["text"] if forms else ""
    primary_reading = readings[0]["reading"] if readings else ""
    for key in (
        f"{primary_form}|{primary_reading}",
        primary_form,
        primary_reading,
    ):
        if key and key in vi_dict and vi_dict[key].strip():
            return vi_dict[key].strip()
    return ""


def _build_forms_and_readings(kebs: List[str], rebs: List[str]) -> Tuple[List[Dict[str, Any]], List[Dict[str, Any]]]:
    forms: List[Dict[str, Any]] = []
    for idx, k in enumerate(kebs):
        forms.append({"text": k, "type": "KANJI", "primary": idx == 0})
    if not forms and rebs:
        forms.append({"text": rebs[0], "type": "KANA", "primary": True})

    readings: List[Dict[str, Any]] = []
    for idx, r in enumerate(rebs):
        readings.append({
            "reading": r,
            "romaji": kana_to_romaji(r),
            "pitch_accent": None,
            "primary": idx == 0,
        })
    return forms, readings


def _xml_iterparse(stream: BinaryIO) -> Iterable[Tuple[str, Element]]:
    """Stream-parse XML preferring defusedxml to block external entities (XXE)."""
    try:
        import defusedxml.ElementTree as defused_et  # type: ignore[import-not-found]
    except ImportError:
        warnings.warn(
            "defusedxml is not installed; falling back to stdlib xml.etree.ElementTree. "
            "Install defusedxml (`pip install defusedxml`) before parsing untrusted XML.",
            RuntimeWarning,
            stacklevel=2,
        )
        return stdlib_et.iterparse(stream, events=("end",))

    # JMdict XML defines internal <!ENTITY> POS macros; keep them enabled while blocking XXE.
    return defused_et.iterparse(
        stream,
        events=("end",),
        forbid_dtd=False,
        forbid_entities=False,
        forbid_external=True,
    )


def parse_jmdict_xml_stream(
    stream: BinaryIO,
    vi_dict: Optional[Dict[str, str]] = None,
    common_only: bool = False,
    limit: Optional[int] = None,
) -> List[Dict[str, Any]]:
    """Stream-parse JMdict XML into importer JSON entries."""
    entries: List[Dict[str, Any]] = []
    context = _xml_iterparse(stream)
    for _event, elem in context:
        if elem.tag != "entry":
            continue

        item = _convert_xml_entry(elem, vi_dict, common_only)
        elem.clear()
        if item is None:
            continue

        entries.append(item)
        if limit is not None and len(entries) >= limit:
            break
    return entries


def _convert_xml_entry(
    elem: Element,
    vi_dict: Optional[Dict[str, str]],
    common_only: bool,
) -> Optional[Dict[str, Any]]:
    seq_el = elem.find("ent_seq")
    source_id = seq_el.text.strip() if seq_el is not None and seq_el.text else ""
    if not source_id:
        return None

    kebs: List[str] = []
    priorities: List[str] = []
    for k_ele in elem.findall("k_ele"):
        keb = k_ele.findtext("keb", "").strip()
        if keb:
            kebs.append(keb)
        for pri in k_ele.findall("ke_pri"):
            if pri.text:
                priorities.append(pri.text.strip())

    rebs: List[str] = []
    for r_ele in elem.findall("r_ele"):
        reb = r_ele.findtext("reb", "").strip()
        if reb:
            rebs.append(reb)
        for pri in r_ele.findall("re_pri"):
            if pri.text:
                priorities.append(pri.text.strip())

    freq_rank = compute_frequency_rank(priorities)
    if common_only and freq_rank is None:
        return None
    if not rebs and not kebs:
        return None

    forms, readings = _build_forms_and_readings(kebs, rebs)
    vi_meaning = _lookup_vi_meaning(vi_dict, forms, readings)

    senses = _extract_xml_senses(elem, vi_meaning)
    if not senses:
        return None

    return {
        "source_code": "JMDICT",
        "source_entry_id": source_id,
        "jlpt": None,
        "frequency_rank": freq_rank,
        "forms": forms,
        "readings": readings,
        "senses": senses,
    }


def _extract_xml_senses(elem: Element, vi_meaning: str) -> List[Dict[str, Any]]:
    senses: List[Dict[str, Any]] = []
    inherited_pos: List[str] = []
    for idx, sense_el in enumerate(elem.findall("sense"), start=1):
        raw_pos = [p.text.strip() for p in sense_el.findall("pos") if p.text and p.text.strip()]
        if raw_pos:
            inherited_pos = raw_pos
        effective_pos = raw_pos or inherited_pos
        pos_label, pos_cats = normalize_pos_tags(effective_pos)

        en_glosses: List[str] = []
        for g in sense_el.findall("gloss"):
            lang = g.attrib.get("{http://www.w3.org/XML/1998/namespace}lang", "eng")
            if lang == "eng" and g.text and g.text.strip():
                en_glosses.append(g.text.strip())

        meanings: Dict[str, str] = {}
        if idx == 1 and vi_meaning:
            meanings["vi"] = vi_meaning
        if en_glosses:
            meanings["en"] = "; ".join(en_glosses)
        if not meanings:
            continue

        notes_parts = [n.text.strip() for n in sense_el.findall("s_inf") if n.text and n.text.strip()]
        senses.append({
            "sense_order": len(senses) + 1,
            "pos": pos_label,
            "pos_categories": pos_cats,
            "notes": "; ".join(notes_parts) if notes_parts else None,
            "meanings": meanings,
        })
    return senses


def parse_jmdict_simplified_data(
    data: Dict[str, Any],
    vi_dict: Optional[Dict[str, str]] = None,
    common_only: bool = False,
    limit: Optional[int] = None,
) -> List[Dict[str, Any]]:
    """Convert parsed jmdict-simplified JSON object into importer JSON entries."""
    entries: List[Dict[str, Any]] = []
    for word in data.get("words", []):
        item = _convert_simplified_word(word, vi_dict, common_only)
        if item is None:
            continue
        entries.append(item)
        if limit is not None and len(entries) >= limit:
            break
    return entries


def _convert_simplified_word(
    word: Dict[str, Any],
    vi_dict: Optional[Dict[str, str]],
    common_only: bool,
) -> Optional[Dict[str, Any]]:
    source_id = str(word.get("id") or "").strip()
    if not source_id:
        return None

    kanji_list = word.get("kanji", [])
    kana_list = word.get("kana", [])
    is_common = any(k.get("common") for k in kanji_list) or any(k.get("common") for k in kana_list)
    if common_only and not is_common:
        return None

    kebs = [k["text"] for k in kanji_list if k.get("text")]
    rebs = [k["text"] for k in kana_list if k.get("text")]
    if not kebs and not rebs:
        return None

    forms, readings = _build_forms_and_readings(kebs, rebs)
    vi_meaning = _lookup_vi_meaning(vi_dict, forms, readings)

    senses: List[Dict[str, Any]] = []
    inherited_pos: List[str] = []
    for idx, s in enumerate(word.get("sense", []), start=1):
        raw_pos = s.get("partOfSpeech") or []
        if raw_pos:
            inherited_pos = raw_pos
        pos_label, pos_cats = normalize_pos_tags(raw_pos or inherited_pos)

        en_glosses = [
            g["text"].strip()
            for g in s.get("gloss", [])
            if g.get("lang", "eng") == "eng" and g.get("text")
        ]
        meanings: Dict[str, str] = {}
        if idx == 1 and vi_meaning:
            meanings["vi"] = vi_meaning
        if en_glosses:
            meanings["en"] = "; ".join(en_glosses)
        if not meanings:
            continue

        info_list = [i.strip() for i in (s.get("info") or []) if i and i.strip()]
        senses.append({
            "sense_order": len(senses) + 1,
            "pos": pos_label,
            "pos_categories": pos_cats,
            "notes": "; ".join(info_list) if info_list else None,
            "meanings": meanings,
        })

    if not senses:
        return None

    return {
        "source_code": "JMDICT",
        "source_entry_id": source_id,
        "jlpt": None,
        "frequency_rank": 3000 if is_common else None,
        "forms": forms,
        "readings": readings,
        "senses": senses,
    }


def load_vi_dict(path: Optional[str]) -> Dict[str, str]:
    """Load optional Japanese->Vietnamese mapping from JSON or TSV."""
    if not path:
        return {}
    p = Path(path)
    if p.suffix.lower() == ".json":
        with open(p, "r", encoding="utf-8") as f:
            raw = json.load(f)
        return {str(k): str(v) for k, v in raw.items() if v}

    mapping: Dict[str, str] = {}
    with open(p, "r", encoding="utf-8") as f:
        for line in f:
            parts = line.rstrip("\r\n").split("\t")
            if len(parts) >= 3 and parts[2].strip():
                mapping[f"{parts[0].strip()}|{parts[1].strip()}"] = parts[2].strip()
            elif len(parts) == 2 and parts[1].strip():
                mapping[parts[0].strip()] = parts[1].strip()
    return mapping


def _open_binary(path: Path) -> BinaryIO:
    if path.suffix.lower() == ".gz":
        return gzip.open(path, "rb")  # type: ignore[return-value]
    return open(path, "rb")


def main() -> None:
    parser = argparse.ArgumentParser(description="Convert JMdict XML/JSON to importer JSON")
    parser.add_argument("--input", "-i", required=True, help="Path to JMdict_e.xml(.gz) or jmdict-simplified .json")
    parser.add_argument("--output", "-o", required=True, help="Output JSON file path")
    parser.add_argument("--vi-dict", help="Optional JSON/TSV Japanese->Vietnamese mapping file")
    parser.add_argument("--common-only", action="store_true", help="Keep only common/priority JMdict entries")
    parser.add_argument("--limit", type=int, default=None, help="Maximum entries to emit")
    args = parser.parse_args()

    vi_dict = load_vi_dict(args.vi_dict)
    in_path = Path(args.input)

    if in_path.name.lower().endswith(".json") or in_path.name.lower().endswith(".json.gz"):
        with _open_binary(in_path) as f:
            data = json.load(f)
        entries = parse_jmdict_simplified_data(data, vi_dict=vi_dict, common_only=args.common_only, limit=args.limit)
    else:
        with _open_binary(in_path) as f:
            entries = parse_jmdict_xml_stream(f, vi_dict=vi_dict, common_only=args.common_only, limit=args.limit)

    out_path = Path(args.output)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump(entries, f, ensure_ascii=False, indent=2)
    print(f"[OK] Converted {len(entries)} JMdict entries -> {out_path}")


if __name__ == "__main__":
    main()

