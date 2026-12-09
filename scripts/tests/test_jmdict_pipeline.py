import io
import json
import sys
import unittest
from pathlib import Path

SCRIPTS_DIR = Path(__file__).resolve().parents[1]
if str(SCRIPTS_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPTS_DIR))

import convert_jmdict  # noqa: E402
import import_vocab_supplement as importer  # noqa: E402


SAMPLE_JMDICT_XML = """<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE JMdict [
  <!ENTITY n "noun (common) (futsuumeishi)">
  <!ENTITY v1 "Ichidan verb">
  <!ENTITY v5m "Godan verb with 'mu' ending">
  <!ENTITY vs "noun or participle which takes the aux. verb suru">
  <!ENTITY adj-i "adjective (keiyoushi)">
  <!ENTITY exp "expressions (phrases, clauses, etc.)">
]>
<JMdict>
  <entry>
    <ent_seq>1582920</ent_seq>
    <k_ele>
      <keb>日本語</keb>
      <ke_pri>ichi1</ke_pri>
      <ke_pri>nf01</ke_pri>
    </k_ele>
    <r_ele>
      <reb>にほんご</reb>
      <re_pri>ichi1</re_pri>
    </r_ele>
    <sense>
      <pos>&n;</pos>
      <gloss>Japanese language</gloss>
    </sense>
  </entry>
  <entry>
    <ent_seq>1467470</ent_seq>
    <k_ele>
      <keb>飲む</keb>
      <ke_pri>ichi1</ke_pri>
    </k_ele>
    <r_ele>
      <reb>のむ</reb>
      <re_pri>ichi1</re_pri>
    </r_ele>
    <sense>
      <pos>&v5m;</pos>
      <gloss>to drink</gloss>
      <gloss>to gulp</gloss>
    </sense>
    <sense>
      <s_inf>also passive nuance</s_inf>
      <gloss>to accept (demands)</gloss>
    </sense>
  </entry>
  <entry>
    <ent_seq>1069540</ent_seq>
    <r_ele>
      <reb>スマホ</reb>
      <re_pri>spec1</re_pri>
    </r_ele>
    <sense>
      <pos>&n;</pos>
      <gloss>smartphone</gloss>
    </sense>
  </entry>
</JMdict>
"""

SAMPLE_SIMPLIFIED_JSON = {
    "words": [
        {
            "id": "1358280",
            "kanji": [{"common": True, "text": "食べる", "tags": []}],
            "kana": [{"common": True, "text": "たべる", "tags": [], "appliesToKanji": ["*"]}],
            "sense": [
                {
                    "partOfSpeech": ["v1"],
                    "info": ["colloquial sense"],
                    "gloss": [{"lang": "eng", "text": "to eat"}],
                },
                {
                    "partOfSpeech": ["v1"],
                    "info": [],
                    "gloss": [{"lang": "eng", "text": "to live on"}],
                },
            ],
        },
        {
            "id": "9990001",
            "kanji": [],
            "kana": [{"common": False, "text": "まっちゃ", "tags": []}],
            "sense": [
                {
                    "partOfSpeech": ["n"],
                    "info": [],
                    "gloss": [{"lang": "eng", "text": "matcha"}],
                }
            ],
        },
    ]
}


