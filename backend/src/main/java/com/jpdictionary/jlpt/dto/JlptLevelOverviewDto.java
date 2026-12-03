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
public class JlptLevelOverviewDto {

    private String level;
    private String title;
    private String description;
    private boolean available;
    private int totalVocab;
    private int learnedVocab;
    private int totalKanji;
    private int learnedKanji;
    private int totalGrammar;
    private int learnedGrammar;
    private int totalTopics;
    private int completedTopics;
    private int completionPercent;
    private JlptTopicSummaryDto recommendedNextTopic;
}

