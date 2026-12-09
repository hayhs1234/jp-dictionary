package com.jpdictionary.dictionary.service.search;

import com.jpdictionary.config.MeilisearchProperties;
import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.enums.PosCategory;
import com.jpdictionary.dictionary.service.deinflect.JapaneseDeinflector;
import com.jpdictionary.dictionary.service.search.meilisearch.MeilisearchClient;
import com.jpdictionary.dictionary.service.search.meilisearch.MeilisearchSearchRequest;
import com.jpdictionary.dictionary.service.search.meilisearch.MeilisearchSearchResponse;
import com.jpdictionary.dictionary.service.util.JapaneseKanaNormalizer;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Meilisearch-backed search strategy supporting typo tolerance, Japanese tokenization,
 * multi-search deinflection, and transparent fallback to MySQL on errors.
 */
@Component
@Primary
@ConditionalOnProperty(name = "app.search.engine", havingValue = "meilisearch")
@RequiredArgsConstructor
@Slf4j
public class MeilisearchDictionarySearchBackend implements DictionarySearchBackend {

    private static final double HIGH_CONFIDENCE_SCORE = 0.85;
    private static final int MAX_DEINFLECT_QUERIES = 12;
    private static final int MAX_SEARCH_WINDOW = 200;
    private static final List<String> SUGGESTION_ATTRIBUTES = List.of(
            "id", "primaryForm", "primaryReading", "primaryRomaji", "primaryMeaning", "jlptLevel"
    );

    private final MeilisearchClient meilisearchClient;
    private final MeilisearchProperties properties;
    private final MySqlDictionarySearchBackend mySqlFallback;
    private final JapaneseDeinflector deinflector;

    @Override
    public SearchPageResult searchEntryIds(
            String query, Byte jlptLevel, PosCategory category, int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = Math.max(1, size);
        String cleanQuery = (query != null) ? query.trim() : "";
        try {
            return executeMeilisearchEntryIdSearch(cleanQuery, jlptLevel, category, safePage, safeSize);
        } catch (Exception ex) {
            if (properties.isFallbackOnError()) {
                log.warn("Meilisearch search failed for query '{}', falling back to MySQL: {}",
                        cleanQuery, ex.getMessage());
                return mySqlFallback.searchEntryIds(query, jlptLevel, category, safePage, safeSize);
            }
            throw ex;
        }
    }

    @Override
    public List<SuggestionDto> getSuggestions(String query, int limit) {
        String cleanQuery = (query != null) ? query.trim() : "";
        if (cleanQuery.isEmpty()) {
            return Collections.emptyList();
        }
        try {
            Map<Long, SuggestionDto> ordered = new LinkedHashMap<>();
            addSuggestionsForTerm(ordered, cleanQuery, limit);
            if (ordered.size() < limit) {
                for (String variant : JapaneseKanaNormalizer.buildKanaOnlyVariants(cleanQuery)) {
                    if (ordered.size() >= limit) {
                        break;
                    }
                    addSuggestionsForTerm(ordered, variant, limit - ordered.size());
                }
            }
            return new ArrayList<>(ordered.values());
        } catch (Exception ex) {
            if (properties.isFallbackOnError()) {
                log.warn("Meilisearch suggest failed for query '{}', falling back to MySQL: {}",
                        cleanQuery, ex.getMessage());
                return mySqlFallback.getSuggestions(query, limit);
            }
            throw ex;
        }
    }

