package com.jpdictionary.dictionary.service.search;

import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.enums.PosCategory;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.service.deinflect.JapaneseDeinflector;
import com.jpdictionary.dictionary.service.util.JapaneseKanaNormalizer;
import com.jpdictionary.dictionary.service.util.VietnameseTextNormalizer;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Default MySQL-backed search strategy querying exact/deinflected B-Tree indexes
 * and the flattened dictionary_search_index table (FULLTEXT ngram + bitmask filters).
 */
@Component
@RequiredArgsConstructor
public class MySqlDictionarySearchBackend implements DictionarySearchBackend {

    private static final int MAX_SEARCH_WINDOW = 200;

    private record MeaningPatterns(
            String phraseWord,
            String asciiPhraseWord,
            String phrasePrefix,
            String token1Word,
            String token2Word
    ) {
    }

    private final DictionaryEntryRepository entryRepository;
    private final DictionarySearchIndexRepository searchIndexRepository;
    private final JapaneseDeinflector deinflector;

    @Override
    public SearchPageResult searchEntryIds(
            String query, Byte jlptLevel, PosCategory category, int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = Math.max(1, size);
        int offset = safePage * safeSize;
        String cleanQuery = (query != null) ? query.trim() : "";
        Integer posMask = toPosMask(category);
        if (cleanQuery.isEmpty()) {
            return searchFilterOnlyPage(jlptLevel, posMask, safeSize, offset);
        }

        List<Long> allIds = collectKeywordMatchIds(cleanQuery, jlptLevel, category, posMask, offset + safeSize);
        if (offset >= allIds.size()) {
            return new SearchPageResult(Collections.emptyList(), allIds.size());
        }
        int end = Math.min(offset + safeSize, allIds.size());
        return new SearchPageResult(new ArrayList<>(allIds.subList(offset, end)), allIds.size());
    }

    private SearchPageResult searchFilterOnlyPage(
            Byte jlptLevel, Integer posMask, int size, int offset) {
        long totalItems = searchIndexRepository.countIdsByFilters(jlptLevel, posMask);
        if (totalItems <= 0 || offset >= totalItems) {
            return new SearchPageResult(Collections.emptyList(), totalItems);
        }
        List<Long> filterIds = searchIndexRepository.findIdsByFilters(jlptLevel, posMask, size, offset);
        return new SearchPageResult(filterIds != null ? filterIds : Collections.emptyList(), totalItems);
    }

    private List<Long> collectKeywordMatchIds(
            String cleanQuery, Byte jlptLevel, PosCategory category, Integer posMask, int requestedEnd) {
        int limit = Math.min(Math.max(requestedEnd, MAX_SEARCH_WINDOW), MAX_SEARCH_WINDOW);
        String posName = toPosName(category);
        Set<Long> orderedIds = new LinkedHashSet<>();
        List<String> kanaVariants = JapaneseKanaNormalizer.buildKanaOnlyVariants(cleanQuery);
        boolean allowRomaji = VietnameseTextNormalizer.isPureAscii(cleanQuery);

        // Tier 1: Exact match via B-Tree on forms & readings (original first, then Kana variants)
        addIdsUpToLimit(
                orderedIds,
                entryRepository.findExactMatchIdsByTerms(List.of(cleanQuery), allowRomaji, jlptLevel, posName, limit),
                limit
        );
        if (orderedIds.size() < limit && !kanaVariants.isEmpty()) {
            addIdsUpToLimit(
                    orderedIds,
                    entryRepository.findExactMatchIdsByTerms(kanaVariants, false, jlptLevel, posName, limit),
                    limit
            );
        }

        // Tier 2: De-inflection batch lookup
        appendDeinflectedIds(orderedIds, cleanQuery, jlptLevel, posName, limit);

        // Tier 3: Prefix match on B-Tree form/reading/romaji indexes
        appendPrefixIds(orderedIds, cleanQuery, allowRomaji, kanaVariants, jlptLevel, posMask, limit);

        // Tier 3.5: Exact / whole-word Vietnamese gloss match (before ngram substring fallback)
        appendVietnameseMeaningIds(orderedIds, cleanQuery, allowRomaji, jlptLevel, posMask, limit);

        // Tier 4: FULLTEXT (ngram) for >= 2 chars or LIKE fallback for 1-char queries
        appendTier4Ids(orderedIds, cleanQuery, allowRomaji, kanaVariants, jlptLevel, posMask, limit);

        return new ArrayList<>(orderedIds);
    }

