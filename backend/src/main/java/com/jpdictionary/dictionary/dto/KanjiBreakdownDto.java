package com.jpdictionary.dictionary.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class KanjiBreakdownDto {
    private Long id;
    private String character;
    private Integer strokeCount;
    private String jlptLevel;
    private String hanViet;
    private String onReadings;
    private String kunReadings;
    private String meaning;
    private String radicals;

    @Builder.Default
    private boolean pendingEnrichment = false;

    @Builder.Default
    private boolean externalSynced = false;
}

