package com.jpdictionary.dictionary.service.impl;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.config.CacheConfig;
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
import com.jpdictionary.dictionary.dto.WordSenseDto;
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
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.dictionary.service.external.KanjiExternalApiService;
import com.jpdictionary.dictionary.service.search.DictionarySearchBackend;
import com.jpdictionary.dictionary.service.util.JapaneseFuriganaBuilder;
import com.jpdictionary.dictionary.service.util.JapaneseKanaNormalizer;
import com.jpdictionary.dictionary.service.util.PitchAccentFormatter;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.Cache;
import org.springframework.cache.CacheManager;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionTemplate;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@Slf4j
@RequiredArgsConstructor
public class DictionaryServiceImpl implements DictionaryService {

    private static final int DEFAULT_SEARCH_LIMIT = 20;
    private static final int MAX_SEARCH_PAGE_SIZE = 50;
    private static final int MAX_CACHED_SEARCH_PAGE = 20;
    private static final int DEFAULT_SUGGESTION_LIMIT = 8;
    private static final int DEFAULT_KANJI_PAGE_SIZE = 24;
    private static final int MAX_KANJI_PAGE_SIZE = 60;
    private static final String LEGACY_FAKE_HAN_VIET_PREFIX = "HÁN TỰ (";
    private static final Map<String, Byte> JLPT_LEVEL_MAP = Map.of(
            "N5", (byte) 5,
            "N4", (byte) 4,
            "N3", (byte) 3,
            "N2", (byte) 2,
            "N1", (byte) 1);

    private final DictionaryEntryRepository entryRepository;
    private final DictionarySearchBackend searchBackend;
    private final KanjiEntryRepository kanjiEntryRepository;
    private final KanjiExternalApiService kanjiExternalApiService;
    private CacheManager cacheManager;
    private TransactionTemplate readOnlyTransactionTemplate;
    private JapaneseTextAnalyzer japaneseTextAnalyzer;

    @Autowired(required = false)
    public void setCacheManager(CacheManager cacheManager) {
        this.cacheManager = cacheManager;
    }

    @Autowired(required = false)
    public void setTransactionManager(PlatformTransactionManager transactionManager) {
        if (transactionManager == null) {
            this.readOnlyTransactionTemplate = null;
            return;
        }
        TransactionTemplate template = new TransactionTemplate(transactionManager);
        template.setReadOnly(true);
        this.readOnlyTransactionTemplate = template;
    }

    @Autowired(required = false)
    public void setJapaneseTextAnalyzer(JapaneseTextAnalyzer japaneseTextAnalyzer) {
        this.japaneseTextAnalyzer = japaneseTextAnalyzer;
    }

    @Override
    @Transactional(readOnly = true)
    @Cacheable(
            cacheNames = CacheConfig.WORD_SEARCH,
            key = "(#query == null ? '' : #query.trim().toLowerCase()) + '|' "
                    + "+ (#jlpt == null ? 'all' : #jlpt.trim().toUpperCase()) + '|' "
                    + "+ (#type == null ? 'all' : #type.trim().toLowerCase()) + '|' "
                    + "+ (#page < 0 ? 0 : #page) + '|' "
                    + "+ (#size <= 0 ? 20 : (#size > 50 ? 50 : #size))",
            condition = "#page >= 0 && #page <= 20 && ("
                    + "(#query != null && !#query.trim().isEmpty()) "
                    + "|| (#jlpt != null && !#jlpt.trim().isEmpty() && !#jlpt.equalsIgnoreCase('all')) "
                    + "|| (#type != null && !#type.trim().isEmpty() && !#type.equalsIgnoreCase('all')))"
    )
    public WordPageDto search(String query, String jlpt, String type, int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = size <= 0 ? DEFAULT_SEARCH_LIMIT : Math.min(size, MAX_SEARCH_PAGE_SIZE);
        String cleanQuery = (query != null) ? query.trim() : "";
        Byte jlptLevel = parseJlptLevel(jlpt);
        PosCategory category = PosCategory.fromCode(type);

        if (cleanQuery.isEmpty() && jlptLevel == null && category == PosCategory.ALL) {
            return buildWordPage(Collections.emptyList(), safePage, safeSize, 0L);
        }

        DictionarySearchBackend.SearchPageResult pageResult =
                searchBackend.searchEntryIds(cleanQuery, jlptLevel, category, safePage, safeSize);
        if (pageResult == null || pageResult.entryIds() == null || pageResult.entryIds().isEmpty()) {
            long totalItems = pageResult != null ? pageResult.totalItems() : 0L;
            return buildWordPage(Collections.emptyList(), safePage, safeSize, totalItems);
        }

        List<WordSummaryDto> summaries = hydrateWordSummaries(pageResult.entryIds(), category);
        return buildWordPage(summaries, safePage, safeSize, pageResult.totalItems());
    }