    private void appendPrefixIds(
            Set<Long> orderedIds,
            String cleanQuery,
            boolean allowRomaji,
            List<String> kanaVariants,
            Byte jlptLevel,
            Integer posMask,
            int limit
    ) {
        if (orderedIds.size() >= limit) {
            return;
        }
        String prefixPattern = escapeLikeWildcards(cleanQuery) + "%";
        addIdsUpToLimit(
                orderedIds,
                searchIndexRepository.findPrefixMatchIds(prefixPattern, allowRomaji, jlptLevel, posMask, limit),
                limit
        );
        for (String variant : kanaVariants) {
            if (orderedIds.size() >= limit) {
                return;
            }
            String variantPattern = escapeLikeWildcards(variant) + "%";
            addIdsUpToLimit(
                    orderedIds,
                    searchIndexRepository.findPrefixMatchIds(variantPattern, false, jlptLevel, posMask, limit),
                    limit
            );
        }
    }

    private void appendVietnameseMeaningIds(
            Set<Long> orderedIds,
            String cleanQuery,
            boolean allowAsciiMeaning,
            Byte jlptLevel,
            Integer posMask,
            int limit
    ) {
        if (orderedIds.size() >= limit || !isEligibleForVietnameseGlossTier(cleanQuery)) {
            return;
        }
        MeaningPatterns p = buildMeaningPatterns(cleanQuery);
        addIdsUpToLimit(
                orderedIds,
                searchIndexRepository.findVietnameseMeaningMatchIds(
                        p.phraseWord(), p.asciiPhraseWord(), p.phrasePrefix(),
                        p.token1Word(), p.token2Word(), allowAsciiMeaning, jlptLevel, posMask, limit),
                limit
        );
    }

    private void appendTier4Ids(
            Set<Long> orderedIds,
            String cleanQuery,
            boolean allowRomaji,
            List<String> kanaVariants,
            Byte jlptLevel,
            Integer posMask,
            int limit
    ) {
        if (orderedIds.size() >= limit) {
            return;
        }
        appendFulltextOrSingleCharIds(orderedIds, cleanQuery, allowRomaji, jlptLevel, posMask, limit);
        for (String variant : kanaVariants) {
            if (orderedIds.size() >= limit) {
                return;
            }
            appendFulltextOrSingleCharIds(orderedIds, variant, false, jlptLevel, posMask, limit);
        }
    }

    private Integer toPosMask(PosCategory category) {
        return (category != null && category != PosCategory.ALL) ? category.getBitMask() : null;
    }

    private String toPosName(PosCategory category) {
        return (category != null && category != PosCategory.ALL) ? category.name() : null;
    }

    private void appendDeinflectedIds(
            Set<Long> orderedIds, String cleanQuery, Byte jlptLevel, String posName, int limit) {
        if (orderedIds.size() >= limit || deinflector == null) {
            return;
        }
        List<String> deinflectedRoots = deinflector.deinflect(cleanQuery);
        if (!deinflectedRoots.isEmpty()) {
            addIdsUpToLimit(
                    orderedIds,
                    entryRepository.findExactMatchIdsByTerms(deinflectedRoots, false, jlptLevel, posName, limit),
                    limit
            );
        }
    }

    @Override
    public List<SuggestionDto> getSuggestions(String query, int limit) {
        String cleanQuery = (query != null) ? query.trim() : "";
        if (cleanQuery.isEmpty()) {
            return Collections.emptyList();
        }

        Map<Long, SuggestionDto> ordered = new LinkedHashMap<>();
        List<String> kanaVariants = JapaneseKanaNormalizer.buildKanaOnlyVariants(cleanQuery);
        boolean allowRomaji = VietnameseTextNormalizer.isPureAscii(cleanQuery);

        appendPrefixSuggestions(ordered, cleanQuery, allowRomaji, kanaVariants, limit);
        appendVietnameseMeaningSuggestions(ordered, cleanQuery, allowRomaji, limit);
        appendTier4Suggestions(ordered, cleanQuery, allowRomaji, kanaVariants, limit);

        return new ArrayList<>(ordered.values());
    }

    private void appendPrefixSuggestions(
            Map<Long, SuggestionDto> ordered,
            String cleanQuery,
            boolean allowRomaji,
            List<String> kanaVariants,
            int limit
    ) {
        String prefixPattern = escapeLikeWildcards(cleanQuery) + "%";
        addSuggestionRowsUpToLimit(
                ordered,
                searchIndexRepository.findSuggestionRowsPrefix(prefixPattern, allowRomaji, limit),
                limit
        );
        for (String variant : kanaVariants) {
            if (ordered.size() >= limit) {
                return;
            }
            String variantPattern = escapeLikeWildcards(variant) + "%";
            addSuggestionRowsUpToLimit(
                    ordered,
                    searchIndexRepository.findSuggestionRowsPrefix(variantPattern, false, limit),
                    limit
            );
        }
    }

