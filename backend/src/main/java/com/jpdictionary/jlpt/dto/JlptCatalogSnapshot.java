package com.jpdictionary.jlpt.dto;

import java.util.List;
import java.util.Map;

public record JlptCatalogSnapshot(
        List<JlptTopicSnapshot> topics,
        Map<Long, List<Long>> vocabItemIdsByTopic,
        Map<Long, List<Long>> kanjiItemIdsByTopic,
        Map<Long, List<Long>> grammarItemIdsByTopic
) {

    public static JlptCatalogSnapshot empty() {
        return new JlptCatalogSnapshot(List.of(), Map.of(), Map.of(), Map.of());
    }
}

