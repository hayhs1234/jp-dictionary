package com.jpdictionary.flashcard.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FlashcardDto {

    private Long id;
    private Long deckId;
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
    private Integer intervalDays;
    private BigDecimal easeFactor;
    private Integer repetitions;
    private LocalDateTime nextReviewAt;
    private LocalDateTime createdAt;
}

