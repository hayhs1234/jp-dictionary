package com.jpdictionary.flashcard.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PublicFlashcardDto {

    private Long id;
    private String cardType;
    private Long dictionaryEntryId;
    private Long kanjiEntryId;
    private String kanji;
    private String hiragana;
    private String romaji;
    private String primaryMeaning;
    private String jlptLevel;
    private String hanViet;
    private String onReadings;
    private String kunReadings;
    private Integer strokeCount;
    private String radicals;
}

