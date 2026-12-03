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
public class JlptKanjiItemDto {

    private Long itemId;
    private Long topicItemId;
    private int displayOrder;
    private String character;
    private int strokeCount;
    private String jlptLevel;
    private String hanViet;
    private String onReadings;
    private String kunReadings;
    private String meaning;
    private String radicals;
    private String mnemonicNote;
    private String sampleWords;
    private boolean learned;
    private String status;
}

