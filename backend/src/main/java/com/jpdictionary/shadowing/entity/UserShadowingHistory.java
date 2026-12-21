package com.jpdictionary.shadowing.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "user_shadowing_history")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserShadowingHistory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "video_id", nullable = false)
    private Long videoId;

    @Builder.Default
    @Column(name = "last_position_ms", nullable = false)
    private int lastPositionMs = 0;

    @Column(name = "last_practiced_at", nullable = false)
    private LocalDateTime lastPracticedAt;

    @PrePersist
    void onCreate() {
        if (lastPracticedAt == null) {
            lastPracticedAt = LocalDateTime.now();
        }
    }
}

