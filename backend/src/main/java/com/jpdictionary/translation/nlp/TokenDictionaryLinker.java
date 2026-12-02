package com.jpdictionary.translation.nlp;

import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository.TermEntryProjection;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Component
@RequiredArgsConstructor
public class TokenDictionaryLinker {

    private static final Set<String> SKIPPED_POS = Set.of("PUNCTUATION", "PARTICLE", "AUXILIARY", "FILLER");

    private final DictionaryFormRepository dictionaryFormRepository;
    private final DictionaryEntryRepository dictionaryEntryRepository;

    public void linkTokens(List<TranslatedTokenDto> tokens) {
        if (tokens == null || tokens.isEmpty()) {
            return;
        }

        Set<String> lookupTerms = collectLookupTerms(tokens);
        if (lookupTerms.isEmpty()) {
            return;
        }

        Map<String, Long> termToEntryId = resolveTermMappings(lookupTerms);
        for (TranslatedTokenDto token : tokens) {
            Long entryId = findEntryIdForToken(token, termToEntryId);
            token.setDictionaryEntryId(entryId);
        }
    }

    private Set<String> collectLookupTerms(List<TranslatedTokenDto> tokens) {
        Set<String> terms = new LinkedHashSet<>();
        for (TranslatedTokenDto token : tokens) {
            if (SKIPPED_POS.contains(token.getPartOfSpeech())) {
                continue;
            }
            addIfPresent(terms, token.getLemma());
            addIfPresent(terms, token.getSurface());
            addIfPresent(terms, token.getReading());
        }
        return terms;
    }

    private void addIfPresent(Set<String> terms, String value) {
        if (value != null && !value.isBlank()) {
            terms.add(value.trim());
        }
    }

    private Map<String, Long> resolveTermMappings(Set<String> terms) {
        Map<String, Long> map = new HashMap<>();
        List<TermEntryProjection> writtenMappings = dictionaryFormRepository.findEntryMappingsByWrittenForms(terms);
        for (TermEntryProjection row : writtenMappings) {
            map.putIfAbsent(row.getTerm(), row.getEntryId());
        }

        Set<String> remaining = new LinkedHashSet<>();
        for (String term : terms) {
            if (!map.containsKey(term)) {
                remaining.add(term);
            }
        }
        if (!remaining.isEmpty()) {
            List<TermEntryProjection> readingMappings =
                    dictionaryEntryRepository.findEntryMappingsByReadings(remaining);
            for (TermEntryProjection row : readingMappings) {
                map.putIfAbsent(row.getTerm(), row.getEntryId());
            }
        }
        return map;
    }

    private Long findEntryIdForToken(TranslatedTokenDto token, Map<String, Long> termToEntryId) {
        if (SKIPPED_POS.contains(token.getPartOfSpeech())) {
            return null;
        }
        if (token.getLemma() != null && termToEntryId.containsKey(token.getLemma())) {
            return termToEntryId.get(token.getLemma());
        }
        if (token.getSurface() != null && termToEntryId.containsKey(token.getSurface())) {
            return termToEntryId.get(token.getSurface());
        }
        if (token.getReading() != null && termToEntryId.containsKey(token.getReading())) {
            return termToEntryId.get(token.getReading());
        }
        return null;
    }
}