    private SearchPageResult executeMeilisearchEntryIdSearch(
            String cleanQuery, Byte jlptLevel, PosCategory category, int page, int size) {
        String filter = buildFilterExpression(jlptLevel, category);
        int offset = page * size;
        if (cleanQuery.isEmpty()) {
            MeilisearchSearchRequest filterRequest = MeilisearchSearchRequest.builder()
                    .q("")
                    .filter(filter)
                    .sort(List.of("frequencyRank:asc", "jlptLevel:desc"))
                    .offset(offset)
                    .limit(size)
                    .attributesToRetrieve(List.of("id"))
                    .build();
            MeilisearchSearchResponse response = meilisearchClient.search(filterRequest);
            List<Long> ids = extractIds(response, size);
            return new SearchPageResult(ids, resolveTotalHits(response, offset + ids.size()));
        }

        List<String> expandedTerms = collectExpandedTerms(cleanQuery);
        if (expandedTerms.isEmpty()) {
            MeilisearchSearchRequest request = MeilisearchSearchRequest.builder()
                    .q(cleanQuery)
                    .filter(filter)
                    .offset(offset)
                    .limit(size)
                    .attributesToRetrieve(List.of("id"))
                    .showRankingScore(Boolean.TRUE)
                    .build();
            MeilisearchSearchResponse response = meilisearchClient.search(request);
            List<Long> ids = extractIds(response, size);
            return new SearchPageResult(ids, resolveTotalHits(response, offset + ids.size()));
        }

        int windowLimit = Math.min(Math.max(offset + size, MAX_SEARCH_WINDOW), MAX_SEARCH_WINDOW);
        List<MeilisearchSearchRequest> queries =
                buildMultiSearchQueries(cleanQuery, expandedTerms, filter, windowLimit);
        MeilisearchSearchResponse.MultiSearchResponse multiResponse = meilisearchClient.multiSearch(queries);
        List<Long> mergedIds = mergeMultiSearchIds(multiResponse, windowLimit);
        if (offset >= mergedIds.size()) {
            return new SearchPageResult(Collections.emptyList(), mergedIds.size());
        }
        int end = Math.min(offset + size, mergedIds.size());
        return new SearchPageResult(new ArrayList<>(mergedIds.subList(offset, end)), mergedIds.size());
    }

    private long resolveTotalHits(MeilisearchSearchResponse response, long fallback) {
        if (response == null) {
            return fallback;
        }
        if (response.getTotalHits() != null) {
            return response.getTotalHits();
        }
        if (response.getEstimatedTotalHits() != null) {
            return response.getEstimatedTotalHits();
        }
        return fallback;
    }

    private void addSuggestionsForTerm(Map<Long, SuggestionDto> ordered, String term, int limit) {
        MeilisearchSearchRequest request = MeilisearchSearchRequest.builder()
                .q(term)
                .limit(limit)
                .attributesToRetrieve(SUGGESTION_ATTRIBUTES)
                .build();
        MeilisearchSearchResponse response = meilisearchClient.search(request);
        for (SuggestionDto dto : mapHitsToSuggestions(response, limit)) {
            ordered.putIfAbsent(dto.getId(), dto);
        }
    }

    private List<String> collectExpandedTerms(String query) {
        Set<String> expanded = new LinkedHashSet<>(JapaneseKanaNormalizer.buildKanaOnlyVariants(query));
        if (deinflector != null) {
            List<String> roots = deinflector.deinflect(query);
            if (roots != null) {
                expanded.addAll(roots);
            }
        }
        expanded.remove(query);
        if (expanded.isEmpty()) {
            return List.of();
        }
        List<String> list = new ArrayList<>(expanded);
        return list.size() <= MAX_DEINFLECT_QUERIES ? list : list.subList(0, MAX_DEINFLECT_QUERIES);
    }

    private List<MeilisearchSearchRequest> buildMultiSearchQueries(
            String primaryQuery, List<String> roots, String filter, int limit) {
        List<MeilisearchSearchRequest> queries = new ArrayList<>(1 + roots.size());
        queries.add(MeilisearchSearchRequest.builder()
                .q(primaryQuery)
                .filter(filter)
                .limit(limit)
                .attributesToRetrieve(List.of("id"))
                .showRankingScore(Boolean.TRUE)
                .build());

        for (String root : roots) {
            queries.add(MeilisearchSearchRequest.builder()
                    .q(root)
                    .filter(filter)
                    .limit(limit)
                    .matchingStrategy("all")
                    .attributesToRetrieve(List.of("id"))
                    .showRankingScore(Boolean.TRUE)
                    .build());
        }
        return queries;
    }

