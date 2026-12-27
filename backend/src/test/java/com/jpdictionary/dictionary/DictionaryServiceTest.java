package com.jpdictionary.dictionary;

import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.dictionary.dto.ExampleSentenceDto;
import com.jpdictionary.dictionary.dto.FuriganaSegmentDto;
import com.jpdictionary.dictionary.dto.KanjiBreakdownDto;
import com.jpdictionary.dictionary.dto.KanjiPageDto;
import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.dto.SynonymDto;
import com.jpdictionary.dictionary.dto.WordDetailDto;
import com.jpdictionary.dictionary.dto.WordFormDto;
import com.jpdictionary.dictionary.dto.WordPageDto;
import com.jpdictionary.dictionary.dto.WordReadingDto;
import com.jpdictionary.dictionary.dto.WordSummaryDto;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.DictionarySynonym;
import com.jpdictionary.dictionary.entity.ExampleSentence;
import com.jpdictionary.dictionary.entity.ExampleTranslation;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.dictionary.enums.PosCategory;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.dictionary.service.deinflect.JapaneseDeinflector;
import com.jpdictionary.dictionary.service.external.KanjiExternalApiService;
import com.jpdictionary.dictionary.service.impl.DictionaryServiceImpl;
import com.jpdictionary.dictionary.service.search.MySqlDictionarySearchBackend;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.cache.Cache;
import org.springframework.cache.CacheManager;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;

