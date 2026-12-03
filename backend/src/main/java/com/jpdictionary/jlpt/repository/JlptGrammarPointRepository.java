package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.JlptGrammarPoint;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JlptGrammarPointRepository extends JpaRepository<JlptGrammarPoint, Long> {

    @Query("SELECT DISTINCT g FROM JlptGrammarPoint g "
            + "LEFT JOIN FETCH g.examples "
            + "WHERE g.topic.id = :topicId "
            + "ORDER BY g.displayOrder ASC, g.id ASC")
    List<JlptGrammarPoint> findAllWithExamplesByTopicId(@Param("topicId") Long topicId);

    @Query("SELECT g.topic.id AS topicId, g.id AS itemId "
            + "FROM JlptGrammarPoint g "
            + "WHERE g.topic.jlptLevel = :level AND g.topic.published = true")
    List<JlptTopicItemProjection> findTopicItemPairsByLevel(@Param("level") String level);
}

