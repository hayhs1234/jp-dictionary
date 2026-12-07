package com.jpdictionary.dictionary.repository;

import com.jpdictionary.dictionary.entity.KanjiEntry;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

@Repository
public interface KanjiEntryRepository extends JpaRepository<KanjiEntry, Long> {

    Optional<KanjiEntry> findByCharacterText(String characterText);

    List<KanjiEntry> findByCharacterTextIn(Collection<String> characterTexts);

    @Query("SELECT k FROM KanjiEntry k WHERE k.frequencyRank IS NOT NULL ORDER BY k.frequencyRank ASC")
    List<KanjiEntry> findTopTrendingKanji(Pageable pageable);

    @Query("""
            SELECT k FROM KanjiEntry k
            WHERE (:jlptLevel IS NULL OR k.jlptLevel = :jlptLevel)
              AND (
                :keyword IS NULL
                OR LOWER(k.characterText) LIKE LOWER(CONCAT('%', :keyword, '%'))
                OR LOWER(k.hanViet) LIKE LOWER(CONCAT('%', :keyword, '%'))
                OR LOWER(COALESCE(k.onReadings, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                OR LOWER(COALESCE(k.kunReadings, '')) LIKE LOWER(CONCAT('%', :keyword, '%'))
                OR LOWER(k.meaning) LIKE LOWER(CONCAT('%', :keyword, '%'))
              )
            ORDER BY CASE WHEN k.frequencyRank IS NULL THEN 1 ELSE 0 END ASC,
                     k.frequencyRank ASC,
                     k.id DESC
            """)
    Page<KanjiEntry> searchKanjiEntries(
            @Param("keyword") String keyword,
            @Param("jlptLevel") String jlptLevel,
            Pageable pageable
    );
}
