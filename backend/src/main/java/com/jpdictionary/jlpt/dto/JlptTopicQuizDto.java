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
public class JlptTopicQuizDto {

    private Long topicId;
    private String topicTitle;
    private String jlptLevel;
    private String skillType;
    private int passThresholdPercent;
    private List<JlptQuizQuestionDto> questions;
}

