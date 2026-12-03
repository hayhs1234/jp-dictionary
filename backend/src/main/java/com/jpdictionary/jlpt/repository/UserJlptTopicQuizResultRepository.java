package com.jpdictionary.jlpt.repository;

import com.jpdictionary.jlpt.entity.UserJlptTopicQuizResult;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserJlptTopicQuizResultRepository extends JpaRepository<UserJlptTopicQuizResult, Long> {

    List<UserJlptTopicQuizResult> findAllByUserId(Long userId);

    Optional<UserJlptTopicQuizResult> findByUserIdAndTopicId(Long userId, Long topicId);
}