    private List<WordSummaryDto> hydrateWordSummaries(List<Long> orderedIds, PosCategory category) {
        List<DictionaryEntry> entries = fetchEntriesInOrder(orderedIds);
        Map<String, KanjiEntry> kanjiMap = loadKanjiMap(entries);
        List<WordSummaryDto> summaries = new ArrayList<>(entries.size());
        for (DictionaryEntry entry : entries) {
            summaries.add(mapToWordSummary(entry, category, kanjiMap));
        }
        return summaries;
    }

    private WordPageDto buildWordPage(List<WordSummaryDto> items, int page, int size, long totalItems) {
        int totalPages = totalItems > 0 ? (int) Math.ceil((double) totalItems / size) : 0;
        return WordPageDto.builder()
                .items(items)
                .page(page)
                .size(size)
                .totalItems(totalItems)
                .totalPages(totalPages)
                .build();
    }

    private List<DictionaryEntry> fetchEntriesInOrder(List<Long> orderedIds) {
        if (orderedIds.isEmpty()) {
            return Collections.emptyList();
        }
        List<DictionaryEntry> fetched = entryRepository.findAllByIdIn(orderedIds);
        if (fetched == null || fetched.isEmpty()) {
            return Collections.emptyList();
        }
        Map<Long, DictionaryEntry> byId = fetched.stream()
                .collect(Collectors.toMap(DictionaryEntry::getId, e -> e, (first, second) -> first));

        List<DictionaryEntry> ordered = new ArrayList<>(orderedIds.size());
        for (Long id : orderedIds) {
            DictionaryEntry entry = byId.get(id);
            if (entry != null) {
                ordered.add(entry);
            }
        }
        return ordered;
    }

    private Map<String, KanjiEntry> loadKanjiMap(Collection<DictionaryEntry> entries) {
        if (entries == null || entries.isEmpty()) {
            return Collections.emptyMap();
        }
        Set<String> allKanjiChars = new LinkedHashSet<>();
        for (DictionaryEntry entry : entries) {
            allKanjiChars.addAll(extractKanjiSet(extractPrimaryKanji(entry)));
        }
        if (allKanjiChars.isEmpty()) {
            return Collections.emptyMap();
        }
        List<KanjiEntry> kanjiEntries = kanjiEntryRepository.findByCharacterTextIn(allKanjiChars);
        if (kanjiEntries == null || kanjiEntries.isEmpty()) {
            return Collections.emptyMap();
        }
        return kanjiEntries.stream()
                .collect(Collectors.toMap(KanjiEntry::getCharacterText, k -> k, (k1, k2) -> k1));
    }

    @Override
    public WordDetailDto getWordDetail(Long id) {
        if (id == null || id <= 0) {
            throw new ResourceNotFoundException("Invalid dictionary entry ID: " + id);
        }
        WordDetailDto cached = getWordDetailFromCache(id);
        if (cached != null) {
            return rehydratePendingKanjiIfNeeded(id, cached);
        }
        WordDetailDto loaded = loadWordDetailTransactional(id);
        putWordDetailInCache(id, loaded);
        return loaded;
    }

    private WordDetailDto loadWordDetailTransactional(Long id) {
        if (readOnlyTransactionTemplate == null) {
            return loadWordDetailFromDb(id);
        }
        return readOnlyTransactionTemplate.execute(status -> loadWordDetailFromDb(id));
    }

    private WordDetailDto loadWordDetailFromDb(Long id) {
        DictionaryEntry entry = entryRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Dictionary entry not found: " + id));
        Map<String, KanjiEntry> kanjiMap = loadKanjiMap(List.of(entry));
        return mapToWordDetail(entry, PosCategory.ALL, kanjiMap);
    }

