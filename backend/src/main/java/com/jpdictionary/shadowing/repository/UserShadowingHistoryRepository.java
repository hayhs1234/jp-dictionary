package com.jpdictionary.shadowing.repository;

import com.jpdictionary.shadowing.entity.UserShadowingHistory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserShadowingHistoryRepository extends JpaRepository<UserShadowingHistory, Long> {

    Optional<UserShadowingHistory> findByUserIdAndVideoId(Long userId, Long videoId);

    Page<UserShadowingHistory> findByUserIdOrderByLastPracticedAtDesc(Long userId, Pageable pageable);
}

