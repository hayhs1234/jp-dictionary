package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.JlptTopic;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface JlptTopicRepository extends JpaRepository<JlptTopic, Long> {

    List<JlptTopic> findAllByPublishedTrueOrderByDisplayOrderAscIdAsc();

    List<JlptTopic> findAllByJlptLevelAndPublishedTrueOrderBySkillTypeAscDisplayOrderAscIdAsc(String jlptLevel);

    Optional<JlptTopic> findByIdAndPublishedTrue(Long id);
}

