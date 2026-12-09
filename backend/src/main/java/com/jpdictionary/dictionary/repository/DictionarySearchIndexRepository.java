package com.jpdictionary.dictionary.repository;

import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;

@Repository
public interface DictionarySearchIndexRepository extends JpaRepository<DictionarySearchIndex, Long> {

    List<DictionarySearchIndex> findByAsciiSyncedFalse(Pageable pageable);

    List<DictionarySearchIndex> findByMeiliSyncedFalseOrderByEntryIdAsc(Pageable pageable);

    @Modifying
    @Query("UPDATE DictionarySearchIndex d SET d.meiliSynced = true, d.meiliSyncedAt = :syncedAt "
            + "WHERE d.entryId IN :entryIds")
    int markMeiliSynced(@Param("entryIds") Collection<Long> entryIds, @Param("syncedAt") LocalDateTime syncedAt);

    @Modifying
    @Query("UPDATE DictionarySearchIndex d SET d.meiliSynced = false, d.meiliSyncedAt = null")
    int resetAllMeiliSynced();

    @Query("SELECT e.id FROM DictionaryEntry e "
            + "WHERE NOT EXISTS (SELECT 1 FROM DictionarySearchIndex d WHERE d.entryId = e.id)")
    List<Long> findUnindexedEntryIds(Pageable pageable);

