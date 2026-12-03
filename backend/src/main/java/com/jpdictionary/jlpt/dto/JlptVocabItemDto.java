package com.jpdictionary.jlpt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptVocabItemDto {

    private Long itemId;
    private Long topicItemId;
    private int displayOrder;
    private String writtenForm;
    private String reading;
    private String romaji;
    private String pitchAccent;
    private String coreMeaningVi;
    private String partOfSpeech;
    private String usageNote;
    private String exampleJapanese;
    private String exampleReading;
    private String exampleMeaningVi;
    private boolean learned;
    private String status;
}

