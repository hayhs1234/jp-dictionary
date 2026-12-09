package com.jpdictionary.dictionary.service.search;

import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.enums.PosCategory;

import java.util.List;

/**
 * Strategy interface for dictionary search and autocomplete backends
 * (e.g. MySQL flattened index vs Meilisearch).
 */
public interface DictionarySearchBackend {

    record SearchPageResult(List<Long> entryIds, long totalItems) {
    }

    SearchPageResult searchEntryIds(String query, Byte jlptLevel, PosCategory category, int page, int size);

    default List<Long> searchEntryIds(String query, Byte jlptLevel, PosCategory category, int limit) {
        return searchEntryIds(query, jlptLevel, category, 0, limit).entryIds();
    }

    List<SuggestionDto> getSuggestions(String query, int limit);
}
