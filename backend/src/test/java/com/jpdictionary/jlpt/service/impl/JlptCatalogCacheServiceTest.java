package com.jpdictionary.jlpt.service.impl;

import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.jlpt.dto.JlptCatalogSnapshot;
import com.jpdictionary.jlpt.dto.JlptTopicSnapshot;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.enums.JlptSkillType;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptKanjiAnswerProjection;
import com.jpdictionary.jlpt.repository.JlptTopicItemProjection;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class JlptCatalogCacheServiceTest {

    @Mock
    private JlptTopicRepository topicRepository;

    @Mock
    private JlptTopicVocabItemRepository vocabItemRepository;

    @Mock
    private JlptTopicKanjiItemRepository kanjiItemRepository;

    @Mock
    private JlptGrammarPointRepository grammarPointRepository;

    @InjectMocks
    private JlptCatalogCacheService catalogCacheService;

    @Test
    void getRoadmapCatalogShouldBatchAllPublishedTopicsAndSupportJsonRoundTrip() throws Exception {
        JlptTopic vocabTopic = JlptTopic.builder()
                .id(1L).code("N5_VOCAB_01").jlptLevel("N5").skillType(JlptSkillType.VOCAB)
                .title("Chào hỏi").description("Cơ bản").displayOrder(1).estimatedMinutes(15).published(true)
                .build();
        JlptTopic kanjiTopic = JlptTopic.builder()
                .id(11L).code("N5_KANJI_01").jlptLevel("N5").skillType(JlptSkillType.KANJI)
                .title("Thời gian").description("Kanji").displayOrder(1).estimatedMinutes(20).published(true)
                .build();
        JlptTopic grammarTopic = JlptTopic.builder()
                .id(21L).code("N5_GRAMMAR_01").jlptLevel("N5").skillType(JlptSkillType.GRAMMAR)
                .title("Cấu trúc").description("Grammar").displayOrder(1).estimatedMinutes(25).published(true)
                .build();

        when(topicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc())
                .thenReturn(List.of(vocabTopic, kanjiTopic, grammarTopic));
        when(vocabItemRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of(pair(1L, 100L), pair(1L, 101L)));
        when(kanjiItemRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of(pair(11L, 200L)));
        when(grammarPointRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of(pair(21L, 300L)));

        JlptCatalogSnapshot snapshot = catalogCacheService.getRoadmapCatalog();

        assertEquals(3, snapshot.topics().size());
        assertEquals(List.of(100L, 101L), snapshot.vocabItemIdsByTopic().get(1L));
        assertEquals(List.of(200L), snapshot.kanjiItemIdsByTopic().get(11L));
        assertEquals(List.of(300L), snapshot.grammarItemIdsByTopic().get(21L));

        ObjectMapper objectMapper = new ObjectMapper();
        String json = objectMapper.writeValueAsString(snapshot);
        JlptCatalogSnapshot restored = objectMapper.readValue(json, JlptCatalogSnapshot.class);

        assertEquals(snapshot, restored);
        assertEquals(JlptTopicSnapshot.from(vocabTopic), restored.topics().get(0));
        assertEquals(List.of(100L, 101L), restored.vocabItemIdsByTopic().get(1L));
        verify(vocabItemRepository).findAllPublishedTopicItemPairs();
        verify(kanjiItemRepository).findAllPublishedTopicItemPairs();
        verify(grammarPointRepository).findAllPublishedTopicItemPairs();
    }

    @Test
    void getRoadmapCatalogShouldReturnEmptySnapshotWhenNoPublishedTopics() {
        when(topicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc()).thenReturn(List.of());

        JlptCatalogSnapshot snapshot = catalogCacheService.getRoadmapCatalog();

        assertTrue(snapshot.topics().isEmpty());
        assertTrue(snapshot.vocabItemIdsByTopic().isEmpty());
        assertTrue(snapshot.kanjiItemIdsByTopic().isEmpty());
        assertTrue(snapshot.grammarItemIdsByTopic().isEmpty());
    }

    @Test
    void getVocabAndKanjiDistractorPoolsShouldTrimDeduplicateAndRoundTripJson() throws Exception {
        when(vocabItemRepository.findDistinctCoreMeaningsByLevel("N5"))
                .thenReturn(Arrays.asList("  ăn ", "uống", "ăn", "  ", null));
        when(kanjiItemRepository.findKanjiAnswerSourcesByLevel("N3"))
                .thenReturn(List.of(
                        kanjiRow("QUAN", "cửa ải; quan hệ"),
                        kanjiRow("QUAN", "cửa ải; quan hệ"),
                        kanjiRow("-", "ruộng cạn, nương rẫy (farm)")
                ));

        List<String> vocabPool = catalogCacheService.getVocabDistractorPool("N5");
        List<String> kanjiPool = catalogCacheService.getKanjiDistractorPool("N3");

        assertEquals(List.of("ăn", "uống"), vocabPool);
        assertEquals(List.of("QUAN (cửa ải, quan hệ)", "Quốc tự (ruộng cạn, nương rẫy)"), kanjiPool);

        ObjectMapper objectMapper = new ObjectMapper();
        JavaType stringListType = objectMapper.getTypeFactory().constructCollectionType(List.class, String.class);
        List<String> restoredVocab = objectMapper.readValue(objectMapper.writeValueAsString(vocabPool), stringListType);
        List<String> restoredKanji = objectMapper.readValue(objectMapper.writeValueAsString(kanjiPool), stringListType);
        assertEquals(vocabPool, restoredVocab);
        assertEquals(kanjiPool, restoredKanji);
    }

    private JlptTopicItemProjection pair(Long topicId, Long itemId) {
        return new JlptTopicItemProjection() {
            @Override
            public Long getTopicId() {
                return topicId;
            }

            @Override
            public Long getItemId() {
                return itemId;
            }
        };
    }

    private JlptKanjiAnswerProjection kanjiRow(String hanViet, String meaning) {
        return new JlptKanjiAnswerProjection() {
            @Override
            public String getHanViet() {
                return hanViet;
            }

            @Override
            public String getMeaning() {
                return meaning;
            }
        };
    }
}

