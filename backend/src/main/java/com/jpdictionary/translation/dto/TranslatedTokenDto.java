package com.jpdictionary.translation.dto;

import com.jpdictionary.dictionary.dto.FuriganaSegmentDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TranslatedTokenDto {

    private String surface;
    private String reading;
    private String lemma;
    private String partOfSpeech;
    private String partOfSpeechLabel;
    private boolean particle;
    private String particleHint;
    private List<FuriganaSegmentDto> furigana;
    private Long dictionaryEntryId;
}