    @Query(value = "SELECT ranked.id "
            + "FROM ("
            + "  (SELECT f.entry_id AS id, "
            + "          CASE WHEN f.is_primary THEN 0 ELSE 2 END AS tier, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq, "
            + "          COALESCE(d.jlpt_level, 0) AS jlpt "
            + "   FROM dictionary_forms f "
            + "   INNER JOIN dictionary_search_index d ON d.entry_id = f.entry_id "
            + "   WHERE f.written_form LIKE :prefixPattern ESCAPE '!' "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY tier ASC, freq ASC, jlpt DESC, f.entry_id ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT r.entry_id AS id, "
            + "          CASE WHEN r.is_primary THEN 0 ELSE 2 END AS tier, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq, "
            + "          COALESCE(d.jlpt_level, 0) AS jlpt "
            + "   FROM dictionary_readings r "
            + "   INNER JOIN dictionary_search_index d ON d.entry_id = r.entry_id "
            + "   WHERE r.reading LIKE :prefixPattern ESCAPE '!' "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY tier ASC, freq ASC, jlpt DESC, r.entry_id ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT r.entry_id AS id, "
            + "          CASE WHEN r.is_primary THEN 1 ELSE 3 END AS tier, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq, "
            + "          COALESCE(d.jlpt_level, 0) AS jlpt "
            + "   FROM dictionary_readings r "
            + "   INNER JOIN dictionary_search_index d ON d.entry_id = r.entry_id "
            + "   WHERE :allowRomaji = TRUE "
            + "     AND r.romaji LIKE :prefixPattern ESCAPE '!' "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY tier ASC, freq ASC, jlpt DESC, r.entry_id ASC "
            + "   LIMIT :limit) "
            + ") ranked "
            + "GROUP BY ranked.id "
            + "ORDER BY MIN(ranked.tier) ASC, MIN(ranked.freq) ASC, MAX(ranked.jlpt) DESC, ranked.id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findPrefixMatchIds(
            @Param("prefixPattern") String prefixPattern,
            @Param("allowRomaji") boolean allowRomaji,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT ranked.id "
            + "FROM ("
            + "  (SELECT d.entry_id AS id, "
            + "          (MATCH(d.forms_text, d.readings_text, d.forms_kana_norm, d.readings_kana_norm) "
            + "           AGAINST(:jpBooleanQuery IN BOOLEAN MODE) * 3.0) AS score, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq "
            + "   FROM dictionary_search_index d "
            + "   WHERE MATCH(d.forms_text, d.readings_text, d.forms_kana_norm, d.readings_kana_norm) "
            + "         AGAINST(:jpBooleanQuery IN BOOLEAN MODE) "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY score DESC, freq ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT d.entry_id AS id, "
            + "          (MATCH(d.romaji_text) "
            + "           AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 2.0) AS score, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq "
            + "   FROM dictionary_search_index d "
            + "   WHERE :allowRomaji = TRUE "
            + "     AND MATCH(d.romaji_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY score DESC, freq ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT d.entry_id AS id, "
            + "          (MATCH(d.meanings_vi_text, d.meanings_vi_ascii) "
            + "           AGAINST(:viBooleanQuery IN BOOLEAN MODE) * 1.6) AS score, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq "
            + "   FROM dictionary_search_index d "
            + "   WHERE MATCH(d.meanings_vi_text, d.meanings_vi_ascii) "
            + "         AGAINST(:viBooleanQuery IN BOOLEAN MODE) "
            + "     AND (:shortTokenPattern IS NULL "
            + "          OR d.meanings_vi_text LIKE :shortTokenPattern ESCAPE '!' "
            + "          OR d.meanings_vi_ascii LIKE :shortTokenPattern ESCAPE '!') "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY score DESC, freq ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT d.entry_id AS id, "
            + "          (MATCH(d.meanings_vi_text, d.meanings_vi_ascii) "
            + "           AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 1.1) AS score, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq "
            + "   FROM dictionary_search_index d "
            + "   WHERE MATCH(d.meanings_vi_text, d.meanings_vi_ascii) "
            + "         AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "     AND (:shortTokenPattern IS NULL "
            + "          OR d.meanings_vi_text LIKE :shortTokenPattern ESCAPE '!' "
            + "          OR d.meanings_vi_ascii LIKE :shortTokenPattern ESCAPE '!') "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY score DESC, freq ASC "
            + "   LIMIT :limit) "
            + "  UNION ALL "
            + "  (SELECT d.entry_id AS id, "
            + "          (MATCH(d.meanings_en_text) "
            + "           AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 0.6) AS score, "
            + "          COALESCE(d.frequency_rank, 999999) AS freq "
            + "   FROM dictionary_search_index d "
            + "   WHERE :shortTokenPattern IS NULL "
            + "     AND MATCH(d.meanings_en_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "     AND (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "     AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "   ORDER BY score DESC, freq ASC "
            + "   LIMIT :limit)"
            + ") ranked "
            + "GROUP BY ranked.id "
            + "ORDER BY MAX(ranked.score) DESC, MIN(ranked.freq) ASC, ranked.id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findFulltextMatchIds(
            @Param("jpBooleanQuery") String jpBooleanQuery,
            @Param("viBooleanQuery") String viBooleanQuery,
            @Param("asciiBooleanQuery") String asciiBooleanQuery,
            @Param("shortTokenPattern") String shortTokenPattern,
            @Param("allowRomaji") boolean allowRomaji,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "  AND ("
            + "    CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "           '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "      LIKE :phraseWordPattern ESCAPE '!' "
            + "    OR (:allowAsciiMeaning = TRUE AND "
            + "        CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_ascii, ',', ' '), ';', ' '), "
            + "               '(', ' '), ')', ' '), ' ') LIKE :asciiPhraseWordPattern ESCAPE '!') "
            + "    OR (:token1WordPattern IS NOT NULL AND "
            + "        CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "               '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "          LIKE :token1WordPattern ESCAPE '!') "
            + "    OR (:token2WordPattern IS NOT NULL AND "
            + "        CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "               '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "          LIKE :token2WordPattern ESCAPE '!')"
            + "  ) "
            + "ORDER BY ("
            + "  CASE WHEN CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                    '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "            LIKE :phraseWordPattern ESCAPE '!' THEN 10 "
            + "       WHEN :allowAsciiMeaning = TRUE AND "
            + "            CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_ascii, ',', ' '), ';', ' '), "
            + "                    '(', ' '), ')', ' '), ' ') LIKE :asciiPhraseWordPattern ESCAPE '!' THEN 6 "
            + "       ELSE 0 END "
            + "  + CASE WHEN :token1WordPattern IS NOT NULL AND "
            + "              CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                      '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "                LIKE :token1WordPattern ESCAPE '!' THEN 2 ELSE 0 END "
            + "  + CASE WHEN :token2WordPattern IS NOT NULL AND "
            + "              CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                      '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "                LIKE :token2WordPattern ESCAPE '!' THEN 2 ELSE 0 END"
            + ") DESC, "
            + "CASE WHEN d.primary_meaning COLLATE utf8mb4_0900_as_ci LIKE :phrasePrefixPattern ESCAPE '!' "
            + "     THEN 0 ELSE 1 END ASC, "
            + "COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findVietnameseMeaningMatchIds(
            @Param("phraseWordPattern") String phraseWordPattern,
            @Param("asciiPhraseWordPattern") String asciiPhraseWordPattern,
            @Param("phrasePrefixPattern") String phrasePrefixPattern,
            @Param("token1WordPattern") String token1WordPattern,
            @Param("token2WordPattern") String token2WordPattern,
            @Param("allowAsciiMeaning") boolean allowAsciiMeaning,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "  AND (d.primary_romaji LIKE :prefixPattern ESCAPE '!' "
            + "       OR d.romaji_text LIKE :containsPattern ESCAPE '!') "
            + "ORDER BY CASE WHEN d.primary_romaji LIKE :prefixPattern ESCAPE '!' THEN 0 ELSE 1 END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findSingleCharRomajiIds(
            @Param("prefixPattern") String prefixPattern,
            @Param("containsPattern") String containsPattern,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "  AND (d.forms_text LIKE :containsPattern ESCAPE '!' "
            + "       OR d.readings_text LIKE :containsPattern ESCAPE '!' "
            + "       OR d.forms_kana_norm LIKE :containsPattern ESCAPE '!' "
            + "       OR d.readings_kana_norm LIKE :containsPattern ESCAPE '!') "
            + "ORDER BY CASE "
            + "           WHEN d.primary_form LIKE :containsPattern ESCAPE '!' THEN 0 "
            + "           WHEN d.primary_reading LIKE :containsPattern ESCAPE '!' THEN 1 "
            + "           ELSE 2 "
            + "         END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findSingleCharJpIds(
            @Param("containsPattern") String containsPattern,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "  AND (d.meanings_vi_text LIKE :containsPattern ESCAPE '!' "
            + "       OR d.meanings_vi_ascii LIKE :asciiContainsPattern ESCAPE '!') "
            + "ORDER BY CASE WHEN d.meanings_vi_text LIKE :containsPattern ESCAPE '!' THEN 0 ELSE 1 END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Long> findSingleCharMeaningIds(
            @Param("containsPattern") String containsPattern,
            @Param("asciiContainsPattern") String asciiContainsPattern,
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit
    );

    @Query(value = "SELECT COUNT(*) "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0)",
            nativeQuery = true)
    long countIdsByFilters(
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask
    );

    @Query(value = "SELECT d.entry_id "
            + "FROM dictionary_search_index d "
            + "WHERE (:jlptLevel IS NULL OR d.jlpt_level = :jlptLevel) "
            + "  AND (:posMask IS NULL OR (d.pos_mask & :posMask) > 0) "
            + "ORDER BY COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit OFFSET :offset",
            nativeQuery = true)
    List<Long> findIdsByFilters(
            @Param("jlptLevel") Byte jlptLevel,
            @Param("posMask") Integer posMask,
            @Param("limit") int limit,
            @Param("offset") int offset
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "INNER JOIN ("
            + "  SELECT ranked.id, MIN(ranked.tier) AS min_tier, MIN(ranked.freq) AS min_freq "
            + "  FROM ("
            + "    (SELECT f.entry_id AS id, "
            + "            CASE WHEN f.is_primary THEN 0 ELSE 2 END AS tier, "
            + "            COALESCE(idx.frequency_rank, 999999) AS freq "
            + "     FROM dictionary_forms f "
            + "     INNER JOIN dictionary_search_index idx ON idx.entry_id = f.entry_id "
            + "     WHERE f.written_form LIKE :prefixPattern ESCAPE '!' "
            + "     ORDER BY tier ASC, freq ASC, f.entry_id ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT r.entry_id AS id, "
            + "            CASE WHEN r.is_primary THEN 0 ELSE 2 END AS tier, "
            + "            COALESCE(idx.frequency_rank, 999999) AS freq "
            + "     FROM dictionary_readings r "
            + "     INNER JOIN dictionary_search_index idx ON idx.entry_id = r.entry_id "
            + "     WHERE r.reading LIKE :prefixPattern ESCAPE '!' "
            + "     ORDER BY tier ASC, freq ASC, r.entry_id ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT r.entry_id AS id, "
            + "            CASE WHEN r.is_primary THEN 1 ELSE 3 END AS tier, "
            + "            COALESCE(idx.frequency_rank, 999999) AS freq "
            + "     FROM dictionary_readings r "
            + "     INNER JOIN dictionary_search_index idx ON idx.entry_id = r.entry_id "
            + "     WHERE :allowRomaji = TRUE "
            + "       AND r.romaji LIKE :prefixPattern ESCAPE '!' "
            + "     ORDER BY tier ASC, freq ASC, r.entry_id ASC LIMIT :limit)"
            + "  ) ranked "
            + "  GROUP BY ranked.id "
            + "  ORDER BY min_tier ASC, min_freq ASC, ranked.id ASC "
            + "  LIMIT :limit"
            + ") top_ids ON top_ids.id = d.entry_id "
            + "ORDER BY top_ids.min_tier ASC, top_ids.min_freq ASC, d.entry_id ASC",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsPrefix(
            @Param("prefixPattern") String prefixPattern,
            @Param("allowRomaji") boolean allowRomaji,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "INNER JOIN ("
            + "  SELECT ranked.id, MAX(ranked.score) AS max_score, MIN(ranked.freq) AS min_freq "
            + "  FROM ("
            + "    (SELECT entry_id AS id, "
            + "            (MATCH(forms_text, readings_text, forms_kana_norm, readings_kana_norm) "
            + "             AGAINST(:jpBooleanQuery IN BOOLEAN MODE) * 3.0) AS score, "
            + "            COALESCE(frequency_rank, 999999) AS freq "
            + "     FROM dictionary_search_index "
            + "     WHERE MATCH(forms_text, readings_text, forms_kana_norm, readings_kana_norm) "
            + "           AGAINST(:jpBooleanQuery IN BOOLEAN MODE) "
            + "     ORDER BY score DESC, freq ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT entry_id AS id, "
            + "            (MATCH(romaji_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 2.0) AS score, "
            + "            COALESCE(frequency_rank, 999999) AS freq "
            + "     FROM dictionary_search_index "
            + "     WHERE :allowRomaji = TRUE "
            + "       AND MATCH(romaji_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "     ORDER BY score DESC, freq ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT entry_id AS id, "
            + "            (MATCH(meanings_vi_text, meanings_vi_ascii) "
            + "             AGAINST(:viBooleanQuery IN BOOLEAN MODE) * 1.6) AS score, "
            + "            COALESCE(frequency_rank, 999999) AS freq "
            + "     FROM dictionary_search_index "
            + "     WHERE MATCH(meanings_vi_text, meanings_vi_ascii) "
            + "           AGAINST(:viBooleanQuery IN BOOLEAN MODE) "
            + "       AND (:shortTokenPattern IS NULL "
            + "            OR meanings_vi_text LIKE :shortTokenPattern ESCAPE '!' "
            + "            OR meanings_vi_ascii LIKE :shortTokenPattern ESCAPE '!') "
            + "     ORDER BY score DESC, freq ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT entry_id AS id, "
            + "            (MATCH(meanings_vi_text, meanings_vi_ascii) "
            + "             AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 1.1) AS score, "
            + "            COALESCE(frequency_rank, 999999) AS freq "
            + "     FROM dictionary_search_index "
            + "     WHERE MATCH(meanings_vi_text, meanings_vi_ascii) "
            + "           AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "       AND (:shortTokenPattern IS NULL "
            + "            OR meanings_vi_text LIKE :shortTokenPattern ESCAPE '!' "
            + "            OR meanings_vi_ascii LIKE :shortTokenPattern ESCAPE '!') "
            + "     ORDER BY score DESC, freq ASC LIMIT :limit) "
            + "    UNION ALL "
            + "    (SELECT entry_id AS id, "
            + "            (MATCH(meanings_en_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) * 0.6) AS score, "
            + "            COALESCE(frequency_rank, 999999) AS freq "
            + "     FROM dictionary_search_index "
            + "     WHERE :shortTokenPattern IS NULL "
            + "       AND MATCH(meanings_en_text) AGAINST(:asciiBooleanQuery IN BOOLEAN MODE) "
            + "     ORDER BY score DESC, freq ASC LIMIT :limit)"
            + "  ) ranked "
            + "  GROUP BY ranked.id "
            + "  ORDER BY max_score DESC, min_freq ASC, ranked.id ASC "
            + "  LIMIT :limit"
            + ") top_ids ON top_ids.id = d.entry_id "
            + "ORDER BY top_ids.max_score DESC, top_ids.min_freq ASC, d.entry_id ASC",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsFulltext(
            @Param("jpBooleanQuery") String jpBooleanQuery,
            @Param("viBooleanQuery") String viBooleanQuery,
            @Param("asciiBooleanQuery") String asciiBooleanQuery,
            @Param("shortTokenPattern") String shortTokenPattern,
            @Param("allowRomaji") boolean allowRomaji,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "WHERE CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "             '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "        LIKE :phraseWordPattern ESCAPE '!' "
            + "   OR (:allowAsciiMeaning = TRUE AND "
            + "       CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_ascii, ',', ' '), ';', ' '), "
            + "              '(', ' '), ')', ' '), ' ') LIKE :asciiPhraseWordPattern ESCAPE '!') "
            + "   OR (:token1WordPattern IS NOT NULL AND "
            + "       CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "              '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "         LIKE :token1WordPattern ESCAPE '!') "
            + "   OR (:token2WordPattern IS NOT NULL AND "
            + "       CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "              '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "         LIKE :token2WordPattern ESCAPE '!') "
            + "ORDER BY ("
            + "  CASE WHEN CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                    '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "            LIKE :phraseWordPattern ESCAPE '!' THEN 10 "
            + "       WHEN :allowAsciiMeaning = TRUE AND "
            + "            CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_ascii, ',', ' '), ';', ' '), "
            + "                    '(', ' '), ')', ' '), ' ') LIKE :asciiPhraseWordPattern ESCAPE '!' THEN 6 "
            + "       ELSE 0 END "
            + "  + CASE WHEN :token1WordPattern IS NOT NULL AND "
            + "              CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                      '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "                LIKE :token1WordPattern ESCAPE '!' THEN 2 ELSE 0 END "
            + "  + CASE WHEN :token2WordPattern IS NOT NULL AND "
            + "              CONCAT(' ', REPLACE(REPLACE(REPLACE(REPLACE(d.meanings_vi_text, ',', ' '), ';', ' '), "
            + "                      '(', ' '), ')', ' '), ' ') COLLATE utf8mb4_0900_as_ci "
            + "                LIKE :token2WordPattern ESCAPE '!' THEN 2 ELSE 0 END"
            + ") DESC, "
            + "CASE WHEN d.primary_meaning COLLATE utf8mb4_0900_as_ci LIKE :phrasePrefixPattern ESCAPE '!' "
            + "     THEN 0 ELSE 1 END ASC, "
            + "COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsVietnameseMeaning(
            @Param("phraseWordPattern") String phraseWordPattern,
            @Param("asciiPhraseWordPattern") String asciiPhraseWordPattern,
            @Param("phrasePrefixPattern") String phrasePrefixPattern,
            @Param("token1WordPattern") String token1WordPattern,
            @Param("token2WordPattern") String token2WordPattern,
            @Param("allowAsciiMeaning") boolean allowAsciiMeaning,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "WHERE d.primary_romaji LIKE :prefixPattern ESCAPE '!' "
            + "   OR d.romaji_text LIKE :containsPattern ESCAPE '!' "
            + "ORDER BY CASE WHEN d.primary_romaji LIKE :prefixPattern ESCAPE '!' THEN 0 ELSE 1 END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsSingleCharRomaji(
            @Param("prefixPattern") String prefixPattern,
            @Param("containsPattern") String containsPattern,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "WHERE d.forms_text LIKE :containsPattern ESCAPE '!' "
            + "   OR d.readings_text LIKE :containsPattern ESCAPE '!' "
            + "   OR d.forms_kana_norm LIKE :containsPattern ESCAPE '!' "
            + "   OR d.readings_kana_norm LIKE :containsPattern ESCAPE '!' "
            + "ORDER BY CASE "
            + "           WHEN d.primary_form LIKE :containsPattern ESCAPE '!' THEN 0 "
            + "           WHEN d.primary_reading LIKE :containsPattern ESCAPE '!' THEN 1 "
            + "           ELSE 2 "
            + "         END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsSingleCharJp(
            @Param("containsPattern") String containsPattern,
            @Param("limit") int limit
    );

    @Query(value = "SELECT d.entry_id, d.primary_form, d.primary_reading, "
            + "       d.primary_romaji, d.primary_meaning, d.jlpt_level "
            + "FROM dictionary_search_index d "
            + "WHERE d.meanings_vi_text LIKE :containsPattern ESCAPE '!' "
            + "   OR d.meanings_vi_ascii LIKE :asciiContainsPattern ESCAPE '!' "
            + "ORDER BY CASE WHEN d.meanings_vi_text LIKE :containsPattern ESCAPE '!' THEN 0 ELSE 1 END, "
            + "         COALESCE(d.frequency_rank, 999999) ASC, d.jlpt_level DESC, d.entry_id ASC "
            + "LIMIT :limit",
            nativeQuery = true)
    List<Object[]> findSuggestionRowsSingleCharMeaning(
            @Param("containsPattern") String containsPattern,
            @Param("asciiContainsPattern") String asciiContainsPattern,
            @Param("limit") int limit
    );
}
