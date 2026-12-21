package com.jpdictionary.shadowing.entity;

import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.enums.ViTranslationStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "shadowing_videos")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingVideo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "youtube_video_id", nullable = false, unique = true, length = 16)
    private String youtubeVideoId;

    @Column(name = "title", nullable = false, length = 255)
    private String title;

    @Column(name = "channel_name", length = 150)
    private String channelName;

    @Column(name = "thumbnail_url", length = 500)
    private String thumbnailUrl;

    @Builder.Default
    @Column(name = "duration_seconds", nullable = false)
    private int durationSeconds = 0;

    @Column(name = "jlpt_level", length = 10)
    private String jlptLevel;

    @Enumerated(EnumType.STRING)
    @Column(name = "transcript_source", nullable = false, length = 24)
    private TranscriptSource transcriptSource;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "vi_translation_status", nullable = false, length = 24)
    private ViTranslationStatus viTranslationStatus = ViTranslationStatus.NONE;

    @Builder.Default
    @Column(name = "is_featured", nullable = false)
    private boolean featured = false;

    @Builder.Default
    @Column(name = "is_hidden", nullable = false)
    private boolean hidden = false;

    @Column(name = "created_by")
    private Long createdBy;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    void onCreate() {
        LocalDateTime now = LocalDateTime.now();
        if (createdAt == null) {
            createdAt = now;
        }
        updatedAt = now;
        if (viTranslationStatus == null) {
            viTranslationStatus = ViTranslationStatus.NONE;
        }
    }

    @PreUpdate
    void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}

