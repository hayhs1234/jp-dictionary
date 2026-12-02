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
public class TranslatedSentenceDto {

    private int index;
    private String sourceText;
    private String translatedText;
    private List<TranslatedTokenDto> tokens;
}

