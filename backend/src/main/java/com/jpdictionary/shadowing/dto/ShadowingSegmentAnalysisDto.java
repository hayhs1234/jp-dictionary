package com.jpdictionary.shadowing.dto;

import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingSegmentAnalysisDto {

    private Long segmentId;
    private String textJa;
    private List<TranslatedTokenDto> tokens;
    private List<ParticleNoteDto> keyParticles;
}

