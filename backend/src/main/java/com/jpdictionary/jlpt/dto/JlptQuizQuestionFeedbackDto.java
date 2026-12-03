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
public class JlptQuizQuestionFeedbackDto {

    private String questionKey;
    private String selectedAnswer;
    private String correctAnswer;
    private boolean correct;
    private String explanation;
}

