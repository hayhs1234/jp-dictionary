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
public class JlptQuizResultDto {

    private Long topicId;
    private int score;
    private int totalQuestions;
    private int scorePercent;
    private boolean passed;
    private boolean persisted;
    private List<JlptQuizQuestionFeedbackDto> feedback;
}

