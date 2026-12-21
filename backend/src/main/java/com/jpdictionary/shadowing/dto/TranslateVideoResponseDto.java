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
public class TranslateVideoResponseDto {

    private Long videoId;
    private String viTranslationStatus;
    private int translatedCount;
    private List<ShadowingSegmentDto> segments;
}