    private WordDetailDto getWordDetailFromCache(Long id) {
        if (cacheManager == null) {
            return null;
        }
        try {
            Cache cache = cacheManager.getCache(CacheConfig.WORD_DETAIL);
            return cache != null ? cache.get(id, WordDetailDto.class) : null;
        } catch (RuntimeException ex) {
            log.warn("Failed to read wordDetail cache for id {}: {}", id, ex.getMessage());
            return null;
        }
    }

    private void putWordDetailInCache(Long id, WordDetailDto value) {
        if (cacheManager == null || value == null) {
            return;
        }
        try {
            Cache cache = cacheManager.getCache(CacheConfig.WORD_DETAIL);
            if (cache != null) {
                cache.put(id, value);
            }
        } catch (RuntimeException ex) {
            log.warn("Failed to write wordDetail cache for id {}: {}", id, ex.getMessage());
        }
    }

    private KanjiBreakdownDto getKanjiDetailFromCache(String character) {
        if (cacheManager == null || character == null) {
            return null;
        }
        String trimmed = character.trim();
        if (trimmed.isEmpty()) {
            return null;
        }
        String key = trimmed.substring(0, 1);
        try {
            Cache cache = cacheManager.getCache(CacheConfig.KANJI_DETAIL);
            return cache != null ? cache.get(key, KanjiBreakdownDto.class) : null;
        } catch (RuntimeException ex) {
            log.warn("Failed to read kanjiDetail cache for '{}': {}", key, ex.getMessage());
            return null;
        }
    }

    private WordDetailDto rehydratePendingKanjiIfNeeded(Long id, WordDetailDto cached) {
        List<KanjiBreakdownDto> breakdown = cached.getKanjiBreakdown();
        if (!hasPendingKanji(breakdown)) {
            return cached;
        }

        boolean updated = false;
        List<KanjiBreakdownDto> nextBreakdown = new ArrayList<>(breakdown.size());
        for (KanjiBreakdownDto item : breakdown) {
            if (item != null && item.isPendingEnrichment()) {
                KanjiBreakdownDto resolved = getKanjiDetailFromCache(item.getCharacter());
                if (isResolvedKanji(resolved)) {
                    nextBreakdown.add(resolved);
                    updated = true;
                    continue;
                }
            }
            nextBreakdown.add(item);
        }

        if (!updated) {
            return cached;
        }

        String updatedHanViet = buildHanVietFromBreakdown(cached.getKanji(), nextBreakdown);
        WordDetailDto refreshed = cached.toBuilder()
                .hanViet(updatedHanViet)
                .kanjiBreakdown(nextBreakdown)
                .build();
        putWordDetailInCache(id, refreshed);
        log.debug("Rehydrated pending kanji metadata in wordDetail cache for id {}", id);
        return refreshed;
    }

    private boolean hasPendingKanji(List<KanjiBreakdownDto> breakdown) {
        if (breakdown == null || breakdown.isEmpty()) {
            return false;
        }
        for (KanjiBreakdownDto item : breakdown) {
            if (item != null && item.isPendingEnrichment()) {
                return true;
            }
        }
        return false;
    }

    private boolean isResolvedKanji(KanjiBreakdownDto dto) {
        return dto != null && !dto.isPendingEnrichment() && dto.getStrokeCount() != null;
    }

    @Override
    @Transactional(readOnly = true)
    @Cacheable(
            cacheNames = CacheConfig.WORD_SUGGEST,
            key = "#query.trim().toLowerCase()",
            condition = "#query != null && !#query.trim().isEmpty()"
    )
    public List<SuggestionDto> getSuggestions(String query) {
        String cleanQuery = (query != null) ? query.trim() : "";
        if (cleanQuery.isEmpty()) {
            return Collections.emptyList();
        }
        return searchBackend.getSuggestions(cleanQuery, DEFAULT_SUGGESTION_LIMIT);
    }

