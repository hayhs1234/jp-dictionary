package com.jpdictionary.flashcard.repository;

import com.jpdictionary.flashcard.entity.ReviewLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;

@Repository
public interface ReviewLogRepository extends JpaRepository<ReviewLog, Long> {

    @Query("SELECT COUNT(r) FROM ReviewLog r "
            + "WHERE r.flashcard.deck.user.id = :userId "
            + "AND r.reviewedAt >= :since")
    long countReviewedSinceByUserId(
            @Param("userId") Long userId,
            @Param("since") LocalDateTime since
    );

    @Query("SELECT COUNT(r) FROM ReviewLog r "
            + "WHERE r.flashcard.deck.id = :deckId "
            + "AND r.reviewedAt >= :since")
    long countReviewedSinceByDeckId(
            @Param("deckId") Long deckId,
            @Param("since") LocalDateTime since
    );
}