    private void appendVietnameseMeaningSuggestions(
            Map<Long, SuggestionDto> ordered,
            String cleanQuery,
            boolean allowAsciiMeaning,
            int limit
    ) {
        if (ordered.size() >= limit || !isEligibleForVietnameseGlossTier(cleanQuery)) {
            return;
        }
        MeaningPatterns p = buildMeaningPatterns(cleanQuery);
        addSuggestionRowsUpToLimit(
                ordered,
                searchIndexRepository.findSuggestionRowsVietnameseMeaning(
                        p.phraseWord(), p.asciiPhraseWord(), p.phrasePrefix(),
                        p.token1Word(), p.token2Word(), allowAsciiMeaning, limit),
                limit
        );
    }

    private void appendTier4Suggestions(
            Map<Long, SuggestionDto> ordered,
            String cleanQuery,
            boolean allowRomaji,
            List<String> kanaVariants,
            int limit
    ) {
        if (ordered.size() >= limit) {
            return;
        }
        appendFulltextOrSingleCharSuggestions(ordered, cleanQuery, allowRomaji, limit);
        for (String variant : kanaVariants) {
            if (ordered.size() >= limit) {
                return;
            }
            appendFulltextOrSingleCharSuggestions(ordered, variant, false, limit);
        }
    }

    private void appendFulltextOrSingleCharIds(
            Set<Long> orderedIds, String query, boolean allowRomaji, Byte jlpt, Integer posMask, int limit) {
        int cpLen = VietnameseTextNormalizer.codePointLength(query);
        String viBooleanQuery = VietnameseTextNormalizer.toBooleanFulltextQuery(query);
        if (cpLen >= 2 && !viBooleanQuery.isEmpty()) {
            String jpBooleanQuery = buildJpBooleanQuery(query, viBooleanQuery);
            String effectiveAscii = buildEffectiveAsciiQuery(query, viBooleanQuery);
            String shortTokenPattern = buildShortTokenPattern(query);
            addIdsUpToLimit(
                    orderedIds,
                    searchIndexRepository.findFulltextMatchIds(
                            jpBooleanQuery, viBooleanQuery, effectiveAscii, shortTokenPattern,
                            allowRomaji, jlpt, posMask, limit),
                    limit
            );
            return;
        }

        appendSingleCharIds(orderedIds, query, jlpt, posMask, limit);
    }

    private void appendSingleCharIds(
            Set<Long> orderedIds, String query, Byte jlpt, Integer posMask, int limit) {
        String containsPattern = "%" + escapeLikeWildcards(query) + "%";
        if (VietnameseTextNormalizer.isSingleAsciiAlphanumeric(query)) {
            String prefixPattern = escapeLikeWildcards(query) + "%";
            addIdsUpToLimit(
                    orderedIds,
                    searchIndexRepository.findSingleCharRomajiIds(prefixPattern, containsPattern, jlpt, posMask, limit),
                    limit
            );
            return;
        }

        String jpContainsPattern = "%" + escapeLikeWildcards(JapaneseKanaNormalizer.toHiragana(query)) + "%";
        addIdsUpToLimit(
                orderedIds,
                searchIndexRepository.findSingleCharJpIds(jpContainsPattern, jlpt, posMask, limit),
                limit
        );
        if (orderedIds.size() < limit) {
            String asciiContainsPattern =
                    "%" + escapeLikeWildcards(VietnameseTextNormalizer.toAsciiFolded(query)) + "%";
            addIdsUpToLimit(
                    orderedIds,
                    searchIndexRepository.findSingleCharMeaningIds(
                            containsPattern, asciiContainsPattern, jlpt, posMask, limit),
                    limit
            );
        }
    }

    private void appendFulltextOrSingleCharSuggestions(
            Map<Long, SuggestionDto> ordered, String cleanQuery, boolean allowRomaji, int limit) {
        int cpLen = VietnameseTextNormalizer.codePointLength(cleanQuery);
        String viBooleanQuery = VietnameseTextNormalizer.toBooleanFulltextQuery(cleanQuery);
        if (cpLen >= 2 && !viBooleanQuery.isEmpty()) {
            String jpBooleanQuery = buildJpBooleanQuery(cleanQuery, viBooleanQuery);
            String effectiveAscii = buildEffectiveAsciiQuery(cleanQuery, viBooleanQuery);
            String shortTokenPattern = buildShortTokenPattern(cleanQuery);
            addSuggestionRowsUpToLimit(
                    ordered,
                    searchIndexRepository.findSuggestionRowsFulltext(
                            jpBooleanQuery, viBooleanQuery, effectiveAscii, shortTokenPattern, allowRomaji, limit),
                    limit
            );
            return;
        }

        appendSingleCharSuggestions(ordered, cleanQuery, limit);
    }

    private boolean isEligibleForVietnameseGlossTier(String query) {
        return VietnameseTextNormalizer.codePointLength(query) >= 2
                && !JapaneseKanaNormalizer.containsJapanese(query);
    }

