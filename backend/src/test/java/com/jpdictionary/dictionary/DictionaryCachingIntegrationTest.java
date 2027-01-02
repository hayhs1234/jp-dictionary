package com.jpdictionary.dictionary;

import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.dictionary.dto.KanjiBreakdownDto;
import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.dto.WordDetailDto;
import com.jpdictionary.dictionary.dto.WordPageDto;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.dictionary.enums.PosCategory;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionarySearchIndexService;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.dictionary.service.external.KanjiExternalApiService;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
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
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;

import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyBoolean;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.ArgumentMatchers.isNull;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@SpringBootTest(properties = {
                "spring.cache.type=caffeine",
                "app.search-index.sync-on-startup=false"
})
@ActiveProfiles("test")
class DictionaryCachingIntegrationTest {

        @Autowired
        private DictionaryService dictionaryService;

        @Autowired
        private DictionarySearchIndexService searchIndexService;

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
        @DisplayName("Should serve repeated search, suggest, detail, and kanji calls from Caffeine cache")
        void testCaffeineCachesRepeatedReadsAndEvictsOnReindex() {
                DictionaryEntry entry = createSampleEntry(1L, "食べる", "たべる", "taberu", "ăn", (byte) 5);
                when(entryRepository.findExactMatchIdsByTerms(
                                eq(List.of("食べる")), eq(false), isNull(), isNull(), anyInt()))
                                .thenReturn(List.of(1L));
                when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));
                when(entryRepository.findById(1L)).thenReturn(Optional.of(entry));

                KanjiEntry shoku = KanjiEntry.builder()
                                .characterText("食").strokeCount(9).jlptLevel("N5").hanViet("THỰC")
                                .onReadings("ショク").kunReadings("た-べる").meaning("Ăn").build();
                when(kanjiEntryRepository.findByCharacterText("食")).thenReturn(Optional.of(shoku));
                when(kanjiEntryRepository.findByCharacterTextIn(anyCollection())).thenReturn(List.of(shoku));

                Object[] row = new Object[] { 1L, "食べる", "たべる", "taberu", "ăn", (byte) 5 };
                when(searchIndexRepository.findSuggestionRowsPrefix("tabe%", true, 8))
                                .thenReturn(Collections.singletonList(row));

                // 1. Search cache hit + eviction on reindex (page-aware)
                WordPageDto s1 = dictionaryService.search("食べる", null, null, 0, 20);
                WordPageDto s2 = dictionaryService.search(" 食べる ", null, null, 0, 20);
                assertEquals(1, s1.getItems().size());
                assertEquals(s1, s2);
                verify(entryRepository, times(1))
                                .findExactMatchIdsByTerms(eq(List.of("食べる")), anyBoolean(), isNull(), isNull(),
                                                anyInt());

                // Different page should miss page-0 cache entry
                WordPageDto sPage1 = dictionaryService.search("食べる", null, null, 1, 20);
                assertEquals(0, sPage1.getItems().size());
                verify(entryRepository, times(2))
                                .findExactMatchIdsByTerms(eq(List.of("食べる")), anyBoolean(), isNull(), isNull(),
                                                anyInt());

                // Trigger reindexAll -> should evict wordSearch & wordSuggest caches
                when(entryRepository.findAll(any(Pageable.class)))
                                .thenReturn(new PageImpl<>(List.of(entry)));
                searchIndexService.reindexAll();

                dictionaryService.search("食べる", null, null, 0, 20);
                verify(entryRepository, times(3))
                                .findExactMatchIdsByTerms(eq(List.of("食べる")), anyBoolean(), isNull(), isNull(),
                                                anyInt());

                // 2. Suggest cache hit
                List<SuggestionDto> sug1 = dictionaryService.getSuggestions("tabe");
                List<SuggestionDto> sug2 = dictionaryService.getSuggestions("TABE");
                assertEquals(1, sug1.size());
                assertEquals(sug1, sug2);
                verify(searchIndexRepository, times(1)).findSuggestionRowsPrefix("tabe%", true, 8);

                // 3. Word detail cache hit
                WordDetailDto d1 = dictionaryService.getWordDetail(1L);
                WordDetailDto d2 = dictionaryService.getWordDetail(1L);
                assertEquals(d1, d2);
                verify(entryRepository, times(1)).findById(1L);

                // 4. Kanji detail cache hit
                KanjiBreakdownDto k1 = dictionaryService.getKanjiDetail("食");
                KanjiBreakdownDto k2 = dictionaryService.getKanjiDetail("食べる");
                assertEquals(k1, k2);
                verify(kanjiEntryRepository, times(1)).findByCharacterText("食");

                // Verify expected cache regions exist
                assertEquals(
                                true,
                                cacheManager.getCacheNames().containsAll(List.of(
                                                CacheConfig.WORD_SEARCH,
                                                CacheConfig.WORD_SUGGEST,
                                                CacheConfig.WORD_DETAIL,
                                                CacheConfig.KANJI_DETAIL,
                                                CacheConfig.TRENDING_KANJI)));
        }

        @Test
        @DisplayName("Should cache getWordDetail even when kanjiBreakdown contains uncached kanji")
        void testWordDetailCacheHitEvenWhenKanjiIsMissingInLocalDb() {
                DictionaryEntry entry = createSampleEntry(2L, "兎", "うさぎ", "usagi", "con thỏ", (byte) 1);
                when(entryRepository.findById(2L)).thenReturn(Optional.of(entry));
                when(kanjiEntryRepository.findByCharacterTextIn(anyCollection())).thenReturn(Collections.emptyList());

                WordDetailDto first = dictionaryService.getWordDetail(2L);
                WordDetailDto second = dictionaryService.getWordDetail(2L);

                assertEquals(first, second);
                assertEquals(1, first.getKanjiBreakdown().size());
                verify(entryRepository, times(1)).findById(2L);
        }

        @Test
        @DisplayName("Should preserve unrelated WORD_DETAIL cache and immediately rehydrate affected word after external kanji sync")
        void testExternalKanjiSyncPreservesUnrelatedWordDetailCacheAndRehydratesAffectedWord() {
                DictionaryEntry taberu = createSampleEntry(1L, "食べる", "たべる", "taberu", "ăn", (byte) 5);
                DictionaryEntry usagiEntry = createSampleEntry(2L, "兎", "うさぎ", "usagi", "con thỏ", (byte) 1);

                KanjiEntry shoku = KanjiEntry.builder()
                                .id(10L).characterText("食").strokeCount(9).jlptLevel("N5").hanViet("THỰC")
                                .onReadings("ショク").kunReadings("た-べる").meaning("Ăn").build();
                KanjiEntry externalUsagi = KanjiEntry.builder()
                                .id(99L).characterText("兎").strokeCount(8).jlptLevel("Ngoài JLPT").hanViet("")
                                .onReadings("ト").kunReadings("うさぎ").meaning("rabbit").build();

                when(entryRepository.findById(1L)).thenReturn(Optional.of(taberu));
                when(entryRepository.findById(2L)).thenReturn(Optional.of(usagiEntry));
                when(kanjiEntryRepository.findByCharacterTextIn(eq(java.util.Set.of("食"))))
                                .thenReturn(List.of(shoku));
                when(kanjiEntryRepository.findByCharacterTextIn(eq(java.util.Set.of("兎"))))
                                .thenReturn(Collections.emptyList());

                // Warm both entries into WORD_DETAIL cache
                WordDetailDto taberuBefore = dictionaryService.getWordDetail(1L);
                WordDetailDto usagiBefore = dictionaryService.getWordDetail(2L);
                assertFalse(taberuBefore.getKanjiBreakdown().get(0).isPendingEnrichment());
                assertTrue(usagiBefore.getKanjiBreakdown().get(0).isPendingEnrichment());
                assertNull(usagiBefore.getKanjiBreakdown().get(0).getStrokeCount());

                // Trigger external kanji fetch via getKanjiDetail (populates KANJI_DETAIL
                // cache)
                when(kanjiEntryRepository.findByCharacterText("兎")).thenReturn(Optional.empty());
                when(kanjiExternalApiService.fetchAndCacheKanji("兎")).thenReturn(Optional.of(externalUsagi));

                KanjiBreakdownDto syncedKanji = dictionaryService.getKanjiDetail("兎");
                assertEquals(8, syncedKanji.getStrokeCount());
                assertFalse(syncedKanji.isPendingEnrichment());
                assertTrue(syncedKanji.isExternalSynced());

                // Unrelated word must stay cached (no global clear)
                WordDetailDto taberuAfter = dictionaryService.getWordDetail(1L);
                assertEquals(taberuBefore, taberuAfter);
                verify(entryRepository, times(1)).findById(1L);

                // Affected word must rehydrate immediately without hitting DB again
                WordDetailDto usagiAfter = dictionaryService.getWordDetail(2L);
                assertEquals(8, usagiAfter.getKanjiBreakdown().get(0).getStrokeCount());
                assertFalse(usagiAfter.getKanjiBreakdown().get(0).isPendingEnrichment());
                assertTrue(usagiAfter.getKanjiBreakdown().get(0).isExternalSynced());
                assertEquals("ト", usagiAfter.getKanjiBreakdown().get(0).getOnReadings());
                assertEquals("うさぎ", usagiAfter.getKanjiBreakdown().get(0).getKunReadings());
                verify(entryRepository, times(1)).findById(2L);
                verify(kanjiEntryRepository, times(1)).findByCharacterTextIn(eq(java.util.Set.of("兎")));

                // Clearing KANJI_DETAIL proves the upgraded DTO was written back to WORD_DETAIL
                // cache
                Cache kanjiCache = cacheManager.getCache(CacheConfig.KANJI_DETAIL);
                assertNotNull(kanjiCache);
                kanjiCache.clear();

                WordDetailDto usagiPersisted = dictionaryService.getWordDetail(2L);
                assertEquals(8, usagiPersisted.getKanjiBreakdown().get(0).getStrokeCount());
                assertFalse(usagiPersisted.getKanjiBreakdown().get(0).isPendingEnrichment());
                assertTrue(usagiPersisted.getKanjiBreakdown().get(0).isExternalSynced());
                verify(entryRepository, times(1)).findById(2L);
        }

        private DictionaryEntry createSampleEntry(
                        Long id, String kanji, String hiragana, String romaji, String meaning, Byte jlpt) {
                DictionaryEntry entry = DictionaryEntry.builder().id(id).jlptLevel(jlpt).build();
                entry.getForms().add(DictionaryForm.builder()
                                .id(id).entry(entry).writtenForm(kanji).formType("KANJI").isPrimary(true).build());
                entry.getReadings().add(DictionaryReading.builder()
                                .id(id).entry(entry).reading(hiragana).romaji(romaji).isPrimary(true).build());
                DictionarySense sense = DictionarySense.builder()
                                .id(id).entry(entry).partOfSpeech("v1")
                                .posCategories(new LinkedHashSet<>(PosCategory.inferCategorySet("v1"))).build();
                sense.getGlosses().add(SenseGloss.builder()
                                .id(id).sense(sense).languageCode("vi").meaning(meaning).build());
                entry.getSenses().add(sense);
                return entry;
        }
}
