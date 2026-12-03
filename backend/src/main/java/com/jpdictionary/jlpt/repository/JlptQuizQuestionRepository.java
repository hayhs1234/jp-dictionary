package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.JlptQuizQuestion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JlptQuizQuestionRepository extends JpaRepository<JlptQuizQuestion, Long> {

    List<JlptQuizQuestion> findAllByTopicIdOrderByDisplayOrderAscIdAsc(Long topicId);
}

