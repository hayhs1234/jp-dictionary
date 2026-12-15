package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JlptTopicVocabItemRepository extends JpaRepository<JlptTopicVocabItem, Long> {

    @Query("SELECT v FROM JlptTopicVocabItem v "
            + "JOIN FETCH v.dictionaryEntry "
            + "WHERE v.topic.id = :topicId "
            + "ORDER BY v.displayOrder ASC, v.id ASC")
    List<JlptTopicVocabItem> findAllWithEntryByTopicId(@Param("topicId") Long topicId);

    @Query("SELECT v FROM JlptTopicVocabItem v "
            + "JOIN FETCH v.dictionaryEntry "
            + "WHERE v.topic.jlptLevel = :level AND v.topic.published = true "
            + "ORDER BY v.topic.displayOrder ASC, v.displayOrder ASC, v.id ASC")
    List<JlptTopicVocabItem> findAllWithEntryByLevel(@Param("level") String level);

    @Query("SELECT v.topic.id AS topicId, v.dictionaryEntry.id AS itemId "
            + "FROM JlptTopicVocabItem v "
            + "WHERE v.topic.jlptLevel = :level AND v.topic.published = true")
    List<JlptTopicItemProjection> findTopicItemPairsByLevel(@Param("level") String level);

    boolean existsByDictionaryEntryId(Long dictionaryEntryId);
}