class TestJmdictConverter(unittest.TestCase):
    def test_kana_to_romaji_hepburn(self):
        self.assertEqual(convert_jmdict.kana_to_romaji("にほんご"), "nihongo")
        self.assertEqual(convert_jmdict.kana_to_romaji("まっちゃ"), "matcha")
        self.assertEqual(convert_jmdict.kana_to_romaji("きって"), "kitte")
        self.assertEqual(convert_jmdict.kana_to_romaji("しんぶん"), "shinbun")
        self.assertEqual(convert_jmdict.kana_to_romaji("きんえん"), "kin'en")
        self.assertEqual(convert_jmdict.kana_to_romaji("コーヒー"), "koohii")
        self.assertEqual(convert_jmdict.kana_to_romaji("スマホ"), "sumaho")

    def test_compute_frequency_rank(self):
        self.assertEqual(convert_jmdict.compute_frequency_rank(["ichi1", "nf01"]), 2001)
        self.assertEqual(convert_jmdict.compute_frequency_rank(["nf03"]), 3001)
        self.assertEqual(convert_jmdict.compute_frequency_rank(["ichi1"]), 3000)
        self.assertEqual(convert_jmdict.compute_frequency_rank(["spec2"]), 15000)
        self.assertIsNone(convert_jmdict.compute_frequency_rank([]))

    def test_parse_jmdict_xml_preserves_multi_sense_inherited_pos_and_vi_dict(self):
        vi_dict = {"飲む|のむ": "uống", "スマホ": "điện thoại thông minh"}
        entries = convert_jmdict.parse_jmdict_xml_stream(
            io.BytesIO(SAMPLE_JMDICT_XML.encode("utf-8")),
            vi_dict=vi_dict,
        )
        self.assertEqual(len(entries), 3)

        nihongo = entries[0]
        self.assertEqual(nihongo["source_entry_id"], "1582920")
        self.assertEqual(nihongo["frequency_rank"], 2001)
        self.assertEqual(nihongo["forms"][0]["text"], "日本語")
        self.assertEqual(nihongo["readings"][0]["romaji"], "nihongo")

        nomu = entries[1]
        self.assertEqual(len(nomu["senses"]), 2)
        self.assertEqual(nomu["senses"][0]["meanings"]["vi"], "uống")
        self.assertEqual(nomu["senses"][0]["meanings"]["en"], "to drink; to gulp")
        # Second sense inherits POS from first sense
        self.assertIn("VERB", nomu["senses"][1]["pos_categories"])
        self.assertEqual(nomu["senses"][1]["notes"], "also passive nuance")

        sumaho = entries[2]
        self.assertEqual(sumaho["forms"][0]["type"], "KANA")
        self.assertEqual(sumaho["forms"][0]["text"], "スマホ")
        self.assertEqual(sumaho["senses"][0]["meanings"]["vi"], "điện thoại thông minh")

    def test_parse_jmdict_simplified_json_and_common_filter(self):
        entries = convert_jmdict.parse_jmdict_simplified_data(
            SAMPLE_SIMPLIFIED_JSON,
            common_only=True,
        )
        self.assertEqual(len(entries), 1)
        self.assertEqual(entries[0]["source_entry_id"], "1358280")
        self.assertEqual(entries[0]["frequency_rank"], 3000)
        self.assertEqual(len(entries[0]["senses"]), 2)


class TestImporterEnhancements(unittest.TestCase):
    def test_supports_en_only_multi_sense_and_long_pos_truncation(self):
        item = {
            "source_code": "JMDICT",
            "source_entry_id": "JMDICT-TEST-MULTI",
            "jlpt": None,
            "frequency_rank": 2501,
            "forms": [{"text": "消しゴム", "type": "KANJI", "primary": True}],
            "readings": [{"reading": "けしごむ", "romaji": "keshigomu", "primary": True}],
            "senses": [
                {
                    "sense_order": 1,
                    "pos": "n, vs, adj-no, exp, aux-v, v5r (very long descriptor exceeding fifty chars)",
                    "pos_categories": ["NOUN", "VERB"],
                    "meanings": {"en": "eraser; rubber"},
                },
                {
                    "sense_order": 2,
                    "pos": "n",
                    "pos_categories": ["NOUN"],
                    "meanings": {"vi": "cục tẩy", "en": "india rubber"},
                },
            ],
        }

        importer.validate_item(item)
        idx = importer.build_search_index_fields(item)
        self.assertEqual(idx["frequency_rank"], 2501)
        self.assertEqual(idx["forms_kana_norm"], "消しごむ")
        self.assertEqual(idx["readings_kana_norm"], "けしごむ")
        self.assertEqual(idx["meanings_vi_text"], "cục tẩy")
        self.assertEqual(idx["meanings_vi_ascii"], "cuc tay")
        self.assertIn("eraser; rubber", idx["meanings_en_text"])
        self.assertIn("india rubber", idx["meanings_en_text"])
        self.assertEqual(idx["pos_mask"], importer.POS_BITMASK["NOUN"] | importer.POS_BITMASK["VERB"])

        sql = importer.generate_incremental_sql([item])
        self.assertEqual(sql.count("INSERT INTO dictionary_senses"), 2)
        self.assertIn("meanings_vi_text", sql)
        self.assertIn("forms_kana_norm", sql)
        self.assertNotIn("meanings_text", sql)
        self.assertNotIn("meanings_ascii", sql)
        # Ensure part_of_speech in SQL does not exceed VARCHAR(50)
        senses = importer.normalize_senses(item)
        self.assertLessEqual(len(senses[0]["pos"]), 50)

    def test_existing_180_json_remains_compatible(self):
        sample_path = SCRIPTS_DIR / "data" / "jmdict_supplement_180.json"
        with open(sample_path, "r", encoding="utf-8") as f:
            data = json.load(f)
        for entry in data[:5]:
            importer.validate_item(entry)
        sql = importer.generate_incremental_sql(data[:3])
        self.assertIn("INSERT INTO dictionary_search_index", sql)
        self.assertIn("meanings_vi_text", sql)
        self.assertNotIn("meanings_ascii", sql)


if __name__ == "__main__":
    unittest.main()