    private List<Long> mergeMultiSearchIds(
            MeilisearchSearchResponse.MultiSearchResponse multiResponse, int limit) {
        if (multiResponse == null || multiResponse.getResults() == null || multiResponse.getResults().isEmpty()) {
            return Collections.emptyList();
        }
        List<MeilisearchSearchResponse> results = multiResponse.getResults();
        MeilisearchSearchResponse primary = results.get(0);
        Set<Long> orderedIds = new LinkedHashSet<>();

        // 1. High-confidence exact/prefix hits for the original query
        addHitsByScoreThreshold(orderedIds, primary, HIGH_CONFIDENCE_SCORE, true, limit);

        // 2. De-inflected dictionary root matches
        for (int i = 1; i < results.size() && orderedIds.size() < limit; i++) {
            addHitsByScoreThreshold(orderedIds, results.get(i), 0.0, true, limit);
        }

        // 3. Remaining lower-score hits (typos / meanings) for the original query
        addHitsByScoreThreshold(orderedIds, primary, HIGH_CONFIDENCE_SCORE, false, limit);

        return new ArrayList<>(orderedIds);
    }

    private void addHitsByScoreThreshold(
            Set<Long> target,
            MeilisearchSearchResponse response,
            double threshold,
            boolean atLeast,
            int limit
    ) {
        if (response == null || response.getHits() == null || target.size() >= limit) {
            return;
        }
        for (MeilisearchSearchResponse.Hit hit : response.getHits()) {
            if (isMatchingHit(hit, threshold, atLeast) && target.add(hit.getId()) && target.size() >= limit) {
                return;
            }
        }
    }

    private boolean isMatchingHit(MeilisearchSearchResponse.Hit hit, double threshold, boolean atLeast) {
        if (hit == null || hit.getId() == null) {
            return false;
        }
        double score = hit.getRankingScore() != null ? hit.getRankingScore() : 1.0;
        return atLeast ? (score >= threshold) : (score < threshold);
    }

    private List<Long> extractIds(MeilisearchSearchResponse response, int limit) {
        if (response == null || response.getHits() == null) {
            return Collections.emptyList();
        }
        Set<Long> ids = new LinkedHashSet<>();
        for (MeilisearchSearchResponse.Hit hit : response.getHits()) {
            if (hit != null && hit.getId() != null) {
                ids.add(hit.getId());
                if (ids.size() >= limit) {
                    break;
                }
            }
        }
        return new ArrayList<>(ids);
    }

    private List<SuggestionDto> mapHitsToSuggestions(MeilisearchSearchResponse response, int limit) {
        if (response == null || response.getHits() == null) {
            return Collections.emptyList();
        }
        List<SuggestionDto> suggestions = new ArrayList<>();
        for (MeilisearchSearchResponse.Hit hit : response.getHits()) {
            if (hit == null || hit.getId() == null) {
                continue;
            }
            suggestions.add(SuggestionDto.builder()
                    .id(hit.getId())
                    .term(hit.getPrimaryForm() != null ? hit.getPrimaryForm() : "")
                    .reading(hit.getPrimaryReading())
                    .romaji(hit.getPrimaryRomaji())
                    .meaning(hit.getPrimaryMeaning())
                    .jlpt(hit.getJlptLevel() != null ? "N" + hit.getJlptLevel() : null)
                    .build());
            if (suggestions.size() >= limit) {
                break;
            }
        }
        return suggestions;
    }

    private String buildFilterExpression(Byte jlptLevel, PosCategory category) {
        List<String> clauses = new ArrayList<>(2);
        if (jlptLevel != null) {
            clauses.add("jlptLevel = " + jlptLevel);
        }
        if (category != null && category != PosCategory.ALL) {
            clauses.add("posCategories = \"" + category.name() + "\"");
        }
        return clauses.isEmpty() ? null : String.join(" AND ", clauses);
    }
}

