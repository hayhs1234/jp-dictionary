package com.jpdictionary.dictionary.controller;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.GlobalExceptionHandler;
import com.jpdictionary.dictionary.dto.KanjiBreakdownDto;
import com.jpdictionary.dictionary.dto.KanjiPageDto;
import com.jpdictionary.dictionary.dto.WordPageDto;
import com.jpdictionary.dictionary.dto.WordSummaryDto;
import com.jpdictionary.dictionary.service.DictionaryService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.List;

import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@ExtendWith(MockitoExtension.class)
class DictionaryControllerTest {

    private MockMvc mockMvc;

    @Mock
    private DictionaryService dictionaryService;

    @BeforeEach
    void setUp() {
        DictionaryController controller = new DictionaryController(dictionaryService);
        mockMvc = MockMvcBuilders.standaloneSetup(controller)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    void shouldReturnPaginatedKanjiList() throws Exception {
        KanjiBreakdownDto item = KanjiBreakdownDto.builder()
                .id(1L)
                .character("木")
                .strokeCount(4)
                .jlptLevel("Cấp độ N5")
                .hanViet("MỘC (Cây)")
                .onReadings("モク, ボク")
                .kunReadings("き, こ-")
                .meaning("Cây cối, gỗ")
                .radicals("木")
                .build();

        when(dictionaryService.searchKanji("MỘC", "N5", 0, 24))
                .thenReturn(KanjiPageDto.builder()
                        .items(List.of(item))
                        .page(0)
                        .size(24)
                        .totalItems(1L)
                        .totalPages(1)
                        .build());

        mockMvc.perform(get("/dictionary/kanji")
                        .param("q", "MỘC")
                        .param("jlpt", "N5")
                        .param("page", "0")
                        .param("size", "24"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.items[0].id").value(1))
                .andExpect(jsonPath("$.data.items[0].character").value("木"))
                .andExpect(jsonPath("$.data.items[0].radicals").value("木"))
                .andExpect(jsonPath("$.data.totalItems").value(1));
    }

    @Test
    void shouldReturnKanjiDetailForSingleKanji() throws Exception {
        when(dictionaryService.getKanjiDetail("苺"))
                .thenReturn(KanjiBreakdownDto.builder()
                        .id(42L)
                        .character("苺")
                        .strokeCount(8)
                        .jlptLevel("Cấp độ Ngoài JLPT")
                        .hanViet("HÁN TỰ (苺)")
                        .onReadings("バイ, マイ")
                        .kunReadings("いちご")
                        .meaning("strawberry")
                        .radicals("")
                        .build());

        mockMvc.perform(get("/dictionary/kanji/苺"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.id").value(42))
                .andExpect(jsonPath("$.data.character").value("苺"))
                .andExpect(jsonPath("$.data.strokeCount").value(8));
    }

    @Test
    void shouldReturnBadRequestForInvalidKanjiCharacter() throws Exception {
        when(dictionaryService.getKanjiDetail("abc"))
                .thenThrow(new BadRequestException("Ký tự 'a' không phải chữ Hán (Kanji)"));

        mockMvc.perform(get("/dictionary/kanji/abc"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void shouldReturnPaginatedWordSearchResults() throws Exception {
        WordSummaryDto word = WordSummaryDto.builder()
                .id(1L)
                .kanji("食べる")
                .hiragana("たべる")
                .romaji("taberu")
                .jlptLevel("N5")
                .partOfSpeech("v1 (Động từ nhóm 2)")
                .primaryMeaning("ăn")
                .build();

        when(dictionaryService.search("食べ", "N5", "verb", 1, 10))
                .thenReturn(WordPageDto.builder()
                        .items(List.of(word))
                        .page(1)
                        .size(10)
                        .totalItems(11L)
                        .totalPages(2)
                        .build());

        mockMvc.perform(get("/dictionary/search")
                        .param("q", "食べ")
                        .param("jlpt", "N5")
                        .param("type", "verb")
                        .param("page", "1")
                        .param("size", "10"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.items[0].kanji").value("食べる"))
                .andExpect(jsonPath("$.data.page").value(1))
                .andExpect(jsonPath("$.data.size").value(10))
                .andExpect(jsonPath("$.data.totalItems").value(11))
                .andExpect(jsonPath("$.data.totalPages").value(2));
    }
}

