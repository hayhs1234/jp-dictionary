package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.jlpt.dto.JlptCatalogSnapshot;
import com.jpdictionary.jlpt.dto.JlptTopicSnapshot;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptKanjiAnswerProjection;
import com.jpdictionary.jlpt.repository.JlptTopicItemProjection;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class JlptCatalogCacheService {

    private final JlptTopicRepository topicRepository;
    private final JlptTopicVocabItemRepository vocabItemRepository;
    private final JlptTopicKanjiItemRepository kanjiItemRepository;
    private final JlptGrammarPointRepository grammarPointRepository;

    @Cacheable(cacheNames = CacheConfig.JLPT_ROADMAP_CATALOG, key = "'all'")
    @Transactional(readOnly = true)
    public JlptCatalogSnapshot getRoadmapCatalog() {
        List<JlptTopic> rawTopics = topicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc();
        if (rawTopics == null || rawTopics.isEmpty()) {
            return JlptCatalogSnapshot.empty();
        }
        List<JlptTopicSnapshot> topics = rawTopics.stream()
                .map(JlptTopicSnapshot::from)
                .toList();
        return new JlptCatalogSnapshot(
                new ArrayList<>(topics),
                groupTopicItems(vocabItemRepository.findAllPublishedTopicItemPairs()),
                groupTopicItems(kanjiItemRepository.findAllPublishedTopicItemPairs()),
                groupTopicItems(grammarPointRepository.findAllPublishedTopicItemPairs())
        );
    }

    @Cacheable(cacheNames = CacheConfig.JLPT_QUIZ_DISTRACTORS, key = "'VOCAB:' + #level")
    @Transactional(readOnly = true)
    public List<String> getVocabDistractorPool(String level) {
        List<String> rawMeanings = vocabItemRepository.findDistinctCoreMeaningsByLevel(level);
        if (rawMeanings == null || rawMeanings.isEmpty()) {
            return List.of();
        }
        Set<String> distinct = new LinkedHashSet<>();
        for (String meaning : rawMeanings) {
            if (meaning != null) {
                String trimmed = meaning.trim();
                if (!trimmed.isEmpty()) {
                    distinct.add(trimmed);
                }
            }
        }
        return new ArrayList<>(distinct);
    }

    @Cacheable(cacheNames = CacheConfig.JLPT_QUIZ_DISTRACTORS, key = "'KANJI:' + #level")
    @Transactional(readOnly = true)
    public List<String> getKanjiDistractorPool(String level) {
        List<JlptKanjiAnswerProjection> rows = kanjiItemRepository.findKanjiAnswerSourcesByLevel(level);
        if (rows == null || rows.isEmpty()) {
            return List.of();
        }
        Set<String> distinct = new LinkedHashSet<>();
        for (JlptKanjiAnswerProjection row : rows) {
            if (row == null) {
                continue;
            }
            String formatted = JlptQuizBuilder.formatKanjiQuizAnswer(row.getHanViet(), row.getMeaning());
            if (!formatted.isBlank()) {
                distinct.add(formatted);
            }
        }
        return new ArrayList<>(distinct);
    }

    private Map<Long, List<Long>> groupTopicItems(List<JlptTopicItemProjection> pairs) {
        if (pairs == null || pairs.isEmpty()) {
            return new HashMap<>();
        }
        Map<Long, List<Long>> grouped = new HashMap<>();
        for (JlptTopicItemProjection pair : pairs) {
            grouped.computeIfAbsent(pair.getTopicId(), key -> new ArrayList<>()).add(pair.getItemId());
        }
        return grouped;
    }
}

