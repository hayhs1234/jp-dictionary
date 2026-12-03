package com.jpdictionary.jlpt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptLevelDetailDto {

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
    private int completionPercent;
    private JlptTopicSummaryDto recommendedNextTopic;
    private List<JlptTopicSummaryDto> vocabTopics;
    private List<JlptTopicSummaryDto> kanjiTopics;
    private List<JlptTopicSummaryDto> grammarTopics;
}

