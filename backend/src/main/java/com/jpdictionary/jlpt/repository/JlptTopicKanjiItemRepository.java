package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JlptTopicKanjiItemRepository extends JpaRepository<JlptTopicKanjiItem, Long> {

    @Query("SELECT k FROM JlptTopicKanjiItem k "
            + "JOIN FETCH k.kanjiEntry "
            + "WHERE k.topic.id = :topicId "
            + "ORDER BY k.displayOrder ASC, k.id ASC")
    List<JlptTopicKanjiItem> findAllWithKanjiByTopicId(@Param("topicId") Long topicId);

    @Query("SELECT k FROM JlptTopicKanjiItem k "
            + "JOIN FETCH k.kanjiEntry "
            + "WHERE k.topic.jlptLevel = :level AND k.topic.published = true "
            + "ORDER BY k.topic.displayOrder ASC, k.displayOrder ASC, k.id ASC")
    List<JlptTopicKanjiItem> findAllWithKanjiByLevel(@Param("level") String level);

    @Query("SELECT k.topic.id AS topicId, k.kanjiEntry.id AS itemId "
            + "FROM JlptTopicKanjiItem k "
            + "WHERE k.topic.jlptLevel = :level AND k.topic.published = true")
    List<JlptTopicItemProjection> findTopicItemPairsByLevel(@Param("level") String level);

    boolean existsByKanjiEntryId(Long kanjiEntryId);
}

