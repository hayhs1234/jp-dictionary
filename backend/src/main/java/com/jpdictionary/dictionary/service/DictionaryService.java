package com.jpdictionary.dictionary.service;

import com.jpdictionary.dictionary.dto.KanjiBreakdownDto;
import com.jpdictionary.dictionary.dto.KanjiPageDto;
import com.jpdictionary.dictionary.dto.SuggestionDto;
import com.jpdictionary.dictionary.dto.WordDetailDto;
import com.jpdictionary.dictionary.dto.WordPageDto;

import java.util.List;

public interface DictionaryService {

    WordPageDto search(String query, String jlpt, String type, int page, int size);

    WordDetailDto getWordDetail(Long id);

    List<SuggestionDto> getSuggestions(String query);

    KanjiPageDto searchKanji(String query, String jlpt, int page, int size);

    KanjiBreakdownDto getKanjiDetail(String character);

    List<KanjiBreakdownDto> getTrendingKanji();
}

