package com.jpdictionary.flashcard.entity;

import com.jpdictionary.flashcard.enums.ReviewRating;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "review_logs")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "flashcard_id", nullable = false)
    private Flashcard flashcard;

    @Column(name = "reviewed_at", nullable = false)
    private LocalDateTime reviewedAt;

    @Enumerated(EnumType.STRING)
    @Column(name = "rating", nullable = false, length = 20)
    private ReviewRating rating;

    @Builder.Default
    @Column(name = "previous_interval_days", nullable = false)
    private Integer previousIntervalDays = 0;

    @Builder.Default
    @Column(name = "next_interval_days", nullable = false)
    private Integer nextIntervalDays = 0;

    @Column(name = "response_time_ms")
    private Integer responseTimeMs;

    @PrePersist
    void ensureReviewedAt() {
        if (reviewedAt == null) {
            reviewedAt = LocalDateTime.now();
        }
    }
}