    private MeaningPatterns buildMeaningPatterns(String cleanQuery) {
        String escapedPhrase = escapeLikeWildcards(cleanQuery);
        String phraseWord = "% " + escapedPhrase + " %";
        String asciiPhrase = escapeLikeWildcards(VietnameseTextNormalizer.toAsciiFolded(cleanQuery));
        String asciiPhraseWord = "% " + asciiPhrase + " %";
        String phrasePrefix = escapedPhrase + "%";

        List<String> tokens = VietnameseTextNormalizer.extractMeaningTokens(cleanQuery);
        String token1 = tokens.size() >= 2 ? "% " + escapeLikeWildcards(tokens.get(0)) + " %" : null;
        String token2 = tokens.size() >= 2 ? "% " + escapeLikeWildcards(tokens.get(1)) + " %" : null;
        return new MeaningPatterns(phraseWord, asciiPhraseWord, phrasePrefix, token1, token2);
    }

    private void appendSingleCharSuggestions(
            Map<Long, SuggestionDto> ordered, String cleanQuery, int limit) {
        String containsPattern = "%" + escapeLikeWildcards(cleanQuery) + "%";
        if (VietnameseTextNormalizer.isSingleAsciiAlphanumeric(cleanQuery)) {
            String prefixPattern = escapeLikeWildcards(cleanQuery) + "%";
            addSuggestionRowsUpToLimit(
                    ordered,
                    searchIndexRepository.findSuggestionRowsSingleCharRomaji(prefixPattern, containsPattern, limit),
                    limit
            );
            return;
        }

        String jpContainsPattern = "%" + escapeLikeWildcards(JapaneseKanaNormalizer.toHiragana(cleanQuery)) + "%";
        addSuggestionRowsUpToLimit(
                ordered,
                searchIndexRepository.findSuggestionRowsSingleCharJp(jpContainsPattern, limit),
                limit
        );
        if (ordered.size() < limit) {
            String asciiContainsPattern =
                    "%" + escapeLikeWildcards(VietnameseTextNormalizer.toAsciiFolded(cleanQuery)) + "%";
            addSuggestionRowsUpToLimit(
                    ordered,
                    searchIndexRepository.findSuggestionRowsSingleCharMeaning(
                            containsPattern, asciiContainsPattern, limit),
                    limit
            );
        }
    }

    private String buildJpBooleanQuery(String query, String fallbackQuery) {
        String hira = JapaneseKanaNormalizer.toHiragana(query);
        String jpQuery = VietnameseTextNormalizer.toBooleanFulltextQuery(hira);
        return jpQuery.isEmpty() ? fallbackQuery : jpQuery;
    }

    private String buildEffectiveAsciiQuery(String query, String fallbackQuery) {
        String asciiQuery = VietnameseTextNormalizer.toBooleanFulltextQuery(
                VietnameseTextNormalizer.toAsciiFolded(query));
        return asciiQuery.isEmpty() ? fallbackQuery : asciiQuery;
    }

    private String buildShortTokenPattern(String query) {
        List<String> singleTokens = VietnameseTextNormalizer.extractSingleCharTokens(query);
        if (singleTokens.isEmpty()) {
            return null;
        }
        return "%" + escapeLikeWildcards(singleTokens.get(0)) + "%";
    }

    private void addIdsUpToLimit(Set<Long> target, List<Long> candidates, int limit) {
        if (candidates == null || candidates.isEmpty() || target.size() >= limit) {
            return;
        }
        for (Long id : candidates) {
            if (id != null) {
                target.add(id);
                if (target.size() >= limit) {
                    return;
                }
            }
        }
    }

    private void addSuggestionRowsUpToLimit(
            Map<Long, SuggestionDto> target, List<Object[]> rows, int limit) {
        if (rows == null || rows.isEmpty() || target.size() >= limit) {
            return;
        }
        for (Object[] row : rows) {
            if (row != null && row[0] instanceof Number idNum) {
                long id = idNum.longValue();
                target.putIfAbsent(id, mapSuggestionRow(id, row));
                if (target.size() >= limit) {
                    return;
                }
            }
        }
    }

    private SuggestionDto mapSuggestionRow(Long id, Object[] row) {
        String form = row[1] != null ? row[1].toString() : "";
        String reading = row[2] != null ? row[2].toString() : null;
        String romaji = row[3] != null ? row[3].toString() : null;
        String meaning = row[4] != null ? row[4].toString() : null;
        String jlpt = (row.length > 5 && row[5] instanceof Number lvl) ? "N" + lvl.intValue() : null;

        return SuggestionDto.builder()
                .id(id)
                .term(form)
                .reading(reading)
                .romaji(romaji)
                .meaning(meaning)
                .jlpt(jlpt)
                .build();
    }

    private String escapeLikeWildcards(String input) {
        return input
                .replace("!", "!!")
                .replace("%", "!%")
                .replace("_", "!_");
    }
}

