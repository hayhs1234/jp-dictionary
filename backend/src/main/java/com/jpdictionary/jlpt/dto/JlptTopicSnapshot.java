package com.jpdictionary.jlpt.dto;

import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.enums.JlptSkillType;

public record JlptTopicSnapshot(
        Long id,
        String code,
        String jlptLevel,
        JlptSkillType skillType,
        String title,
        String description,
        Integer displayOrder,
        Integer estimatedMinutes
) {

    public static JlptTopicSnapshot from(JlptTopic topic) {
        return new JlptTopicSnapshot(
                topic.getId(),
                topic.getCode(),
                topic.getJlptLevel(),
                topic.getSkillType(),
                topic.getTitle(),
                topic.getDescription(),
                topic.getDisplayOrder(),
                topic.getEstimatedMinutes()
        );
    }
}

