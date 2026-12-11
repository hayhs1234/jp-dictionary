package com.jpdictionary.translation.service.impl;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.config.RateLimitProperties;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository.TermEntryProjection;
import com.jpdictionary.translation.config.TranslationProperties;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import com.jpdictionary.translation.nlp.TokenDictionaryLinker;
import com.jpdictionary.translation.provider.TranslationProvider;
import com.jpdictionary.translation.provider.TranslationProvider.AlignedPair;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.anyCollection;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class TranslationServiceImplTest {

    @Mock
    private TranslationProvider translationProvider;

    @Mock
    private DictionaryFormRepository dictionaryFormRepository;

    @Mock
    private DictionaryEntryRepository dictionaryEntryRepository;

    private TranslationServiceImpl service;

    @BeforeEach
    void setUp() {
        TranslationProperties properties = new TranslationProperties();
        properties.setMaxTextLength(5000);
        JapaneseTextAnalyzer analyzer = new JapaneseTextAnalyzer();
        TokenDictionaryLinker linker = new TokenDictionaryLinker(
                dictionaryFormRepository, dictionaryEntryRepository);
        ConcurrentMapCacheManager cacheManager = new ConcurrentMapCacheManager(CacheConfig.TRANSLATION_RESULT);
        service = new TranslationServiceImpl(
                translationProvider, analyzer, linker, properties, cacheManager);
    }

    @Test
    void shouldTranslateAnalyzeLinkDictionaryAndUseCache() {
        when(translationProvider.getName()).thenReturn("google-free");
        when(translationProvider.supports("ja", "vi")).thenReturn(true);
        when(translationProvider.translate("森を歩く。", "ja", "vi", "default"))
                .thenReturn(new ProviderTranslationResult(
                        "Đi bộ trong rừng.",
                        List.of(new AlignedPair("森を歩く。", "Đi bộ trong rừng."))
                ));

        TermEntryProjection moriMapping = new TermEntryProjection() {
            @Override
            public String getTerm() {
                return "森";
            }

            @Override
            public Long getEntryId() {
                return 101L;
            }
        };
        when(dictionaryFormRepository.findEntryMappingsByWrittenForms(anyCollection()))
                .thenReturn(List.of(moriMapping));
        when(dictionaryEntryRepository.findEntryMappingsByReadings(anyCollection()))
                .thenReturn(List.of());

        TranslateRequestDto request = TranslateRequestDto.builder()
                .text("森を歩く。")
                .sourceLang("ja")
                .targetLang("vi")
                .includeAnalysis(true)
                .build();

        TranslateResponseDto first = service.translate(request);
        assertFalse(first.isCached());
        assertEquals("Đi bộ trong rừng.", first.getTranslatedText());
        assertEquals(1, first.getSentences().size());
        assertNotNull(first.getKeyParticles());
        assertEquals(101L, first.getSentences().get(0).getTokens().get(0).getDictionaryEntryId());

        TranslateResponseDto second = service.translate(request);
        assertTrue(second.isCached());
        assertEquals("Đi bộ trong rừng.", second.getTranslatedText());
        verify(translationProvider, times(1)).translate("森を歩く。", "ja", "vi", "default");
    }

    @Test
    void shouldAnalyzeTranslatedJapaneseWhenTranslatingVietnameseToJapanese() {
        when(translationProvider.getName()).thenReturn("google-free");
        when(translationProvider.supports("vi", "ja")).thenReturn(true);
        when(translationProvider.translate("Tôi ăn cơm.", "vi", "ja", "default"))
                .thenReturn(new ProviderTranslationResult(
                        "私はご飯を食べます。",
                        List.of(new AlignedPair("Tôi ăn cơm.", "私はご飯を食べます。"))
                ));
        when(dictionaryFormRepository.findEntryMappingsByWrittenForms(anyCollection()))
                .thenReturn(List.of());
        when(dictionaryEntryRepository.findEntryMappingsByReadings(anyCollection()))
                .thenReturn(List.of());

        TranslateRequestDto request = TranslateRequestDto.builder()
                .text("Tôi ăn cơm.")
                .sourceLang("vi")
                .targetLang("ja")
                .includeAnalysis(true)
                .build();

        TranslateResponseDto response = service.translate(request);
        assertFalse(response.getSentences().get(0).getTokens().isEmpty());
        assertTrue(response.getKeyParticles().stream().anyMatch(p -> "は".equals(p.getParticle())));
    }

    @Test
    void shouldRejectSameSourceAndTargetLanguage() {
        TranslateRequestDto request = TranslateRequestDto.builder()
                .text("こんにちは")
                .sourceLang("ja")
                .targetLang("ja")
                .build();

        assertThrows(BadRequestException.class, () -> service.translate(request));
    }

    @Test
    void shouldReflectRateLimitStatusFromProperties() {
        when(translationProvider.getName()).thenReturn("google-free");
        assertEquals(false, service.getStatus().get("rateLimited"));

        RateLimitProperties rlProps = new RateLimitProperties();
        rlProps.setEnabled(true);
        service.setRateLimitProperties(rlProps);
        assertEquals(true, service.getStatus().get("rateLimited"));
    }
}

