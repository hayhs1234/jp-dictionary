import io
import json
import os
import sys
import tempfile
import types
import unittest
import warnings
import xml.etree.ElementTree as stdlib_et
from pathlib import Path
from unittest import mock

SCRIPTS_DIR = Path(__file__).resolve().parents[1]
if str(SCRIPTS_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPTS_DIR))

import convert_jmdict  # noqa: E402
import import_dictionary  # noqa: E402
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

    def test_parse_jmdict_xml_prefers_defusedxml_with_xxe_protections(self):
        recorded_calls = []

        def fake_iterparse(source, events=None, **kwargs):
            recorded_calls.append((events, kwargs))
            return stdlib_et.iterparse(source, events=events)

        fake_et = types.ModuleType("defusedxml.ElementTree")
        fake_et.iterparse = fake_iterparse
        fake_pkg = types.ModuleType("defusedxml")
        fake_pkg.ElementTree = fake_et

        with mock.patch.dict(
            sys.modules,
            {"defusedxml": fake_pkg, "defusedxml.ElementTree": fake_et},
        ):
            entries = convert_jmdict.parse_jmdict_xml_stream(
                io.BytesIO(SAMPLE_JMDICT_XML.encode("utf-8")),
            )

        self.assertEqual(len(entries), 3)
        self.assertEqual(len(recorded_calls), 1)
        events, kwargs = recorded_calls[0]
        self.assertEqual(events, ("end",))
        self.assertEqual(
            kwargs,
            {"forbid_dtd": False, "forbid_entities": False, "forbid_external": True},
        )

    def test_parse_jmdict_xml_falls_back_with_warning_when_defusedxml_missing(self):
        with mock.patch.dict(
            sys.modules,
            {"defusedxml": None, "defusedxml.ElementTree": None},
        ):
            with warnings.catch_warnings(record=True) as caught:
                warnings.simplefilter("always")
                entries = convert_jmdict.parse_jmdict_xml_stream(
                    io.BytesIO(SAMPLE_JMDICT_XML.encode("utf-8")),
                )

        self.assertEqual(len(entries), 3)
        self.assertTrue(
            any("defusedxml" in str(w.message) for w in caught),
            f"Expected warning mentioning defusedxml, got: {[str(w.message) for w in caught]}",
        )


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


class TestDbPasswordSecurity(unittest.TestCase):
    def test_parsers_have_no_hardcoded_weak_default_password(self):
        with mock.patch.dict(os.environ, {}, clear=True):
            dict_default = import_dictionary.build_arg_parser().get_default("password")
            supp_default = importer.build_arg_parser().get_default("password")

        self.assertIsNone(dict_default)
        self.assertIsNone(supp_default)

    def test_resolve_db_password_precedence_and_getpass_fallback(self):
        with mock.patch.dict(os.environ, {"DB_PASSWORD": "env-secret"}, clear=False):
            with mock.patch("getpass.getpass") as mock_getpass:
                self.assertEqual(
                    import_dictionary.resolve_db_password("cli-secret"),
                    "cli-secret",
                )
                self.assertEqual(
                    import_dictionary.resolve_db_password(None),
                    "env-secret",
                )
                mock_getpass.assert_not_called()

        env_without_pw = {k: v for k, v in os.environ.items() if k != "DB_PASSWORD"}
        with mock.patch.dict(os.environ, env_without_pw, clear=True):
            with mock.patch("getpass.getpass", return_value="prompt-secret") as mock_getpass:
                self.assertEqual(
                    import_dictionary.resolve_db_password(None),
                    "prompt-secret",
                )
                mock_getpass.assert_called_once()

            with mock.patch("getpass.getpass", side_effect=EOFError):
                with self.assertRaises(ValueError):
                    import_dictionary.resolve_db_password(None)

            with mock.patch("getpass.getpass", return_value=""):
                with self.assertRaises(ValueError):
                    import_dictionary.resolve_db_password(None)

    def test_sql_only_and_dry_run_do_not_prompt_for_password(self):
        env_without_pw = {k: v for k, v in os.environ.items() if k != "DB_PASSWORD"}
        with tempfile.TemporaryDirectory() as tmpdir:
            out_sql = str(Path(tmpdir) / "out.sql")
            with mock.patch.dict(os.environ, env_without_pw, clear=True):
                with mock.patch("getpass.getpass", side_effect=AssertionError("Should not prompt")):
                    import_dictionary.main(["--output", out_sql])
                    importer.main(["--dry-run"])
            self.assertTrue(Path(out_sql).exists())

    def test_direct_mode_uses_env_or_getpass_password(self):
        env_without_pw = {k: v for k, v in os.environ.items() if k != "DB_PASSWORD"}
        fake_cursor = mock.MagicMock()
        fake_conn = mock.MagicMock()
        fake_conn.cursor.return_value.__enter__.return_value = fake_cursor
        fake_pymysql = types.ModuleType("pymysql")
        fake_pymysql.connect = mock.MagicMock(return_value=fake_conn)

        with tempfile.TemporaryDirectory() as tmpdir:
            out_sql = str(Path(tmpdir) / "out.sql")
            with mock.patch.dict(os.environ, env_without_pw, clear=True):
                with mock.patch.dict(sys.modules, {"pymysql": fake_pymysql}):
                    with mock.patch("getpass.getpass", return_value="prompted-pw") as mock_getpass:
                        import_dictionary.main(["--output", out_sql, "--direct"])
                        mock_getpass.assert_called_once()
            self.assertEqual(fake_pymysql.connect.call_args.kwargs["password"], "prompted-pw")

        with mock.patch.dict(os.environ, {"DB_PASSWORD": "env-pw"}, clear=False):
            with mock.patch.object(importer, "import_directly_to_mysql", return_value=(1, 0)) as mock_import:
                with mock.patch("getpass.getpass", side_effect=AssertionError("Should not prompt")):
                    importer.main(["--direct"])
            self.assertEqual(mock_import.call_args.args[4], "env-pw")


if __name__ == "__main__":
    unittest.main()

