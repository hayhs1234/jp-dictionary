package com.jpdictionary.translation.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TranslateResponseDto {

    private String sourceLang;
    private String targetLang;
    private String provider;
    private String tone;
    private String sourceText;
    private String translatedText;
    private List<TranslatedSentenceDto> sentences;
    private List<ParticleNoteDto> keyParticles;
    private boolean cached;
}

