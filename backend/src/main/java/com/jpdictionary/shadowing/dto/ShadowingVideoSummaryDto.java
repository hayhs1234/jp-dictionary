package com.jpdictionary.shadowing.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingVideoSummaryDto {

    private Long id;
    private String youtubeVideoId;
    private String title;
    private String channelName;
    private String thumbnailUrl;
    private int durationSeconds;
    private String jlptLevel;
    private String transcriptSource;
    private String viTranslationStatus;
    private boolean featured;
    private boolean hidden;
    private long segmentCount;
    private Integer lastPositionMs;
    private LocalDateTime lastPracticedAt;
    private LocalDateTime createdAt;
}

