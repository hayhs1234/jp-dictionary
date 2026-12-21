package com.jpdictionary.shadowing.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingVideoDetailDto {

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
    private boolean fromCache;
    private Integer lastPositionMs;
    private List<ShadowingSegmentDto> segments;
}

