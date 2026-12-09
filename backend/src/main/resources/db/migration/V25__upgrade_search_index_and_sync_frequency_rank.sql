-- ========================================================
-- Migration V25:
-- 1. Upgrade dictionary_search_index:
--    - Split meanings into meanings_vi_text, meanings_vi_ascii, meanings_en_text
--    - Add forms_kana_norm & readings_kana_norm for mixed Kanji+Katakana queries
--    - Separate FULLTEXT (ngram) indexes for Japanese, Romaji, Vietnamese, English
-- 2. Backfill frequency_rank for core entries from V2, V3, V10 without colliding
--    with V18-V22 roadmap ranks (strict order: N5 < N4 < N3 < N2 < N1)
-- ========================================================

SET NAMES utf8mb4;
SET SESSION group_concat_max_len = 65535;

-- 1. Shift V20 (N3), V21 (N2), V22 (N1) ranks slightly to open head slots for V2/V3/V10
UPDATE dictionary_entries
SET frequency_rank = frequency_rank + 40
WHERE jlpt_level = 3
  AND source_code = 'CURATED'
  AND source_entry_id REGEXP '^N3-[1-9][0-9]{2}$'
  AND frequency_rank IS NOT NULL;

UPDATE dictionary_entries
SET frequency_rank = frequency_rank + 70
WHERE jlpt_level = 2
  AND source_code = 'CURATED'
  AND source_entry_id REGEXP '^N2-[1-9][0-9]{2}$'
  AND frequency_rank IS NOT NULL;

UPDATE dictionary_entries
SET frequency_rank = frequency_rank + 90
WHERE jlpt_level = 1
  AND source_code = 'CURATED'
  AND source_entry_id REGEXP '^N1-[1-9][0-9]{2}$'
  AND frequency_rank IS NOT NULL;

-- 2. Assign frequency_rank to unranked V2/V3/V10 entries within their JLPT bands
UPDATE dictionary_entries e
INNER JOIN (
    SELECT
        id,
        jlpt_level,
        ROW_NUMBER() OVER (
            PARTITION BY jlpt_level
            ORDER BY CASE WHEN source_code = 'JMDICT' THEN 0 ELSE 1 END, id ASC
        ) AS rn
    FROM dictionary_entries
    WHERE frequency_rank IS NULL
      AND jlpt_level IS NOT NULL
) ranked ON ranked.id = e.id
SET e.frequency_rank = CASE
    WHEN ranked.jlpt_level = 5 AND ranked.rn <= 30 THEN ranked.rn
    WHEN ranked.jlpt_level = 5 THEN 130 + (ranked.rn - 30)
    WHEN ranked.jlpt_level = 4 THEN 165 + ranked.rn
    WHEN ranked.jlpt_level = 3 THEN 345 + ranked.rn
    WHEN ranked.jlpt_level = 2 THEN 685 + ranked.rn
    WHEN ranked.jlpt_level = 1 THEN 1093 + ranked.rn
    ELSE e.frequency_rank
END;

-- 3. Evolve dictionary_search_index schema safely under MySQL 8.0 strict mode
ALTER TABLE dictionary_search_index
    DROP INDEX ft_dsi_jp_ngram,
    DROP INDEX ft_dsi_meaning_ngram,
    ADD COLUMN forms_kana_norm TEXT NULL AFTER readings_text,
    ADD COLUMN readings_kana_norm TEXT NULL AFTER forms_kana_norm,
    ADD COLUMN meanings_vi_text TEXT NULL AFTER romaji_text,
    ADD COLUMN meanings_vi_ascii TEXT NULL AFTER meanings_vi_text,
    ADD COLUMN meanings_en_text TEXT NULL AFTER meanings_vi_ascii;

UPDATE dictionary_search_index d
INNER JOIN dictionary_entries e ON e.id = d.entry_id
SET
    d.frequency_rank = e.frequency_rank,
    d.forms_kana_norm = COALESCE(d.forms_text, ''),
    d.readings_kana_norm = COALESCE(d.readings_text, ''),
    d.meanings_vi_text = COALESCE((
        SELECT GROUP_CONCAT(TRIM(g.meaning) ORDER BY s.sense_order ASC, g.display_order ASC SEPARATOR '; ')
        FROM dictionary_senses s
        INNER JOIN sense_glosses g ON g.sense_id = s.id
        WHERE s.entry_id = d.entry_id
          AND LOWER(g.language_code) = 'vi'
          AND TRIM(g.meaning) <> ''
    ), ''),
    d.meanings_en_text = COALESCE((
        SELECT GROUP_CONCAT(TRIM(g.meaning) ORDER BY s.sense_order ASC, g.display_order ASC SEPARATOR '; ')
        FROM dictionary_senses s
        INNER JOIN sense_glosses g ON g.sense_id = s.id
        WHERE s.entry_id = d.entry_id
          AND LOWER(g.language_code) = 'en'
          AND TRIM(g.meaning) <> ''
    ), ''),
    d.meanings_vi_ascii = '',
    d.ascii_synced = FALSE,
    d.meili_synced = FALSE,
    d.meili_synced_at = NULL;

ALTER TABLE dictionary_search_index
    DROP COLUMN meanings_text,
    DROP COLUMN meanings_ascii,
    MODIFY COLUMN forms_kana_norm TEXT NOT NULL,
    MODIFY COLUMN readings_kana_norm TEXT NOT NULL,
    MODIFY COLUMN meanings_vi_text TEXT NOT NULL,
    MODIFY COLUMN meanings_vi_ascii TEXT NOT NULL,
    MODIFY COLUMN meanings_en_text TEXT NOT NULL,
    ADD FULLTEXT INDEX ft_dsi_jp_ngram (forms_text, readings_text, forms_kana_norm, readings_kana_norm) WITH PARSER ngram,
    ADD FULLTEXT INDEX ft_dsi_meaning_vi_ngram (meanings_vi_text, meanings_vi_ascii) WITH PARSER ngram,
    ADD FULLTEXT INDEX ft_dsi_meaning_en_ngram (meanings_en_text) WITH PARSER ngram;
