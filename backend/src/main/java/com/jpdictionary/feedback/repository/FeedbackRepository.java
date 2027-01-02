package com.jpdictionary.feedback.repository;

import com.jpdictionary.feedback.entity.Feedback;
import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface FeedbackRepository extends JpaRepository<Feedback, Long> {

    Page<Feedback> findByUserIdOrderByCreatedAtDescIdDesc(Long userId, Pageable pageable);

    Optional<Feedback> findByIdAndUserId(Long id, Long userId);

    long countByStatus(FeedbackStatus status);

    @Query("""
            SELECT f FROM Feedback f
            WHERE (:status IS NULL OR f.status = :status)
              AND (:category IS NULL OR f.category = :category)
            ORDER BY f.createdAt DESC, f.id DESC
            """)
    Page<Feedback> findForAdmin(
            @Param("status") FeedbackStatus status,
            @Param("category") FeedbackCategory category,
            Pageable pageable
    );
}