    @Override
    @Transactional(readOnly = true)
    public KanjiPageDto searchKanji(String query, String jlpt, int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = size <= 0 ? DEFAULT_KANJI_PAGE_SIZE : Math.min(size, MAX_KANJI_PAGE_SIZE);
        String cleanQuery = (query != null && !query.trim().isEmpty()) ? query.trim() : null;
        String cleanJlpt = normalizeKanjiJlptFilter(jlpt);

        Page<KanjiEntry> result = kanjiEntryRepository.searchKanjiEntries(
                cleanQuery,
                cleanJlpt,
                PageRequest.of(safePage, safeSize));

        List<KanjiBreakdownDto> items = result.getContent().stream()
                .map(this::mapKanjiToDto)
                .toList();

        return KanjiPageDto.builder()
                .items(items)
                .page(result.getNumber())
                .size(result.getSize())
                .totalItems(result.getTotalElements())
                .totalPages(result.getTotalPages())
                .build();
    }

    @Override
    @Cacheable(
            cacheNames = CacheConfig.KANJI_DETAIL,
            key = "#character.trim().substring(0, 1)",
            condition = "#character != null && !#character.trim().isEmpty()",
            unless = "#result == null || #result.strokeCount == null"
    )
    public KanjiBreakdownDto getKanjiDetail(String character) {
        return resolveKanjiDetail(character);
    }

    private KanjiBreakdownDto resolveKanjiDetail(String character) {
        if (character == null || character.trim().isEmpty()) {
            throw new BadRequestException("Vui lòng nhập một chữ Hán (Kanji) hợp lệ");
        }
        String ch = character.trim().substring(0, 1);
        if (!isKanji(ch.charAt(0))) {
            throw new BadRequestException("Ký tự '" + ch + "' không phải chữ Hán (Kanji)");
        }

        Optional<KanjiEntry> opt = kanjiEntryRepository.findByCharacterText(ch);
        if (opt.isPresent()) {
            return mapKanjiToDto(opt.get());
        }

        return fetchExternalOrDefaultKanji(ch);
    }