import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNotSame;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyBoolean;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.ArgumentMatchers.isNull;
import static org.mockito.Mockito.clearInvocations;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.spy;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class DictionaryServiceTest {

    @Mock
    private DictionaryEntryRepository entryRepository;

    @Mock
    private DictionarySearchIndexRepository searchIndexRepository;

    @Mock
    private KanjiEntryRepository kanjiEntryRepository;

    @Mock
    private KanjiExternalApiService kanjiExternalApiService;

    private DictionaryService dictionaryService;

    @BeforeEach
    void setUp() {
        MySqlDictionarySearchBackend mySqlBackend = new MySqlDictionarySearchBackend(
                entryRepository,
                searchIndexRepository,
                new JapaneseDeinflector()
        );
        dictionaryService = new DictionaryServiceImpl(
                entryRepository,
                mySqlBackend,
                kanjiEntryRepository,
                kanjiExternalApiService
        );
    }

    private List<WordSummaryDto> searchItems(String query, String jlpt, String type) {
        return dictionaryService.search(query, jlpt, type, 0, 20).getItems();
    }

    @Test
    @DisplayName("Should return empty list when search term and filters are empty")
    void testSearchEmptyReturnsEmptyList() {
        List<WordSummaryDto> results = searchItems("", null, null);
        assertNotNull(results);
        assertTrue(results.isEmpty());
    }

    @Test
    @DisplayName("Should return mapped WordSummaryDto on exact match")
    void testSearchExactMatch() {
        DictionaryEntry entry = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn, dùng bữa", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べる")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("食べる", null, null);
        assertNotNull(results);
        assertEquals(1, results.size());
        WordSummaryDto word = results.get(0);
        assertEquals(1L, word.getId());
        assertEquals("食べる", word.getKanji());
        assertEquals("たべる", word.getHiragana());
        assertEquals("taberu", word.getRomaji());
        assertEquals("ăn, dùng bữa", word.getPrimaryMeaning());
        assertEquals("N5", word.getJlptLevel());
        assertEquals(1, word.getSenseCount());
    }

    @Test
    @DisplayName("Should return senseCount in search summary and all senses in getWordDetail (Polysemy)")
    void testPolysemySummaryAndDetail() {
        DictionaryEntry entry = createMockWord(
                18L, "直す", "なおす", "naosu", "v5s (Động từ nhóm 1)", "sửa chữa", (byte) 4);

        DictionarySense sense2 = DictionarySense.builder()
                .id(100L)
                .entry(entry)
                .senseOrder(2)
                .partOfSpeech("v5s (Động từ nhóm 1)")
                .notes("Đính chính, sửa lỗi sai")
                .build();
        sense2.getGlosses().add(
                SenseGloss.builder().id(100L).sense(sense2).languageCode("vi").meaning("đính chính, sửa sai").build());
        sense2.getGlosses().add(
                SenseGloss.builder().id(101L).sense(sense2).languageCode("en").meaning("to correct").build());
        entry.getSenses().add(sense2);

        DictionarySense sense3 = DictionarySense.builder()
                .id(102L)
                .entry(entry)
                .senseOrder(3)
                .partOfSpeech("v5s (Động từ nhóm 1)")
                .notes("Dịch thuật sang ngôn ngữ khác")
                .build();
        sense3.getGlosses().add(
                SenseGloss.builder().id(103L).sense(sense3).languageCode("vi")
                        .meaning("dịch sang ngôn ngữ khác").build());
        entry.getSenses().add(sense3);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("直す")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(18L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> summaryResults = searchItems("直す", null, null);
        assertEquals(1, summaryResults.size());
        assertEquals(3, summaryResults.get(0).getSenseCount());
        assertEquals("sửa chữa", summaryResults.get(0).getPrimaryMeaning());

        when(entryRepository.findById(18L)).thenReturn(Optional.of(entry));
        WordDetailDto word = dictionaryService.getWordDetail(18L);
        assertEquals("直す", word.getKanji());
        assertEquals("sửa chữa", word.getPrimaryMeaning());
        assertNotNull(word.getSenses());
        assertEquals(3, word.getSenses().size());
        assertEquals("sửa chữa", word.getSenses().get(0).getMeaning());
        assertEquals("đính chính, sửa sai", word.getSenses().get(1).getMeaning());
        assertEquals("Đính chính, sửa lỗi sai", word.getSenses().get(1).getDetailedMeaning());
        assertTrue(word.getSenses().get(1).getEnglishGlosses().contains("to correct"));
        assertEquals("dịch sang ngôn ngữ khác", word.getSenses().get(2).getMeaning());
    }

    @Test
    @DisplayName("Should batch de-inflected root lookup into a single IN query")
    void testSearchConjugatedFormDeinflectionBatched() {
        DictionaryEntry entry = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn, dùng bữa", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べた")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findExactMatchIdsByTerms(
                org.mockito.ArgumentMatchers.<Collection<String>>argThat(
                        terms -> terms != null && terms.contains("食べる")),
                eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("食べた", null, null);
        assertNotNull(results);
        assertFalse(results.isEmpty());
        assertEquals("食べる", results.get(0).getKanji());
        assertEquals("たべる", results.get(0).getHiragana());

        verify(entryRepository, times(2))
                .findExactMatchIdsByTerms(anyCollection(), eq(false), isNull(), isNull(), anyInt());
    }

    @Test
    @DisplayName("Should preserve ranking across Exact, Prefix, and FULLTEXT ngram tiers")
    void testSearchPreservesRankingOrderAcrossSearchIndexTiers() {
        DictionaryEntry exactEntry = createMockWord(
                30L, "行く", "いく", "iku", "v5k", "đi", (byte) 5);
        DictionaryEntry prefixEntry = createMockWord(
                10L, "行き先", "いきさき", "ikisaki", "n", "điểm đến", (byte) 3);
        DictionaryEntry fulltextEntry = createMockWord(
                20L, "旅行", "りょこう", "ryokou", "n, vs", "du lịch", (byte) 4);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("行き")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(30L));
        when(searchIndexRepository.findPrefixMatchIds(eq("行き%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(10L));
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+行き"), eq("+行き"), eq("+行き"), isNull(), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(20L));
        when(entryRepository.findAllByIdIn(anyCollection()))
                .thenReturn(List.of(prefixEntry, fulltextEntry, exactEntry));

        List<WordSummaryDto> results = searchItems("行き", null, null);
        assertEquals(List.of(30L, 10L, 20L), results.stream().map(WordSummaryDto::getId).toList());
    }

    @Test
    @DisplayName("Should use single-character JP lookup before meaning fallback when query length is 1")
    void testSearchSingleCharacterUsesLikeFallbackInsteadOfNgramFulltext() {
        DictionaryEntry entry = createMockWord(
                50L, "日本", "にほん", "nihon", "n", "Nhật Bản", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("本")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("本%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findSingleCharJpIds(eq("%本%"), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(50L));
        when(searchIndexRepository.findSingleCharMeaningIds(
                eq("%本%"), eq("%本%"), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("本", null, null);
        assertEquals(1, results.size());
        assertEquals(50L, results.get(0).getId());
        verify(searchIndexRepository, never())
                .findFulltextMatchIds(
                        anyString(), anyString(), anyString(), any(), anyBoolean(), isNull(), isNull(), anyInt());
    }

    @Test
    @DisplayName("Should restrict 1-char ASCII queries to Romaji without scanning meanings")
    void testSearchSingleCharAsciiOnlyQueriesRomaji() {
        DictionaryEntry entry = createMockWord(
                60L, "会う", "あう", "au", "v5u", "gặp gỡ", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("a")), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("a%"), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findSingleCharRomajiIds(eq("a%"), eq("%a%"), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(60L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("a", null, null);
        assertEquals(1, results.size());
        assertEquals(60L, results.get(0).getId());
        verify(searchIndexRepository, never())
                .findSingleCharMeaningIds(anyString(), anyString(), any(), any(), anyInt());
        verify(searchIndexRepository, never())
                .findSingleCharJpIds(anyString(), any(), any(), anyInt());
    }

    @Test
    @DisplayName("Should disable Romaji and prioritize exact Vietnamese gloss tier for 'ăn' and 'ăn uống'")
    void testSearchVietnameseWithDiacriticsDisablesRomajiAndUsesGlossTier() {
        DictionaryEntry taberu = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1", "ăn, dùng bữa", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("ăn")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("ăn%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findVietnameseMeaningMatchIds(
                eq("% ăn %"), eq("% an %"), eq("ăn%"), isNull(), isNull(), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(taberu));

        List<WordSummaryDto> results = searchItems("ăn", null, null);
        assertEquals(1, results.size());
        assertEquals("食べる", results.get(0).getKanji());
        verify(entryRepository).findExactMatchIdsByTerms(eq(List.of("ăn")), eq(false), isNull(), isNull(), anyInt());
        verify(searchIndexRepository).findPrefixMatchIds(eq("ăn%"), eq(false), isNull(), isNull(), anyInt());
    }

    @Test
    @DisplayName("Should pass accented Vietnamese query and ASCII query separately for FULLTEXT ngram")
    void testSearchVietnameseAsciiFallbackUsesFulltext() {
        DictionaryEntry entry = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1", "ăn uống", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("ăn uống")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("ăn uống%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findVietnameseMeaningMatchIds(
                eq("% ăn uống %"), eq("% an uong %"), eq("ăn uống%"),
                eq("% ăn %"), eq("% uống %"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+ăn +uống"), eq("+ăn +uống"), eq("+an +uong"),
                isNull(), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("ăn uống", null, null);
        assertEquals(1, results.size());
        verify(searchIndexRepository).findFulltextMatchIds(
                "+ăn +uống", "+ăn +uống", "+an +uong", null, false, null, null, 200);
    }

    @Test
    @DisplayName("Should preserve single-char token filter for multi-word queries like 'ô tô'")
    void testSearchPreservesShortTokenFilterInFulltext() {
        DictionaryEntry car = createMockWord(
                70L, "車", "くるま", "kuruma", "n", "xe ô tô", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("ô tô")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("ô tô%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+tô"), eq("+tô"), eq("+to"), eq("%ô%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(70L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(car));

        List<WordSummaryDto> results = searchItems("ô tô", null, null);
        assertEquals(1, results.size());
        verify(searchIndexRepository).findFulltextMatchIds(
                "+tô", "+tô", "+to", "%ô%", false, null, null, 200);
    }

    @Test
    @DisplayName("Should pass Hiragana-normalized JP boolean query for mixed Kanji+Katakana searches")
    void testSearchMixedKanjiKatakanaUsesKanaNormFulltext() {
        DictionaryEntry eraser = createMockWord(
                80L, "消しゴム", "けしごむ", "keshigomu", "n", "cục tẩy", (byte) 4);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("消しごむ")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("消しごむ%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+消しごむ"), eq("+消しごむ"), eq("+消しごむ"), isNull(), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(80L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(eraser));

        List<WordSummaryDto> results = searchItems("消しごむ", null, null);
        assertEquals(1, results.size());
        assertEquals(80L, results.get(0).getId());
    }

    @Test
    @DisplayName("Should query dictionary_search_index with bitmask for filter-only searches")
    void testSearchFilterOnlyUsesSearchIndexWithBitmask() {
        DictionaryEntry e1 = createMockWord(1L, "食べる", "たべる", "taberu", "v1", "ăn", (byte) 5);
        DictionaryEntry e2 = createMockWord(2L, "先生", "せんせい", "sensei", "n", "giáo viên", (byte) 5);

        when(searchIndexRepository.countIdsByFilters((byte) 5, null)).thenReturn(2L);
        when(searchIndexRepository.findIdsByFilters(eq((byte) 5), isNull(), eq(20), eq(0)))
                .thenReturn(List.of(1L, 2L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(e1, e2));

        KanjiEntry shoku = KanjiEntry.builder().characterText("食").hanViet("THỰC (Ăn)").build();
        KanjiEntry sen = KanjiEntry.builder().characterText("先").hanViet("TIÊN (Trước)").build();
        KanjiEntry sei = KanjiEntry.builder().characterText("生").hanViet("SINH (Sống)").build();
        when(kanjiEntryRepository.findByCharacterTextIn(anyCollection()))
                .thenReturn(List.of(shoku, sen, sei));

        List<WordSummaryDto> results = searchItems("", "N5", null);
        assertEquals(2, results.size());
        assertEquals("THỰC", results.get(0).getHanViet());
        assertEquals("TIÊN SINH", results.get(1).getHanViet());

        verify(kanjiEntryRepository, times(1)).findByCharacterTextIn(Set.of("食", "先", "生"));
    }

    @Test
    @DisplayName("Should paginate filter-only searches using COUNT and OFFSET across pages")
    void testSearchFilterOnlyPagination() {
        DictionaryEntry e2 = createMockWord(22L, "先生", "せんせい", "sensei", "n", "giáo viên", (byte) 5);

        when(searchIndexRepository.countIdsByFilters((byte) 5, null)).thenReturn(45L);
        when(searchIndexRepository.findIdsByFilters((byte) 5, null, 20, 20))
                .thenReturn(List.of(22L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(e2));

        WordPageDto page1 = dictionaryService.search("", "N5", null, 1, 20);
        assertEquals(1, page1.getPage());
        assertEquals(20, page1.getSize());
        assertEquals(45L, page1.getTotalItems());
        assertEquals(3, page1.getTotalPages());
        assertEquals(1, page1.getItems().size());
        assertEquals(22L, page1.getItems().get(0).getId());

        WordPageDto page5 = dictionaryService.search("", "N5", null, 5, 20);
        assertTrue(page5.getItems().isEmpty());
        assertEquals(45L, page5.getTotalItems());
        assertEquals(3, page5.getTotalPages());
        verify(searchIndexRepository, times(1)).findIdsByFilters(any(), any(), anyInt(), anyInt());
    }

    @Test
    @DisplayName("Should slice keyword results across pages and clamp size")
    void testSearchKeywordWindowPagination() {
        DictionaryEntry e3 = createMockWord(3L, "食べ物", "たべもの", "tabemono", "n", "đồ ăn", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べ")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L, 2L, 3L));
        when(searchIndexRepository.findPrefixMatchIds(eq("食べ%"), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+食べ"), eq("+食べ"), eq("+食べ"), isNull(), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findAllByIdIn(List.of(3L))).thenReturn(List.of(e3));

        WordPageDto page1 = dictionaryService.search("食べ", null, null, 1, 2);
        assertEquals(1, page1.getPage());
        assertEquals(2, page1.getSize());
        assertEquals(3L, page1.getTotalItems());
        assertEquals(2, page1.getTotalPages());
        assertEquals(1, page1.getItems().size());
        assertEquals(3L, page1.getItems().get(0).getId());
    }

    @Test
    @DisplayName("Should not load examples or synonyms during search summary mapping")
    void testSearchDoesNotTouchHeavyLazyCollections() {
        DictionaryEntry entry = spy(createMockWord(
                1L, "食べる", "たべる", "taberu", "v1", "ăn", (byte) 5));

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べる")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("食べる", null, null);
        assertEquals(1, results.size());
        verify(entry, never()).getExamples();
        verify(entry, never()).getSynonyms();
    }

    @Test
    @DisplayName("Should return empty list when word does not exist in DB")
    void testSearchNotFoundReturnsEmptyList() {
        when(entryRepository.findExactMatchIdsByTerms(anyCollection(), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("nonexistentword%"), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+nonexistentword"), eq("+nonexistentword"), eq("+nonexistentword"),
                isNull(), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());

        List<WordSummaryDto> results = searchItems("nonexistentword", null, null);
        assertNotNull(results);
        assertTrue(results.isEmpty());
    }

    @Test
    @DisplayName("Should escape LIKE wildcards in prefix patterns")
    void testSearchEscapesLikeWildcards() {
        when(entryRepository.findExactMatchIdsByTerms(anyCollection(), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findPrefixMatchIds(eq("100!%!_test%"), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(searchIndexRepository.findFulltextMatchIds(
                eq("+100%_test"), eq("+100%_test"), eq("+100%_test"),
                isNull(), eq(true), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());

        List<WordSummaryDto> results = searchItems("100%_test", null, null);
        assertTrue(results.isEmpty());
        verify(searchIndexRepository).findPrefixMatchIds("100!%!_test%", true, null, null, 200);
    }

    @Test
    @DisplayName("Should match Hiragana entries when searching in Katakana (exact and deinflected)")
    void testSearchKatakanaMatchesHiraganaAndDeinflectedEntries() {
        DictionaryEntry taberu = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("タベマシタ")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("たべました")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findExactMatchIdsByTerms(
                org.mockito.ArgumentMatchers.<Collection<String>>argThat(
                        terms -> terms != null && terms.contains("たべる")),
                eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(taberu));

        List<WordSummaryDto> results = searchItems("タベマシタ", null, null);
        assertEquals(1, results.size());
        assertEquals("食べる", results.get(0).getKanji());
    }

    @Test
    @DisplayName("Should match Katakana entries when searching in Hiragana across search and suggestions")
    void testSearchHiraganaMatchesKatakanaEntries() {
        DictionaryEntry sumaho = createMockWord(
                200L, "スマホ", "スマホ", "sumaho", "n (Danh từ)", "điện thoại thông minh", null);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("すまほ")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(Collections.emptyList());
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("スマホ")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(200L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(sumaho));

        List<WordSummaryDto> results = searchItems("すまほ", null, null);
        assertEquals(1, results.size());
        assertEquals("スマホ", results.get(0).getKanji());

        Object[] row = new Object[]{200L, "スマホ", "スマホ", "sumaho", "điện thoại thông minh", null};
        List<Object[]> variantRows = new java.util.ArrayList<>();
        variantRows.add(row);
        when(searchIndexRepository.findSuggestionRowsPrefix("すま%", false, 8)).thenReturn(Collections.emptyList());
        when(searchIndexRepository.findSuggestionRowsPrefix("スマ%", false, 8)).thenReturn(variantRows);
        when(searchIndexRepository.findSuggestionRowsFulltext(
                anyString(), anyString(), anyString(), any(), anyBoolean(), eq(8)))
                .thenReturn(Collections.emptyList());

        List<SuggestionDto> suggestions = dictionaryService.getSuggestions("すま");
        assertEquals(1, suggestions.size());
        assertEquals("スマホ", suggestions.get(0).getTerm());
    }

    @Test
    @DisplayName("Should batch Kanji lookup once for both hanViet and kanjiBreakdown in getWordDetail")
    void testGetWordDetailBatchesKanjiLookup() {
        DictionaryEntry entry = createMockWord(13L, "先生", "せんせい", "sensei", "n", "giáo viên", (byte) 5);
        KanjiEntry sen = KanjiEntry.builder()
                .id(20L).characterText("先").strokeCount(6).jlptLevel("N5").hanViet("TIÊN (Trước)")
                .onReadings("セン").kunReadings("さき").meaning("Trước").build();
        KanjiEntry sei = KanjiEntry.builder()
                .id(21L).characterText("生").strokeCount(5).jlptLevel("N5").hanViet("SINH (Sống)")
                .onReadings("セイ").kunReadings("い-きる").meaning("Sống").build();

        when(entryRepository.findById(13L)).thenReturn(Optional.of(entry));
        when(kanjiEntryRepository.findByCharacterTextIn(Set.of("先", "生"))).thenReturn(List.of(sen, sei));

        WordDetailDto detail = dictionaryService.getWordDetail(13L);
        assertEquals("TIÊN SINH", detail.getHanViet());
        assertEquals(2, detail.getKanjiBreakdown().size());
        assertEquals(20L, detail.getKanjiBreakdown().get(0).getId());
        assertEquals(21L, detail.getKanjiBreakdown().get(1).getId());
        verify(kanjiEntryRepository, times(1)).findByCharacterTextIn(Set.of("先", "生"));
    }

    @Test
    @DisplayName("Should return kanji breakdown from KanjiEntryRepository")
    void testGetKanjiDetail() {
        KanjiEntry kanji = KanjiEntry.builder()
                .id(1L)
                .characterText("食")
                .strokeCount(9)
                .jlptLevel("N5")
                .hanViet("THỰC (Ăn)")
                .onReadings("ショク")
                .kunReadings("た-べる, く-う")
                .meaning("Ăn uống, thực phẩm")
                .radicals("食")
                .build();

        when(kanjiEntryRepository.findByCharacterText("食")).thenReturn(Optional.of(kanji));

        KanjiBreakdownDto dto = dictionaryService.getKanjiDetail("食");
        assertNotNull(dto);
        assertEquals(1L, dto.getId());
        assertEquals("食", dto.getCharacter());
        assertEquals(9, dto.getStrokeCount());
        assertEquals("THỰC (Ăn)", dto.getHanViet());
        assertEquals("Cấp độ N5", dto.getJlptLevel());
        assertEquals("食", dto.getRadicals());
    }

    @Test
    @DisplayName("Should reject non-kanji input before calling external API")
    void testGetKanjiDetailRejectsNonKanji() {
        assertThrows(BadRequestException.class, () -> dictionaryService.getKanjiDetail("a"));
        assertThrows(BadRequestException.class, () -> dictionaryService.getKanjiDetail("あ"));
        assertThrows(BadRequestException.class, () -> dictionaryService.getKanjiDetail("   "));
        verify(kanjiEntryRepository, never()).findByCharacterText(anyString());
        verify(kanjiExternalApiService, never()).fetchAndCacheKanji(anyString());
    }

    @Test
    @DisplayName("Should search and paginate kanji entries with normalized JLPT filter")
    void testSearchKanjiPaginationAndFilters() {
        KanjiEntry kanji = KanjiEntry.builder()
                .id(10L)
                .characterText("苺")
                .strokeCount(8)
                .jlptLevel("Ngoài JLPT")
                .hanViet("HÁN TỰ (苺)")
                .onReadings("バイ, マイ")
                .kunReadings("いちご")
                .meaning("strawberry")
                .radicals("艹")
                .build();

        when(kanjiEntryRepository.searchKanjiEntries(
                eq("苺"),
                eq("Ngoài JLPT"),
                eq(PageRequest.of(0, 24))))
                .thenReturn(new PageImpl<>(List.of(kanji), PageRequest.of(0, 24), 1));

        KanjiPageDto page = dictionaryService.searchKanji(" 苺 ", "other", -1, 0);
        assertNotNull(page);
        assertEquals(1, page.getItems().size());
        assertEquals(10L, page.getItems().get(0).getId());
        assertEquals("苺", page.getItems().get(0).getCharacter());
        assertEquals("艹", page.getItems().get(0).getRadicals());
        assertEquals(0, page.getPage());
        assertEquals(24, page.getSize());
        assertEquals(1L, page.getTotalItems());
        assertEquals(1, page.getTotalPages());
    }

    @Test
    @DisplayName("Should fetch and cache kanji from external API when not in local DB (Hybrid Model)")
    void testHybridKanjiFallback() {
        when(kanjiEntryRepository.findByCharacterText("蛍")).thenReturn(Optional.empty());

        KanjiEntry externalKanji = KanjiEntry.builder()
                .id(999L)
                .characterText("蛍")
                .strokeCount(11)
                .jlptLevel("N2")
                .hanViet("HÁN TỰ (蛍)")
                .onReadings("ケイ")
                .kunReadings("ほたる")
                .meaning("lightning-bug, firefly")
                .build();

        when(kanjiExternalApiService.fetchAndCacheKanji("蛍")).thenReturn(Optional.of(externalKanji));

        KanjiBreakdownDto dto = dictionaryService.getKanjiDetail("蛍");
        assertNotNull(dto);
        assertEquals(999L, dto.getId());
        assertEquals("蛍", dto.getCharacter());
        assertEquals(11, dto.getStrokeCount());
        assertEquals("ほたる", dto.getKunReadings());
        assertEquals("Cấp độ N2", dto.getJlptLevel());
        assertEquals("", dto.getHanViet());
        assertTrue(dto.isExternalSynced());
        assertFalse(dto.isPendingEnrichment());
    }

    @Test
    @DisplayName("Should not call external Kanji API synchronously during getWordDetail")
    void testGetWordDetailDoesNotCallExternalApiForUncachedKanji() {
        DictionaryEntry entry = createMockWord(50L, "兎", "うさぎ", "usagi", "n (Danh từ)", "con thỏ", (byte) 1);
        when(entryRepository.findById(50L)).thenReturn(Optional.of(entry));
        when(kanjiEntryRepository.findByCharacterTextIn(Set.of("兎"))).thenReturn(Collections.emptyList());

        WordDetailDto detail = dictionaryService.getWordDetail(50L);

        verify(kanjiExternalApiService, never()).fetchAndCacheKanji(anyString());
        assertEquals("", detail.getHanViet());
        assertEquals(1, detail.getKanjiBreakdown().size());
        KanjiBreakdownDto placeholder = detail.getKanjiBreakdown().get(0);
        assertEquals("兎", placeholder.getCharacter());
        assertNull(placeholder.getStrokeCount());
        assertEquals("", placeholder.getHanViet());
        assertTrue(placeholder.isPendingEnrichment());
        assertFalse(placeholder.isExternalSynced());
    }

    @Test
    @DisplayName("Should ignore legacy fake 'HÁN TỰ (x)' values in word hanViet and kanji breakdown")
    void testGetWordDetailIgnoresLegacyFakeHanViet() {
        DictionaryEntry entry = createMockWord(51L, "兎", "うさぎ", "usagi", "n (Danh từ)", "con thỏ", (byte) 1);
        KanjiEntry legacy = KanjiEntry.builder()
                .id(88L)
                .characterText("兎")
                .strokeCount(8)
                .jlptLevel("Ngoài JLPT")
                .hanViet("HÁN TỰ (兎)")
                .onReadings("ト")
                .kunReadings("うさぎ")
                .meaning("rabbit")
                .build();
        when(entryRepository.findById(51L)).thenReturn(Optional.of(entry));
        when(kanjiEntryRepository.findByCharacterTextIn(Set.of("兎"))).thenReturn(List.of(legacy));

        WordDetailDto detail = dictionaryService.getWordDetail(51L);

        assertEquals("", detail.getHanViet());
        assertEquals(1, detail.getKanjiBreakdown().size());
        assertEquals("", detail.getKanjiBreakdown().get(0).getHanViet());
        assertEquals(8, detail.getKanjiBreakdown().get(0).getStrokeCount());
        assertTrue(detail.getKanjiBreakdown().get(0).isExternalSynced());
        assertFalse(detail.getKanjiBreakdown().get(0).isPendingEnrichment());
    }

    @Test
    @DisplayName("Should strip trailing comma or semicolon from multi-reading hanViet tokens")
    void testGetWordDetailStripsPunctuationFromHanVietToken() {
        DictionaryEntry entry = createMockWord(52L, "お父さん", "おとうさん", "otousan", "n", "bố", (byte) 5);
        KanjiEntry fu = KanjiEntry.builder()
                .id(89L)
                .characterText("父")
                .strokeCount(4)
                .jlptLevel("N5")
                .hanViet("PHỤ, PHỦ")
                .onReadings("フ")
                .kunReadings("ちち")
                .meaning("Cha, bố")
                .build();
        when(entryRepository.findById(52L)).thenReturn(Optional.of(entry));
        when(kanjiEntryRepository.findByCharacterTextIn(Set.of("父"))).thenReturn(List.of(fu));

        WordDetailDto detail = dictionaryService.getWordDetail(52L);
        assertEquals("PHỤ", detail.getHanViet());
    }

    @Test
    @DisplayName("Should return ordered suggestions from dictionary_search_index with JLPT badge")
    void testGetSuggestions() {
        Object[] row = new Object[]{28L, "木漏れ日", "こもれび", "komorebi", "Ánh nắng lọt qua kẽ lá", (byte) 2};
        List<Object[]> prefixRows = new java.util.ArrayList<>();
        prefixRows.add(row);
        when(searchIndexRepository.findSuggestionRowsPrefix("komorebi%", true, 8)).thenReturn(prefixRows);
        when(searchIndexRepository.findSuggestionRowsFulltext(
                "+komorebi", "+komorebi", "+komorebi", null, true, 8))
                .thenReturn(Collections.emptyList());

        List<SuggestionDto> suggestions = dictionaryService.getSuggestions("komorebi");
        assertNotNull(suggestions);
        assertEquals(1, suggestions.size());
        assertEquals(28L, suggestions.get(0).getId());
        assertEquals("木漏れ日", suggestions.get(0).getTerm());
        assertEquals("こもれび", suggestions.get(0).getReading());
        assertEquals("komorebi", suggestions.get(0).getRomaji());
        assertEquals("N2", suggestions.get(0).getJlpt());
    }

    @Test
    @DisplayName("Should pass NOUN category and bitmask when filtering by noun")
    void testSearchFilterByNoun() {
        DictionaryEntry nounEntry = createMockWord(5L, "本", "ほん", "hon", "n (Danh từ)", "sách", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("本")), eq(false), isNull(), eq("NOUN"), anyInt()))
                .thenReturn(List.of(5L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(nounEntry));

        List<WordSummaryDto> results = searchItems("本", null, "noun");
        assertNotNull(results);
        assertEquals(1, results.size());
        assertEquals("本", results.get(0).getKanji());
        assertEquals("n (Danh từ)", results.get(0).getPartOfSpeech());
    }

    @Test
    @DisplayName("Should pass VERB category and bitmask when filtering by verb")
    void testSearchFilterByVerb() {
        DictionaryEntry verbEntry = createMockWord(
                1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べる")), eq(false), isNull(), eq("VERB"), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(verbEntry));

        List<WordSummaryDto> results = searchItems("食べる", null, "verb");
        assertNotNull(results);
        assertEquals(1, results.size());
        assertEquals("食べる", results.get(0).getKanji());
    }

    @Test
    @DisplayName("Should pass IDIOM category when filtering by idiom")
    void testSearchFilterByIdiom() {
        DictionaryEntry idiomEntry = createMockWord(
                99L, "一期一会", "いちごいちえ", "ichigoichie", "id (Quán dụng ngữ)", "nhất kỳ nhất hội", (byte) 1);
        when(entryRepository.findExactMatchIdsByTerms(
                eq(List.of("一期一会")), eq(false), isNull(), eq("IDIOM"), anyInt()))
                .thenReturn(List.of(99L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(idiomEntry));

        List<WordSummaryDto> results = searchItems("一期一会", null, "idiom");
        assertNotNull(results);
        assertEquals(1, results.size());
        assertEquals("一期一会", results.get(0).getKanji());
    }

    @Test
    @DisplayName("Should pass ADVERB and OTHER categories distinctly without VERB collision")
    void testSearchFilterByAdverbAndOther() {
        DictionaryEntry advEntry = createMockWord(
                101L, "とても", "とても", "totemo", "adv (Phó từ)", "rất", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(
                eq(List.of("とても")), eq(false), isNull(), eq("ADVERB"), anyInt()))
                .thenReturn(List.of(101L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(advEntry));

        List<WordSummaryDto> advResults = searchItems("とても", null, "adverb");
        assertEquals(1, advResults.size());
        assertEquals("adv (Phó từ)", advResults.get(0).getPartOfSpeech());

        DictionaryEntry prtEntry = createMockWord(
                102L, "これ", "これ", "kore", "pn (Đại từ)", "cái này", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(
                eq(List.of("これ")), eq(false), isNull(), eq("OTHER"), anyInt()))
                .thenReturn(List.of(102L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(prtEntry));

        List<WordSummaryDto> otherResults = searchItems("これ", null, "other");
        assertEquals(1, otherResults.size());
        assertEquals("pn (Đại từ)", otherResults.get(0).getPartOfSpeech());

        verify(entryRepository).findExactMatchIdsByTerms(
                eq(List.of("とても")), eq(false), isNull(), eq("ADVERB"), anyInt());
        verify(entryRepository).findExactMatchIdsByTerms(
                eq(List.of("これ")), eq(false), isNull(), eq("OTHER"), anyInt());
    }

    @Test
    @DisplayName("Should prioritize matching sense POS and primaryMeaning using stored posCategories on polysemy filter")
    void testSearchFilterPolysemyPrefersMatchingSense() {
        DictionaryEntry entry = createMockWord(18L, "直す", "なおす", "naosu", "n (Danh từ)", "việc sửa", (byte) 4);
        DictionarySense sense2 = DictionarySense.builder()
                .id(100L)
                .entry(entry)
                .senseOrder(2)
                .partOfSpeech("Nhãn tùy chỉnh")
                .posCategories(Set.of(PosCategory.VERB))
                .notes("sửa chữa")
                .build();
        sense2.getGlosses().add(
                SenseGloss.builder().id(100L).sense(sense2).languageCode("vi").meaning("sửa chữa").build());
        entry.getSenses().add(sense2);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("直す")), eq(false), isNull(), eq("VERB"), anyInt()))
                .thenReturn(List.of(18L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("直す", null, "verb");
        assertNotNull(results);
        assertEquals(1, results.size());
        assertEquals("Nhãn tùy chỉnh", results.get(0).getPartOfSpeech());
        assertEquals("sửa chữa", results.get(0).getPrimaryMeaning());
        assertEquals(2, results.get(0).getSenseCount());
    }

    @Test
    @DisplayName("Should fallback to non-blank matching sense meaning or first sense when matched sense has blank meaning")
    void testSearchFilterPolysemyHandlesBlankMatchingMeaning() {
        DictionaryEntry entry = createMockWord(19L, "する", "する", "suru", "n (Danh từ)", "nghĩa danh từ", (byte) 5);
        DictionarySense blankVerbSense = DictionarySense.builder()
                .id(200L)
                .entry(entry)
                .senseOrder(2)
                .partOfSpeech("vs (Động từ suru)")
                .posCategories(Set.of(PosCategory.VERB))
                .build();
        DictionarySense validVerbSense = DictionarySense.builder()
                .id(201L)
                .entry(entry)
                .senseOrder(3)
                .partOfSpeech("v5s (Động từ)")
                .posCategories(Set.of(PosCategory.VERB))
                .build();
        validVerbSense.getGlosses().add(
                SenseGloss.builder().id(201L).sense(validVerbSense).languageCode("vi").meaning("làm, thực hiện").build());
        entry.getSenses().add(blankVerbSense);
        entry.getSenses().add(validVerbSense);

        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("する")), eq(false), isNull(), eq("VERB"), anyInt()))
                .thenReturn(List.of(19L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("する", null, "verb");
        assertEquals(1, results.size());
        assertEquals("v5s (Động từ)", results.get(0).getPartOfSpeech());
        assertEquals("làm, thực hiện", results.get(0).getPrimaryMeaning());
    }

    @Test
    @DisplayName("Should map normalized posCategories onto WordSenseDto for multi-category senses")
    void testMapSingleSensePopulatesPosCategories() {
        DictionaryEntry entry = createMockWord(
                21L, "成功", "せいこう", "seikou", "n, vs (Danh từ / Động từ suru)", "thành công", (byte) 3);
        when(entryRepository.findById(21L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(21L);
        List<String> categories = detail.getSenses().get(0).getPosCategories();
        assertTrue(categories.contains("NOUN"));
        assertTrue(categories.contains("VERB"));
    }

    @Test
    @DisplayName("Should return null pitchAccent when reading has no pitch accent data")
    void testSearchReturnsNullPitchAccentWhenMissing() {
        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べる")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("食べる", null, null);
        assertEquals(1, results.size());
        assertNull(results.get(0).getPitchAccent());
    }

    @Test
    @DisplayName("Should format pitchAccent from primary reading when present in DB")
    void testSearchFormatsPitchAccentFromReading() {
        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        entry.getReadings().get(0).setPitchAccent("2");
        when(entryRepository.findExactMatchIdsByTerms(eq(List.of("食べる")), eq(false), isNull(), isNull(), anyInt()))
                .thenReturn(List.of(1L));
        when(entryRepository.findAllByIdIn(anyCollection())).thenReturn(List.of(entry));

        List<WordSummaryDto> results = searchItems("食べる", null, null);
        assertEquals(1, results.size());
        assertEquals("[2] 中高 (Nakadaka)", results.get(0).getPitchAccent());
    }

    @Test
    @DisplayName("Should map synonyms and grammar patterns from DB entry in getWordDetail")
    void testGetWordDetailMapsSynonymsFromDatabase() {
        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        entry.getSynonyms().add(DictionarySynonym.builder()
                .id(1L)
                .entry(entry)
                .word("食事する (しょくじする)")
                .reading("しょくじする")
                .meaning("Dùng bữa, ăn uống")
                .relationType("synonym")
                .displayOrder(1)
                .build());
        entry.getSynonyms().add(DictionarySynonym.builder()
                .id(2L)
                .entry(entry)
                .word("〜てみる")
                .reading(null)
                .meaning("Thử làm gì đó")
                .relationType("grammar")
                .displayOrder(2)
                .build());

        when(entryRepository.findById(1L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(1L);
        List<SynonymDto> synonyms = detail.getSynonyms();
        assertNotNull(synonyms);
        assertEquals(2, synonyms.size());
        assertEquals("食事する (しょくじする)", synonyms.get(0).getWord());
        assertEquals("しょくじする", synonyms.get(0).getReading());
        assertEquals("Dùng bữa, ăn uống", synonyms.get(0).getMeaning());
        assertEquals("synonym", synonyms.get(0).getType());

        assertEquals("〜てみる", synonyms.get(1).getWord());
        assertEquals("", synonyms.get(1).getReading());
        assertEquals("grammar", synonyms.get(1).getType());
    }

    @Test
    @DisplayName("Should return empty synonyms list when DB entry has no synonyms")
    void testGetWordDetailReturnsEmptySynonymsWhenMissing() {
        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        entry.setSynonyms(null);
        when(entryRepository.findById(1L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(1L);
        assertNotNull(detail.getSynonyms());
        assertTrue(detail.getSynonyms().isEmpty());
    }

    @Test
    @DisplayName("Should map example sentences without hardcoded context or level metadata")
    void testGetWordDetailMapsExamplesWithoutHardcodedMetadata() {
        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        ExampleSentence ex1 = ExampleSentence.builder()
                .id(10L)
                .entry(entry)
                .japaneseText("毎日パンを食べます。")
                .reading("まいにちパンをたべます。")
                .sourceCode("CURATED")
                .build();
        ex1.getTranslations().add(ExampleTranslation.builder()
                .id(100L)
                .exampleSentence(ex1)
                .languageCode("en")
                .translatedText("I eat bread every day.")
                .build());
        ex1.getTranslations().add(ExampleTranslation.builder()
                .id(101L)
                .exampleSentence(ex1)
                .languageCode("vi")
                .translatedText("Mỗi ngày tôi đều ăn bánh mì.")
                .build());
        entry.getExamples().add(ex1);

        when(entryRepository.findById(1L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(1L);
        List<ExampleSentenceDto> examples = detail.getExamples();
        assertNotNull(examples);
        assertEquals(1, examples.size());
        assertEquals("毎日パンを食べます。", examples.get(0).getJapaneseText());
        assertEquals("まいにちパンをたべます。", examples.get(0).getReading());
        assertEquals("Mỗi ngày tôi đều ăn bánh mì.", examples.get(0).getTranslation());
        assertNull(examples.get(0).getContext());
        assertNull(examples.get(0).getLevel());
    }

    @Test
    @DisplayName("Should populate furiganaSegments on example sentences when JapaneseTextAnalyzer is wired")
    void testGetWordDetailMapsExamplesWithFuriganaSegments() {
        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setJapaneseTextAnalyzer(new JapaneseTextAnalyzer());

        DictionaryEntry entry = createMockWord(1L, "食べる", "たべる", "taberu", "v1 (Động từ nhóm 2)", "ăn", (byte) 5);
        ExampleSentence ex1 = ExampleSentence.builder()
                .id(10L)
                .entry(entry)
                .japaneseText("毎日パンを食べます。")
                .reading("まいにちパンをたべます。")
                .build();
        ex1.getTranslations().add(ExampleTranslation.builder()
                .id(101L)
                .exampleSentence(ex1)
                .languageCode("vi")
                .translatedText("Mỗi ngày tôi đều ăn bánh mì.")
                .build());
        entry.getExamples().add(ex1);

        when(entryRepository.findById(1L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(1L);
        List<FuriganaSegmentDto> furigana = detail.getExamples().get(0).getFuriganaSegments();
        assertNotNull(furigana);
        assertTrue(furigana.contains(new FuriganaSegmentDto("毎日", "まいにち")));
        assertTrue(furigana.contains(new FuriganaSegmentDto("食", "た")));
    }

    @Test
    @DisplayName("Should segment furigana accurately for prefix and infix kana compounds")
    void testGetWordDetailBuildsAccurateFuriganaSegments() {
        DictionaryEntry tabemono = createMockWord(
                60L, "食べ物", "たべもの", "tabemono", "n (Danh từ)", "đồ ăn", (byte) 5);
        DictionaryEntry otousan = createMockWord(
                61L, "お父さん", "おとうさん", "otousan", "n (Danh từ)", "bố", (byte) 5);
        when(entryRepository.findById(60L)).thenReturn(Optional.of(tabemono));
        when(entryRepository.findById(61L)).thenReturn(Optional.of(otousan));

        WordDetailDto tabemonoDetail = dictionaryService.getWordDetail(60L);
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("食", "た"),
                        new FuriganaSegmentDto("べ", ""),
                        new FuriganaSegmentDto("物", "もの")),
                tabemonoDetail.getFuriganaSegments());

        WordDetailDto otousanDetail = dictionaryService.getWordDetail(61L);
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("お", ""),
                        new FuriganaSegmentDto("父", "とう"),
                        new FuriganaSegmentDto("さん", "")),
                otousanDetail.getFuriganaSegments());
    }

    @Test
    @DisplayName("Should include ordered and deduplicated alternative forms and readings in WordDetailDto")
    void testGetWordDetailMapsAllAlternativeFormsAndReadings() {
        DictionaryEntry entry = createMockWord(
                70L, "見る", "みる", "miru", "v1 (Động từ nhóm 2)", "nhìn, xem", (byte) 5);
        entry.getReadings().get(0).setPitchAccent("1");

        entry.getForms().add(DictionaryForm.builder()
                .id(71L).entry(entry).writtenForm("観る").formType("KANJI").isPrimary(false).displayOrder(1).build());
        entry.getForms().add(DictionaryForm.builder()
                .id(72L).entry(entry).writtenForm("診る").formType("KANJI").isPrimary(false).displayOrder(2).build());
        entry.getForms().add(DictionaryForm.builder()
                .id(73L).entry(entry).writtenForm("観る").formType("KANJI").isPrimary(false).displayOrder(3).build());

        entry.getReadings().add(DictionaryReading.builder()
                .id(71L).entry(entry).reading("みーる").romaji("miiru").pitchAccent("2")
                .isPrimary(false).displayOrder(1).build());
        entry.getReadings().add(DictionaryReading.builder()
                .id(72L).entry(entry).reading("みーる").romaji("miiru").pitchAccent("2")
                .isPrimary(false).displayOrder(2).build());

        when(entryRepository.findById(70L)).thenReturn(Optional.of(entry));

        WordDetailDto detail = dictionaryService.getWordDetail(70L);
        assertEquals("見る", detail.getKanji());
        assertEquals("みる", detail.getHiragana());

        assertEquals(
                List.of(
                        new WordFormDto("見る", "KANJI", true),
                        new WordFormDto("観る", "KANJI", false),
                        new WordFormDto("診る", "KANJI", false)),
                detail.getForms());

        assertEquals(
                List.of(
                        new WordReadingDto("みる", "miru", "[1] 頭高 (Atamadaka)", true),
                        new WordReadingDto("みーる", "miiru", "[2] 中高 (Nakadaka)", false)),
                detail.getReadings());
    }

    @Test
    @DisplayName("Should rehydrate pending kanji from KANJI_DETAIL cache without mutating cached instance")
    void testGetWordDetailRehydratesPendingKanjiFromCacheWithoutMutatingOriginal() {
        ConcurrentMapCacheManager cacheManager =
                new ConcurrentMapCacheManager(CacheConfig.WORD_DETAIL, CacheConfig.KANJI_DETAIL);
        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setCacheManager(cacheManager);

        Cache wordCache = cacheManager.getCache(CacheConfig.WORD_DETAIL);
        Cache kanjiCache = cacheManager.getCache(CacheConfig.KANJI_DETAIL);
        assertNotNull(wordCache);
        assertNotNull(kanjiCache);

        KanjiBreakdownDto pendingUsagi = KanjiBreakdownDto.builder()
                .character("兎")
                .strokeCount(null)
                .jlptLevel("Chưa đồng bộ")
                .hanViet("")
                .onReadings("-")
                .kunReadings("-")
                .meaning("")
                .pendingEnrichment(true)
                .externalSynced(false)
                .build();
        WordDetailDto original = WordDetailDto.builder()
                .id(200L)
                .kanji("兎")
                .hiragana("うさぎ")
                .romaji("usagi")
                .hanViet("")
                .primaryMeaning("con thỏ")
                .kanjiBreakdown(List.of(pendingUsagi))
                .build();
        wordCache.put(200L, original);

        KanjiBreakdownDto resolvedUsagi = KanjiBreakdownDto.builder()
                .id(99L)
                .character("兎")
                .strokeCount(8)
                .jlptLevel("Ngoài JLPT")
                .hanViet("")
                .onReadings("ト")
                .kunReadings("うさぎ")
                .meaning("rabbit")
                .pendingEnrichment(false)
                .externalSynced(true)
                .build();
        kanjiCache.put("兎", resolvedUsagi);

        WordDetailDto refreshed = dictionaryService.getWordDetail(200L);

        assertNotSame(original, refreshed);
        assertTrue(original.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertNull(original.getKanjiBreakdown().get(0).getStrokeCount());

        assertEquals(200L, refreshed.getId());
        assertEquals("うさぎ", refreshed.getHiragana());
        assertEquals("con thỏ", refreshed.getPrimaryMeaning());
        assertEquals(1, refreshed.getKanjiBreakdown().size());
        assertFalse(refreshed.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertTrue(refreshed.getKanjiBreakdown().get(0).isExternalSynced());
        assertEquals(8, refreshed.getKanjiBreakdown().get(0).getStrokeCount());
        assertEquals("ト", refreshed.getKanjiBreakdown().get(0).getOnReadings());

        WordDetailDto writtenBack = wordCache.get(200L, WordDetailDto.class);
        assertNotNull(writtenBack);
        assertFalse(writtenBack.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertEquals(8, writtenBack.getKanjiBreakdown().get(0).getStrokeCount());
        verify(entryRepository, never()).findById(200L);
    }

    @Test
    @DisplayName("Should recalculate hanViet on rehydration including repeated kanji and legacy filtering")
    void testGetWordDetailRehydrationRecalculatesHanVietIncludingRepeatedKanji() {
        ConcurrentMapCacheManager cacheManager =
                new ConcurrentMapCacheManager(CacheConfig.WORD_DETAIL, CacheConfig.KANJI_DETAIL);
        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setCacheManager(cacheManager);

        Cache wordCache = cacheManager.getCache(CacheConfig.WORD_DETAIL);
        Cache kanjiCache = cacheManager.getCache(CacheConfig.KANJI_DETAIL);
        assertNotNull(wordCache);
        assertNotNull(kanjiCache);

        // Repeated kanji 日日 (deduplicated in kanjiBreakdown) with multi-reading hanViet token
        WordDetailDto hibi = WordDetailDto.builder()
                .id(201L)
                .kanji("日日")
                .hiragana("ひび")
                .hanViet("")
                .kanjiBreakdown(List.of(KanjiBreakdownDto.builder()
                        .character("日").pendingEnrichment(true).build()))
                .build();
        wordCache.put(201L, hibi);
        kanjiCache.put("日", KanjiBreakdownDto.builder()
                .character("日").strokeCount(4).hanViet("NHẬT, NHỰT")
                .pendingEnrichment(false).build());

        WordDetailDto refreshedHibi = dictionaryService.getWordDetail(201L);
        assertEquals("NHẬT NHẬT", refreshedHibi.getHanViet());

        // Legacy fake prefix "HÁN TỰ (" must be ignored during recalculation
        WordDetailDto mixed = WordDetailDto.builder()
                .id(202L)
                .kanji("先兎")
                .hiragana("せんうさぎ")
                .hanViet("TIÊN")
                .kanjiBreakdown(List.of(
                        KanjiBreakdownDto.builder()
                                .character("先").strokeCount(6).hanViet("TIÊN (Trước)")
                                .pendingEnrichment(false).build(),
                        KanjiBreakdownDto.builder()
                                .character("兎").pendingEnrichment(true).build()))
                .build();
        wordCache.put(202L, mixed);
        kanjiCache.put("兎", KanjiBreakdownDto.builder()
                .character("兎").strokeCount(8).hanViet("HÁN TỰ (兎)")
                .pendingEnrichment(false).externalSynced(true).build());

        WordDetailDto refreshedMixed = dictionaryService.getWordDetail(202L);
        assertEquals("TIÊN", refreshedMixed.getHanViet());
        assertFalse(refreshedMixed.getKanjiBreakdown().get(1).isPendingEnrichment());
    }

    @Test
    @DisplayName("Should support partial rehydration and switch to fast path once all kanji resolve")
    void testGetWordDetailPartialRehydrationWithMultiplePendingKanji() {
        ConcurrentMapCacheManager backing =
                new ConcurrentMapCacheManager(CacheConfig.WORD_DETAIL, CacheConfig.KANJI_DETAIL);
        Cache wordCache = backing.getCache(CacheConfig.WORD_DETAIL);
        Cache kanjiCache = backing.getCache(CacheConfig.KANJI_DETAIL);
        assertNotNull(wordCache);
        assertNotNull(kanjiCache);
        Cache kanjiCacheSpy = spy(kanjiCache);

        CacheManager manager = mock(CacheManager.class);
        when(manager.getCache(CacheConfig.WORD_DETAIL)).thenReturn(wordCache);
        org.mockito.Mockito.lenient().when(manager.getCache(CacheConfig.KANJI_DETAIL)).thenReturn(kanjiCacheSpy);

        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setCacheManager(manager);

        WordDetailDto cached = WordDetailDto.builder()
                .id(203L)
                .kanji("兎苺")
                .hiragana("うさぎいちご")
                .hanViet("")
                .kanjiBreakdown(List.of(
                        KanjiBreakdownDto.builder().character("兎").pendingEnrichment(true).build(),
                        KanjiBreakdownDto.builder().character("苺").pendingEnrichment(true).build()))
                .build();
        wordCache.put(203L, cached);

        // Step 1: only 兎 resolved
        kanjiCache.put("兎", KanjiBreakdownDto.builder()
                .character("兎").strokeCount(8).hanViet("THỐ")
                .pendingEnrichment(false).build());
        WordDetailDto step1 = dictionaryService.getWordDetail(203L);
        assertFalse(step1.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertTrue(step1.getKanjiBreakdown().get(1).isPendingEnrichment());
        assertEquals("THỐ", step1.getHanViet());

        // Step 2: 苺 also resolved
        kanjiCache.put("苺", KanjiBreakdownDto.builder()
                .character("苺").strokeCount(8).hanViet("MÔI")
                .pendingEnrichment(false).build());
        WordDetailDto step2 = dictionaryService.getWordDetail(203L);
        assertFalse(step2.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertFalse(step2.getKanjiBreakdown().get(1).isPendingEnrichment());
        assertEquals("THỐ MÔI", step2.getHanViet());

        // Step 3: fast path should skip KANJI_DETAIL cache lookup completely
        clearInvocations(kanjiCacheSpy);
        WordDetailDto step3 = dictionaryService.getWordDetail(203L);
        assertEquals("THỐ MÔI", step3.getHanViet());
        verify(kanjiCacheSpy, never()).get(any(), eq(KanjiBreakdownDto.class));
        verify(kanjiCacheSpy, never()).get(any());
    }

    @Test
    @DisplayName("Should ignore cached kanji entries that are still unresolved or missing strokeCount")
    void testGetWordDetailIgnoresUnresolvedKanjiInCache() {
        ConcurrentMapCacheManager backing =
                new ConcurrentMapCacheManager(CacheConfig.WORD_DETAIL, CacheConfig.KANJI_DETAIL);
        Cache wordCache = backing.getCache(CacheConfig.WORD_DETAIL);
        Cache kanjiCache = backing.getCache(CacheConfig.KANJI_DETAIL);
        assertNotNull(wordCache);
        assertNotNull(kanjiCache);
        Cache wordCacheSpy = spy(wordCache);

        CacheManager manager = mock(CacheManager.class);
        when(manager.getCache(CacheConfig.WORD_DETAIL)).thenReturn(wordCacheSpy);
        org.mockito.Mockito.lenient().when(manager.getCache(CacheConfig.KANJI_DETAIL)).thenReturn(kanjiCache);

        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setCacheManager(manager);

        WordDetailDto original = WordDetailDto.builder()
                .id(204L)
                .kanji("兎")
                .kanjiBreakdown(List.of(KanjiBreakdownDto.builder()
                        .character("兎").strokeCount(null).pendingEnrichment(true).build()))
                .build();
        wordCache.put(204L, original);

        // Case 1: strokeCount is null
        kanjiCache.put("兎", KanjiBreakdownDto.builder()
                .character("兎").strokeCount(null).pendingEnrichment(false).build());
        WordDetailDto result1 = dictionaryService.getWordDetail(204L);
        assertTrue(result1.getKanjiBreakdown().get(0).isPendingEnrichment());
        verify(wordCacheSpy, never()).put(eq(204L), any());

        // Case 2: pendingEnrichment is still true
        kanjiCache.put("兎", KanjiBreakdownDto.builder()
                .character("兎").strokeCount(8).pendingEnrichment(true).build());
        WordDetailDto result2 = dictionaryService.getWordDetail(204L);
        assertTrue(result2.getKanjiBreakdown().get(0).isPendingEnrichment());
        verify(wordCacheSpy, never()).put(eq(204L), any());
    }

    @Test
    @DisplayName("Should fail open when WORD_DETAIL or KANJI_DETAIL cache throws runtime exceptions")
    void testGetWordDetailFailOpenWhenCacheThrowsRuntimeException() {
        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        CacheManager manager = mock(CacheManager.class);
        Cache wordCache = mock(Cache.class);
        Cache kanjiCache = mock(Cache.class);
        when(manager.getCache(CacheConfig.WORD_DETAIL)).thenReturn(wordCache);
        org.mockito.Mockito.lenient().when(manager.getCache(CacheConfig.KANJI_DETAIL)).thenReturn(kanjiCache);
        impl.setCacheManager(manager);

        // Case A: WORD_DETAIL get & put fail -> fallback to DB
        DictionaryEntry entry = createMockWord(205L, "食べる", "たべる", "taberu", "v1", "ăn", (byte) 5);
        when(entryRepository.findById(205L)).thenReturn(Optional.of(entry));
        when(wordCache.get(eq(205L), eq(WordDetailDto.class))).thenThrow(new RuntimeException("redis down"));
        org.mockito.Mockito.doThrow(new RuntimeException("redis down")).when(wordCache).put(eq(205L), any());

        WordDetailDto fromDb = dictionaryService.getWordDetail(205L);
        assertEquals(205L, fromDb.getId());
        assertEquals("食べる", fromDb.getKanji());
        verify(entryRepository, times(1)).findById(205L);

        // Case B: KANJI_DETAIL get fails -> keep cached pending WordDetailDto without DB hit
        WordDetailDto pendingCached = WordDetailDto.builder()
                .id(206L)
                .kanji("兎")
                .kanjiBreakdown(List.of(KanjiBreakdownDto.builder()
                        .character("兎").pendingEnrichment(true).build()))
                .build();
        when(wordCache.get(eq(206L), eq(WordDetailDto.class))).thenReturn(pendingCached);
        when(kanjiCache.get(eq("兎"), eq(KanjiBreakdownDto.class))).thenThrow(new RuntimeException("redis down"));

        WordDetailDto kept = dictionaryService.getWordDetail(206L);
        assertEquals(206L, kept.getId());
        assertTrue(kept.getKanjiBreakdown().get(0).isPendingEnrichment());
        verify(entryRepository, never()).findById(206L);

        // Case C: write-back put fails -> still return rehydrated DTO
        WordDetailDto pendingCached2 = WordDetailDto.builder()
                .id(207L)
                .kanji("兎")
                .kanjiBreakdown(List.of(KanjiBreakdownDto.builder()
                        .character("兎").pendingEnrichment(true).build()))
                .build();
        when(wordCache.get(eq(207L), eq(WordDetailDto.class))).thenReturn(pendingCached2);
        org.mockito.Mockito.reset(kanjiCache);
        when(kanjiCache.get(eq("兎"), eq(KanjiBreakdownDto.class))).thenReturn(KanjiBreakdownDto.builder()
                .character("兎").strokeCount(8).hanViet("THỐ").pendingEnrichment(false).build());
        org.mockito.Mockito.doThrow(new RuntimeException("redis down")).when(wordCache).put(eq(207L), any());

        WordDetailDto rehydratedWithoutWriteBack = dictionaryService.getWordDetail(207L);
        assertFalse(rehydratedWithoutWriteBack.getKanjiBreakdown().get(0).isPendingEnrichment());
        assertEquals(8, rehydratedWithoutWriteBack.getKanjiBreakdown().get(0).getStrokeCount());
        assertEquals("THỐ", rehydratedWithoutWriteBack.getHanViet());
    }

    @Test
    @DisplayName("Should not clear WORD_DETAIL cache when external kanji is fetched")
    void testFetchExternalKanjiDoesNotClearWordDetailCache() {
        ConcurrentMapCacheManager cacheManager =
                new ConcurrentMapCacheManager(CacheConfig.WORD_DETAIL, CacheConfig.KANJI_DETAIL);
        DictionaryServiceImpl impl = (DictionaryServiceImpl) dictionaryService;
        impl.setCacheManager(cacheManager);

        Cache wordCache = cacheManager.getCache(CacheConfig.WORD_DETAIL);
        assertNotNull(wordCache);
        WordDetailDto unrelated = WordDetailDto.builder().id(1L).kanji("食べる").build();
        wordCache.put(1L, unrelated);

        when(kanjiEntryRepository.findByCharacterText("蛍")).thenReturn(Optional.empty());
        when(kanjiExternalApiService.fetchAndCacheKanji("蛍")).thenReturn(Optional.of(KanjiEntry.builder()
                .id(999L).characterText("蛍").strokeCount(11).jlptLevel("N2")
                .hanViet("").onReadings("ケイ").kunReadings("ほたる").meaning("firefly").build()));

        KanjiBreakdownDto kanji = dictionaryService.getKanjiDetail("蛍");
        assertEquals("蛍", kanji.getCharacter());
        assertEquals(unrelated, wordCache.get(1L, WordDetailDto.class));
    }

    private DictionaryEntry createMockWord(
            Long id, String kanji, String hiragana, String romaji, String pos, String meaning, Byte jlpt) {
        DictionaryEntry entry = DictionaryEntry.builder()
                .id(id)
                .jlptLevel(jlpt)
                .build();

        DictionaryForm form = DictionaryForm.builder()
                .id(id)
                .entry(entry)
                .writtenForm(kanji)
                .formType("KANJI")
                .isPrimary(true)
                .build();
        entry.getForms().add(form);

        DictionaryReading reading = DictionaryReading.builder()
                .id(id)
                .entry(entry)
                .reading(hiragana)
                .romaji(romaji)
                .isPrimary(true)
                .build();
        entry.getReadings().add(reading);

        DictionarySense sense = DictionarySense.builder()
                .id(id)
                .entry(entry)
                .partOfSpeech(pos)
                .posCategories(new LinkedHashSet<>(PosCategory.inferCategorySet(pos)))
                .build();

        SenseGloss gloss = SenseGloss.builder()
                .id(id)
                .sense(sense)
                .languageCode("vi")
                .meaning(meaning)
                .build();
        sense.getGlosses().add(gloss);
        entry.getSenses().add(sense);

        return entry;
    }
}
