package com.jpdictionary.translation.controller;

import com.jpdictionary.common.exception.GlobalExceptionHandler;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
import com.jpdictionary.translation.provider.TranslationProviderException;
import com.jpdictionary.translation.service.TranslationService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import java.util.List;
import java.util.Map;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@ExtendWith(MockitoExtension.class)
class TranslationControllerTest {

    private MockMvc mockMvc;

    @Mock
    private TranslationService translationService;

    @BeforeEach
    void setUp() {
        TranslationController controller = new TranslationController(translationService);
        mockMvc = MockMvcBuilders.standaloneSetup(controller)
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    void shouldReturnTranslatedResponse() throws Exception {
        when(translationService.translate(any(TranslateRequestDto.class)))
                .thenReturn(TranslateResponseDto.builder()
                        .sourceLang("ja")
                        .targetLang("vi")
                        .provider("google-free")
                        .translatedText("Xin chào")
                        .sentences(List.of())
                        .keyParticles(List.of())
                        .build());

        mockMvc.perform(post("/translate")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"text\":\"こんにちは\",\"sourceLang\":\"ja\",\"targetLang\":\"vi\"}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.translatedText").value("Xin chào"))
                .andExpect(jsonPath("$.data.provider").value("google-free"));
    }

    @Test
    void shouldReturnBadRequestWhenTextIsBlank() throws Exception {
        mockMvc.perform(post("/translate")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"text\":\"   \",\"sourceLang\":\"ja\",\"targetLang\":\"vi\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void shouldReturnServiceUnavailableWhenProviderFails() throws Exception {
        when(translationService.translate(any(TranslateRequestDto.class)))
                .thenThrow(new TranslationProviderException("Upstream unavailable"));

        mockMvc.perform(post("/translate")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"text\":\"こんにちは\",\"sourceLang\":\"ja\",\"targetLang\":\"vi\"}"))
                .andExpect(status().isServiceUnavailable())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").value("Upstream unavailable"));
    }

    @Test
    void shouldReturnTranslationStatus() throws Exception {
        when(translationService.getStatus())
                .thenReturn(Map.of("provider", "google-free", "rateLimited", false));

        mockMvc.perform(get("/translate/status"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.provider").value("google-free"));
    }
}