    private KanjiBreakdownDto fetchExternalOrDefaultKanji(String ch) {
        if (kanjiExternalApiService != null) {
            Optional<KanjiEntry> externalOpt = kanjiExternalApiService.fetchAndCacheKanji(ch);
            if (externalOpt.isPresent()) {
                return mapKanjiToDto(externalOpt.get());
            }
        }

        return KanjiBreakdownDto.builder()
                .character(ch)
                .strokeCount(null)
                .jlptLevel("Hán tự")
                .hanViet("")
                .onReadings("-")
                .kunReadings("-")
                .meaning("Chữ Hán trong hệ thống chữ viết tiếng Nhật.")
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    @Cacheable(cacheNames = CacheConfig.TRENDING_KANJI, key = "'default'")
    public List<KanjiBreakdownDto> getTrendingKanji() {
        List<KanjiEntry> trending = kanjiEntryRepository.findTopTrendingKanji(PageRequest.of(0, 4));
        if (trending.isEmpty()) {
            return new ArrayList<>(List.of(
                    buildPendingKanjiPlaceholder("桜"),
                    buildPendingKanjiPlaceholder("雨"),
                    buildPendingKanjiPlaceholder("木"),
                    buildPendingKanjiPlaceholder("日")));
        }
        return trending.stream().map(this::mapKanjiToDto).collect(Collectors.toCollection(ArrayList::new));
    }

    private KanjiBreakdownDto mapKanjiToDto(KanjiEntry k) {
        String normalizedHanViet = normalizeHanViet(k.getHanViet());
        return KanjiBreakdownDto.builder()
                .id(k.getId())
                .character(k.getCharacterText())
                .strokeCount(k.getStrokeCount())
                .jlptLevel(k.getJlptLevel() != null ? "Cấp độ " + k.getJlptLevel() : "Thường dùng")
                .hanViet(normalizedHanViet)
                .onReadings(k.getOnReadings() != null ? k.getOnReadings() : "-")
                .kunReadings(k.getKunReadings() != null ? k.getKunReadings() : "-")
                .meaning(k.getMeaning())
                .radicals(k.getRadicals())
                .pendingEnrichment(false)
                .externalSynced(normalizedHanViet.isEmpty())
                .build();
    }

    private KanjiBreakdownDto buildPendingKanjiPlaceholder(String ch) {
        return KanjiBreakdownDto.builder()
                .character(ch)
                .strokeCount(null)
                .jlptLevel("Chưa đồng bộ")
                .hanViet("")
                .onReadings("-")
                .kunReadings("-")
                .meaning("")
                .pendingEnrichment(true)
                .externalSynced(false)
                .build();
    }

    private String normalizeHanViet(String rawHanViet) {
        if (rawHanViet == null || rawHanViet.isBlank()) {
            return "";
        }
        String trimmed = rawHanViet.trim();
        if (trimmed.startsWith(LEGACY_FAKE_HAN_VIET_PREFIX)) {
            return "";
        }
        return trimmed;
    }

    private String normalizeKanjiJlptFilter(String jlpt) {
        if (jlpt == null || jlpt.trim().isEmpty() || "all".equalsIgnoreCase(jlpt.trim())) {
            return null;
        }
        String trimmed = jlpt.trim();
        if ("other".equalsIgnoreCase(trimmed) || "Ngoài JLPT".equalsIgnoreCase(trimmed)) {
            return "Ngoài JLPT";
        }
        String upper = trimmed.toUpperCase(Locale.ROOT);
        if (JLPT_LEVEL_MAP.containsKey(upper)) {
            return upper;
        }
        return trimmed;
    }

    private WordSummaryDto mapToWordSummary(
            DictionaryEntry entry,
            PosCategory targetCategory,
            Map<String, KanjiEntry> kanjiMap) {
        String kanji = extractPrimaryKanji(entry);
        DictionaryReading primaryReading = extractPrimaryReading(entry);
        String hiragana = primaryReading != null ? primaryReading.getReading() : "";
        String romaji = primaryReading != null ? primaryReading.getRomaji() : "";

        List<WordSenseDto> senseDtos = mapSenses(entry.getSenses());
        WordSenseDto primarySense = resolvePrimarySense(senseDtos, targetCategory);
        String primaryMeaning = resolvePrimaryMeaning(senseDtos, primarySense);
        String pos = primarySense != null ? primarySense.getPartOfSpeech() : "";
        String jlptStr = entry.getJlptLevel() != null ? "N" + entry.getJlptLevel() : "N/A";

        return WordSummaryDto.builder()
                .id(entry.getId())
                .kanji(kanji)
                .hiragana(hiragana)
                .romaji(romaji)
                .hanViet(buildHanVietString(kanji, kanjiMap))
                .pitchAccent(PitchAccentFormatter.format(primaryReading))
                .jlptLevel(jlptStr)
                .partOfSpeech(pos)
                .primaryMeaning(primaryMeaning)
                .senseCount(senseDtos.size())
                .furiganaSegments(JapaneseFuriganaBuilder.build(kanji, hiragana))
                .build();
    }

    private WordDetailDto mapToWordDetail(
            DictionaryEntry entry,
            PosCategory targetCategory,
            Map<String, KanjiEntry> kanjiMap) {
        String kanji = extractPrimaryKanji(entry);
        DictionaryReading primaryReading = extractPrimaryReading(entry);
        String hiragana = primaryReading != null ? primaryReading.getReading() : "";
        String romaji = primaryReading != null ? primaryReading.getRomaji() : "";

        List<WordSenseDto> senseDtos = mapSenses(entry.getSenses());
        WordSenseDto primarySense = resolvePrimarySense(senseDtos, targetCategory);
        String primaryMeaning = resolvePrimaryMeaning(senseDtos, primarySense);
        String detailedMeaning = resolveDetailedMeaning(primarySense, primaryMeaning);
        String pos = primarySense != null ? primarySense.getPartOfSpeech() : "";

        String jlptStr = entry.getJlptLevel() != null ? "N" + entry.getJlptLevel() : "N/A";
        String hanViet = buildHanVietString(kanji, kanjiMap);

        List<KanjiBreakdownDto> kanjiList = extractKanjiBreakdown(kanji, kanjiMap);
        List<ExampleSentenceDto> exampleDtos = mapExamples(entry.getExamples());
        List<FuriganaSegmentDto> segments = JapaneseFuriganaBuilder.build(kanji, hiragana);

        return WordDetailDto.builder()
                .id(entry.getId())
                .kanji(kanji)
                .hiragana(hiragana)
                .romaji(romaji)
                .hanViet(hanViet)
                .pitchAccent(PitchAccentFormatter.format(primaryReading))
                .jlptLevel(jlptStr)
                .partOfSpeech(pos)
                .primaryMeaning(primaryMeaning)
                .detailedMeaning(detailedMeaning)
                .forms(mapForms(entry.getForms()))
                .readings(mapReadings(entry.getReadings()))
                .senses(senseDtos)
                .furiganaSegments(segments)
                .kanjiBreakdown(kanjiList)
                .examples(exampleDtos)
                .synonyms(mapSynonyms(entry.getSynonyms()))
                .build();
    }

    private List<WordFormDto> mapForms(List<DictionaryForm> forms) {
        if (forms == null || forms.isEmpty()) {
            return Collections.emptyList();
        }
        Map<String, WordFormDto> deduplicated = new LinkedHashMap<>();
        forms.stream()
                .sorted(Comparator.comparing((DictionaryForm f) -> !Boolean.TRUE.equals(f.getIsPrimary())))
                .forEach(form -> addFormIfValid(deduplicated, form));
        return new ArrayList<>(deduplicated.values());
    }

    private void addFormIfValid(Map<String, WordFormDto> target, DictionaryForm form) {
        if (form == null || form.getWrittenForm() == null || form.getWrittenForm().isBlank()) {
            return;
        }
        String written = form.getWrittenForm().trim();
        target.putIfAbsent(written, WordFormDto.builder()
                .writtenForm(written)
                .formType(form.getFormType() != null ? form.getFormType() : "OTHER")
                .primary(Boolean.TRUE.equals(form.getIsPrimary()))
                .build());
    }

    private List<WordReadingDto> mapReadings(List<DictionaryReading> readings) {
        if (readings == null || readings.isEmpty()) {
            return Collections.emptyList();
        }
        Map<String, WordReadingDto> deduplicated = new LinkedHashMap<>();
        readings.stream()
                .sorted(Comparator.comparing((DictionaryReading r) -> !Boolean.TRUE.equals(r.getIsPrimary())))
                .forEach(reading -> addReadingIfValid(deduplicated, reading));
        return new ArrayList<>(deduplicated.values());
    }

    private void addReadingIfValid(Map<String, WordReadingDto> target, DictionaryReading reading) {
        if (reading == null || reading.getReading() == null || reading.getReading().isBlank()) {
            return;
        }
        String cleanReading = reading.getReading().trim();
        target.putIfAbsent(cleanReading, WordReadingDto.builder()
                .reading(cleanReading)
                .romaji(reading.getRomaji() != null ? reading.getRomaji().trim() : "")
                .pitchAccent(PitchAccentFormatter.format(reading))
                .primary(Boolean.TRUE.equals(reading.getIsPrimary()))
                .build());
    }

    private String extractPrimaryKanji(DictionaryEntry entry) {
        return entry.getForms().stream()
                .filter(DictionaryForm::getIsPrimary)
                .map(DictionaryForm::getWrittenForm)
                .findFirst()
                .orElse(entry.getForms().isEmpty() ? "" : entry.getForms().get(0).getWrittenForm());
    }

    private DictionaryReading extractPrimaryReading(DictionaryEntry entry) {
        return entry.getReadings().stream()
                .filter(DictionaryReading::getIsPrimary)
                .findFirst()
                .orElse(entry.getReadings().isEmpty() ? null : entry.getReadings().get(0));
    }

    private List<WordSenseDto> mapSenses(List<DictionarySense> senses) {
        if (senses == null) {
            return Collections.emptyList();
        }
        List<WordSenseDto> dtos = new ArrayList<>();
        for (int i = 0; i < senses.size(); i++) {
            dtos.add(mapSingleSense(senses.get(i), i + 1));
        }
        return dtos;
    }

    private WordSenseDto mapSingleSense(DictionarySense sense, int defaultOrder) {
        String pos = sense.getPartOfSpeech() != null ? sense.getPartOfSpeech() : "";
        List<String> posCategories = sense.getPosCategories() != null
                ? sense.getPosCategories().stream()
                        .filter(PosCategory::isStorable)
                        .map(Enum::name)
                        .collect(Collectors.toCollection(ArrayList::new))
                : Collections.emptyList();
        List<String> viGlosses = extractGlossesByLanguage(sense, "vi");
        List<String> enGlosses = extractGlossesByLanguage(sense, "en");

        String meaning = resolveSenseMeaning(viGlosses, enGlosses, sense);
        String notes = sense.getNotes() != null ? sense.getNotes() : "";
        int order = sense.getSenseOrder() != null ? sense.getSenseOrder() : defaultOrder;

        return WordSenseDto.builder()
                .senseOrder(order)
                .partOfSpeech(pos)
                .posCategories(posCategories)
                .meaning(meaning)
                .detailedMeaning(notes)
                .glosses(viGlosses)
                .englishGlosses(enGlosses)
                .build();
    }

    private List<String> extractGlossesByLanguage(DictionarySense sense, String langCode) {
        return sense.getGlosses().stream()
                .filter(g -> langCode.equalsIgnoreCase(g.getLanguageCode()))
                .map(SenseGloss::getMeaning)
                .collect(Collectors.toCollection(ArrayList::new));
    }

    private String resolveSenseMeaning(List<String> viGlosses,
            List<String> enGlosses,
            DictionarySense sense) {
        if (!viGlosses.isEmpty()) {
            return String.join("; ", viGlosses);
        }
        if (!enGlosses.isEmpty()) {
            return String.join("; ", enGlosses);
        }
        if (!sense.getGlosses().isEmpty()) {
            return sense.getGlosses().get(0).getMeaning();
        }
        return "";
    }

    private WordSenseDto resolvePrimarySense(List<WordSenseDto> senses, PosCategory targetCategory) {
        if (senses == null || senses.isEmpty()) {
            return null;
        }
        if (targetCategory == null || targetCategory == PosCategory.ALL) {
            return senses.get(0);
        }
        WordSenseDto matched = findMatchingSense(senses, targetCategory);
        return matched != null ? matched : senses.get(0);
    }

    private WordSenseDto findMatchingSense(List<WordSenseDto> senses, PosCategory targetCategory) {
        WordSenseDto firstCategoryMatch = null;
        for (WordSenseDto s : senses) {
            if (matchesSenseCategory(s, targetCategory)) {
                if (hasNonBlankMeaning(s)) {
                    return s;
                }
                if (firstCategoryMatch == null) {
                    firstCategoryMatch = s;
                }
            }
        }
        return firstCategoryMatch;
    }

    private boolean hasNonBlankMeaning(WordSenseDto sense) {
        return sense != null && sense.getMeaning() != null && !sense.getMeaning().isBlank();
    }

    private String resolvePrimaryMeaning(List<WordSenseDto> senses, WordSenseDto primarySense) {
        if (hasNonBlankMeaning(primarySense)) {
            return primarySense.getMeaning();
        }
        return (senses == null || senses.isEmpty()) ? "" : senses.get(0).getMeaning();
    }

    private String resolveDetailedMeaning(WordSenseDto primarySense, String defaultMeaning) {
        if (primarySense == null) {
            return defaultMeaning;
        }
        String detailed = primarySense.getDetailedMeaning();
        return (detailed != null && !detailed.isEmpty()) ? detailed : defaultMeaning;
    }

    private boolean matchesSenseCategory(WordSenseDto sense, PosCategory targetCategory) {
        List<String> categories = sense.getPosCategories();
        if (categories != null && !categories.isEmpty()) {
            return categories.contains(targetCategory.name());
        }
        return targetCategory.matches(sense.getPartOfSpeech());
    }

    private List<ExampleSentenceDto> mapExamples(List<ExampleSentence> examples) {
        List<ExampleSentenceDto> dtos = new ArrayList<>();
        if (examples == null) {
            return dtos;
        }
        for (ExampleSentence ex : examples) {
            String trans = ex.getTranslations().stream()
                    .filter(t -> "vi".equalsIgnoreCase(t.getLanguageCode()))
                    .map(ExampleTranslation::getTranslatedText)
                    .findFirst()
                    .orElse(ex.getTranslations().isEmpty() ? "" : ex.getTranslations().get(0).getTranslatedText());

            dtos.add(ExampleSentenceDto.builder()
                    .id(ex.getId())
                    .japaneseText(ex.getJapaneseText())
                    .reading(ex.getReading())
                    .furiganaSegments(resolveExampleFurigana(ex.getJapaneseText()))
                    .translation(trans)
                    .build());
        }
        return dtos;
    }

    private List<FuriganaSegmentDto> resolveExampleFurigana(String japaneseText) {
        if (japaneseTextAnalyzer == null
                || japaneseText == null
                || !JapaneseKanaNormalizer.containsKanji(japaneseText)) {
            return Collections.emptyList();
        }
        return japaneseTextAnalyzer.extractSentenceFurigana(japaneseText);
    }

    private List<KanjiBreakdownDto> extractKanjiBreakdown(String text, Map<String, KanjiEntry> kanjiMap) {
        Set<String> kanjiChars = extractKanjiSet(text);
        if (kanjiChars.isEmpty()) {
            return Collections.emptyList();
        }

        List<KanjiBreakdownDto> list = new ArrayList<>(kanjiChars.size());
        for (String ch : kanjiChars) {
            KanjiEntry entry = kanjiMap.get(ch);
            if (entry != null) {
                list.add(mapKanjiToDto(entry));
            } else {
                list.add(buildPendingKanjiPlaceholder(ch));
            }
        }
        return list;
    }

    private boolean isKanji(char c) {
        Character.UnicodeBlock block = Character.UnicodeBlock.of(c);
        return block == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS
                || block == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A;
    }

    private Set<String> extractKanjiSet(String text) {
        if (text == null || text.isEmpty()) {
            return Collections.emptySet();
        }
        Set<String> kanjiChars = new LinkedHashSet<>();
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (isKanji(c)) {
                kanjiChars.add(String.valueOf(c));
            }
        }
        return kanjiChars;
    }

