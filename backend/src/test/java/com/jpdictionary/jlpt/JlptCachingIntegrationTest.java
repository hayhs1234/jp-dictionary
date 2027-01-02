package com.jpdictionary.jlpt;

import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.external.KanjiExternalApiService;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import com.jpdictionary.jlpt.enums.JlptSkillType;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptKanjiAnswerProjection;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicItemProjection;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import com.jpdictionary.jlpt.service.JlptRoadmapService;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.cache.Cache;
import org.springframework.cache.CacheManager;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@SpringBootTest(properties = {
        "spring.cache.type=caffeine",
        "app.search-index.sync-on-startup=false"
})
@ActiveProfiles("test")
class JlptCachingIntegrationTest {

    @Autowired
    private JlptRoadmapService jlptRoadmapService;

    @Autowired
    private CacheManager cacheManager;

    @MockitoBean
    private UserRepository userRepository;

    @MockitoBean
    private PendingRegistrationRepository pendingRegistrationRepository;

    @MockitoBean
    private PasswordResetRepository passwordResetRepository;

    @MockitoBean
    private DictionaryEntryRepository entryRepository;

    @MockitoBean
    private DictionaryFormRepository dictionaryFormRepository;

    @MockitoBean
    private DictionarySearchIndexRepository searchIndexRepository;

    @MockitoBean
    private KanjiEntryRepository kanjiEntryRepository;

    @MockitoBean
    private KanjiExternalApiService kanjiExternalApiService;

    @MockitoBean
    private DeckRepository deckRepository;

    @MockitoBean
    private FlashcardRepository flashcardRepository;

    @MockitoBean
    private ReviewLogRepository reviewLogRepository;

    @MockitoBean
    private JlptTopicRepository jlptTopicRepository;

    @MockitoBean
    private JlptTopicVocabItemRepository jlptTopicVocabItemRepository;

    @MockitoBean
    private JlptTopicKanjiItemRepository jlptTopicKanjiItemRepository;

    @MockitoBean
    private JlptGrammarPointRepository jlptGrammarPointRepository;

    @MockitoBean
    private JlptQuizQuestionRepository jlptQuizQuestionRepository;

    @MockitoBean
    private UserJlptItemProgressRepository userJlptItemProgressRepository;

    @MockitoBean
    private UserJlptTopicQuizResultRepository userJlptTopicQuizResultRepository;

    @MockitoBean
    private ShadowingVideoRepository shadowingVideoRepository;

    @MockitoBean
    private ShadowingSegmentRepository shadowingSegmentRepository;

    @MockitoBean
    private UserShadowingHistoryRepository userShadowingHistoryRepository;

    @MockitoBean
    private FeedbackRepository feedbackRepository;

    @MockitoBean
    private NotificationRepository notificationRepository;

    @BeforeEach
    void clearAllCaches() {
        for (String name : cacheManager.getCacheNames()) {
            Cache cache = cacheManager.getCache(name);
            if (cache != null) {
                cache.clear();
            }
        }
    }

    @Test
    @DisplayName("Should cache JLPT roadmap catalog across overview and level detail and cache quiz distractors")
    void shouldCacheRoadmapCatalogAndQuizDistractorPools() {
        JlptTopic vocabTopic = JlptTopic.builder()
                .id(1L).code("N5_VOCAB_01").jlptLevel("N5").skillType(JlptSkillType.VOCAB)
                .title("Chào hỏi").description("Cơ bản").displayOrder(1).estimatedMinutes(15).published(true)
                .build();
        JlptTopic kanjiTopic = JlptTopic.builder()
                .id(11L).code("N5_KANJI_01").jlptLevel("N5").skillType(JlptSkillType.KANJI)
                .title("Thời gian").description("Kanji").displayOrder(1).estimatedMinutes(15).published(true)
                .build();

        when(jlptTopicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc())
                .thenReturn(List.of(vocabTopic, kanjiTopic));
        when(jlptTopicVocabItemRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of(pair(1L, 10L)));
        when(jlptTopicKanjiItemRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of(pair(11L, 20L)));
        when(jlptGrammarPointRepository.findAllPublishedTopicItemPairs())
                .thenReturn(List.of());

        jlptRoadmapService.getRoadmapOverview(null);
        jlptRoadmapService.getRoadmapOverview(null);
        jlptRoadmapService.getLevelDetail("N5", null);
        jlptRoadmapService.getLevelDetail("n5", null);

        verify(jlptTopicRepository, times(1)).findAllByPublishedTrueOrderByDisplayOrderAscIdAsc();
        verify(jlptTopicVocabItemRepository, times(1)).findAllPublishedTopicItemPairs();
        verify(jlptTopicKanjiItemRepository, times(1)).findAllPublishedTopicItemPairs();
        verify(jlptGrammarPointRepository, times(1)).findAllPublishedTopicItemPairs();

        DictionaryEntry entry = DictionaryEntry.builder().id(10L).build();
        entry.setForms(List.of(DictionaryForm.builder()
                .entry(entry).writtenForm("食べる").isPrimary(true).displayOrder(1).build()));
        entry.setReadings(List.of(DictionaryReading.builder()
                .entry(entry).reading("たべる").isPrimary(true).displayOrder(1).build()));
        when(jlptTopicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(jlptTopicVocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder().id(1L).topic(vocabTopic).dictionaryEntry(entry)
                        .coreMeaningVi("ăn").displayOrder(1).build()
        ));
        when(jlptTopicVocabItemRepository.findDistinctCoreMeaningsByLevel("N5"))
                .thenReturn(List.of("ăn", "uống", "đi", "đến"));

        assertEquals(1, jlptRoadmapService.getTopicQuiz(1L).getQuestions().size());
        assertEquals(1, jlptRoadmapService.getTopicQuiz(1L).getQuestions().size());
        verify(jlptTopicVocabItemRepository, times(1)).findDistinctCoreMeaningsByLevel("N5");

        KanjiEntry kanji = KanjiEntry.builder()
                .id(20L).characterText("日").hanViet("NHẬT").meaning("Mặt trời").build();
        when(jlptTopicRepository.findByIdAndPublishedTrue(11L)).thenReturn(Optional.of(kanjiTopic));
        when(jlptTopicKanjiItemRepository.findAllWithKanjiByTopicId(11L)).thenReturn(List.of(
                JlptTopicKanjiItem.builder().id(2L).topic(kanjiTopic).kanjiEntry(kanji).displayOrder(1).build()
        ));
        when(jlptTopicKanjiItemRepository.findKanjiAnswerSourcesByLevel("N5")).thenReturn(List.of(
                kanjiRow("NHẬT", "Mặt trời"),
                kanjiRow("NGUYỆT", "Mặt trăng"),
                kanjiRow("HỎA", "Lửa"),
                kanjiRow("THỦY", "Nước")
        ));

        assertEquals(1, jlptRoadmapService.getTopicQuiz(11L).getQuestions().size());
        assertEquals(1, jlptRoadmapService.getTopicQuiz(11L).getQuestions().size());
        verify(jlptTopicKanjiItemRepository, times(1)).findKanjiAnswerSourcesByLevel("N5");

        assertTrue(cacheManager.getCacheNames().containsAll(List.of(
                CacheConfig.JLPT_ROADMAP_CATALOG,
                CacheConfig.JLPT_QUIZ_DISTRACTORS
        )));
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

