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
public class JlptTopicSummaryDto {

    private Long id;
    private String code;
    private String jlptLevel;
    private String skillType;
    private String title;
    private String description;
    private int displayOrder;
    private int estimatedMinutes;
    private int totalItems;
    private int learnedItems;
    private int completionPercent;
    private boolean quizPassed;
    private Integer bestQuizScore;
    private Integer totalQuizQuestions;
}