    private String buildHanVietString(String text, Map<String, KanjiEntry> map) {
        if (text == null || text.isEmpty() || map.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (isKanji(c)) {
                String hv = extractHanVietToken(map.get(String.valueOf(c)));
                if (!hv.isEmpty()) {
                    if (!sb.isEmpty()) {
                        sb.append(" ");
                    }
                    sb.append(hv);
                }
            }
        }
        return sb.toString();
    }

    private String buildHanVietFromBreakdown(String text, List<KanjiBreakdownDto> breakdown) {
        if (text == null || text.isEmpty() || breakdown == null || breakdown.isEmpty()) {
            return "";
        }
        Map<String, String> hanVietByChar = new LinkedHashMap<>();
        for (KanjiBreakdownDto item : breakdown) {
            if (item != null && item.getCharacter() != null) {
                hanVietByChar.putIfAbsent(item.getCharacter(), item.getHanViet());
            }
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (isKanji(c)) {
                String hv = extractHanVietToken(hanVietByChar.get(String.valueOf(c)));
                if (!hv.isEmpty()) {
                    if (!sb.isEmpty()) {
                        sb.append(" ");
                    }
                    sb.append(hv);
                }
            }
        }
        return sb.toString();
    }

    private String extractHanVietToken(KanjiEntry entry) {
        return entry == null ? "" : extractHanVietToken(entry.getHanViet());
    }

    private String extractHanVietToken(String rawHanViet) {
        String normalized = normalizeHanViet(rawHanViet);
        if (normalized.isEmpty()) {
            return "";
        }
        String[] parts = normalized.split("[\\s,;]+");
        for (String part : parts) {
            if (!part.isEmpty()) {
                return part;
            }
        }
        return "";
    }

    private List<SynonymDto> mapSynonyms(List<DictionarySynonym> synonyms) {
        if (synonyms == null || synonyms.isEmpty()) {
            return Collections.emptyList();
        }
        List<SynonymDto> dtos = new ArrayList<>();
        for (DictionarySynonym syn : synonyms) {
            dtos.add(SynonymDto.builder()
                    .word(syn.getWord())
                    .reading(syn.getReading() != null ? syn.getReading() : "")
                    .meaning(syn.getMeaning())
                    .type(syn.getRelationType() != null ? syn.getRelationType() : "synonym")
                    .build());
        }
        return dtos;
    }

    private Byte parseJlptLevel(String jlpt) {
        if (jlpt == null || jlpt.equalsIgnoreCase("all")) {
            return null;
        }
        return JLPT_LEVEL_MAP.get(jlpt.toUpperCase(Locale.ROOT));
    }
}
