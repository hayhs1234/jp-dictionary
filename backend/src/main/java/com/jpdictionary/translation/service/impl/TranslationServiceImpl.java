package com.jpdictionary.translation.service.impl;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.config.CacheConfig;
import com.jpdictionary.config.RateLimitProperties;
import com.jpdictionary.translation.config.TranslationProperties;
import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
import com.jpdictionary.translation.dto.TranslatedSentenceDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import com.jpdictionary.translation.nlp.TokenDictionaryLinker;
import com.jpdictionary.translation.provider.TranslationProvider;
import com.jpdictionary.translation.provider.TranslationProvider.AlignedPair;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import com.jpdictionary.translation.service.TranslationService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.Cache;
import org.springframework.cache.CacheManager;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class TranslationServiceImpl implements TranslationService {

    private static final int MAX_KEY_PARTICLES = 12;

    private final TranslationProvider translationProvider;
    private final JapaneseTextAnalyzer japaneseTextAnalyzer;
    private final TokenDictionaryLinker tokenDictionaryLinker;
    private final TranslationProperties properties;
    private final CacheManager cacheManager;
    private RateLimitProperties rateLimitProperties;

    @Autowired(required = false)
    public void setRateLimitProperties(RateLimitProperties rateLimitProperties) {
        this.rateLimitProperties = rateLimitProperties;
    }

    @Override
    @Transactional(readOnly = true)
    public TranslateResponseDto translate(TranslateRequestDto request) {
        String normalizedText = normalizeInput(request.getText());
        String sourceLang = request.getSourceLang().trim().toLowerCase();
        String targetLang = request.getTargetLang().trim().toLowerCase();
        String tone = normalizeTone(request.getTone());

        validateRequest(normalizedText, sourceLang, targetLang);

        String cacheKey = buildCacheKey(sourceLang, targetLang, tone, request.isIncludeAnalysis(), normalizedText);
        TranslateResponseDto cachedDto = getFromCache(cacheKey);
        if (cachedDto != null) {
            return copyAsCached(cachedDto);
        }

        ProviderTranslationResult rawResult = translationProvider.translate(
                normalizedText, sourceLang, targetLang, tone);

        TranslateResponseDto response = buildResponse(
                normalizedText, sourceLang, targetLang, tone, request.isIncludeAnalysis(), rawResult);
        putInCache(cacheKey, response);
        return response;
    }

    @Override
    public Map<String, Object> getStatus() {
        boolean rateLimited = rateLimitProperties != null && rateLimitProperties.isEnabled();
        return Map.of(
                "provider", translationProvider.getName(),
                "maxTextLength", properties.getMaxTextLength(),
                "supportedLanguages", List.of("ja", "vi"),
                "supportedTones", List.of("default"),
                "rateLimited", rateLimited
        );
    }

    private String normalizeInput(String text) {
        return text == null ? "" : text.replace("\r\n", "\n").replace('\r', '\n').trim();
    }

    private String normalizeTone(String tone) {
        if (tone == null || tone.isBlank()) {
            return "default";
        }
        return tone.trim().toLowerCase();
    }

    private void validateRequest(String text, String sourceLang, String targetLang) {
        if (text.isEmpty()) {
            throw new BadRequestException("Vui lòng nhập câu hoặc đoạn văn cần dịch.");
        }
        if (text.length() > properties.getMaxTextLength()) {
            throw new BadRequestException(
                    "Văn bản vượt quá giới hạn " + properties.getMaxTextLength() + " ký tự.");
        }
        if (sourceLang.equals(targetLang)) {
            throw new BadRequestException("Ngôn ngữ nguồn và ngôn ngữ đích phải khác nhau.");
        }
        if (!translationProvider.supports(sourceLang, targetLang)) {
            throw new BadRequestException("Chiều dịch " + sourceLang + " -> " + targetLang + " chưa được hỗ trợ.");
        }
    }

    private TranslateResponseDto buildResponse(
            String normalizedText,
            String sourceLang,
            String targetLang,
            String tone,
            boolean includeAnalysis,
            ProviderTranslationResult rawResult
    ) {
        boolean analyzeSource = "ja".equals(sourceLang);
        List<AlignedPair> alignedPairs = rawResult.sentences();
        List<TranslatedSentenceDto> sentences = new ArrayList<>(alignedPairs.size());
        List<TranslatedTokenDto> allTokens = new ArrayList<>();

        for (int i = 0; i < alignedPairs.size(); i++) {
            AlignedPair pair = alignedPairs.get(i);
            List<TranslatedTokenDto> tokens = includeAnalysis
                    ? japaneseTextAnalyzer.analyze(analyzeSource ? pair.sourceText() : pair.translatedText())
                    : List.of();
            allTokens.addAll(tokens);
            sentences.add(TranslatedSentenceDto.builder()
                    .index(i)
                    .sourceText(pair.sourceText())
                    .translatedText(pair.translatedText())
                    .tokens(tokens)
                    .build());
        }

        if (includeAnalysis && !allTokens.isEmpty()) {
            tokenDictionaryLinker.linkTokens(allTokens);
        }

        List<ParticleNoteDto> keyParticles = includeAnalysis
                ? limitParticles(japaneseTextAnalyzer.extractKeyParticles(allTokens))
                : List.of();

        return TranslateResponseDto.builder()
                .sourceLang(sourceLang)
                .targetLang(targetLang)
                .provider(translationProvider.getName())
                .tone(tone)
                .sourceText(normalizedText)
                .translatedText(rawResult.fullTranslatedText())
                .sentences(sentences)
                .keyParticles(keyParticles)
                .cached(false)
                .build();
    }

    private List<ParticleNoteDto> limitParticles(List<ParticleNoteDto> particles) {
        if (particles.size() <= MAX_KEY_PARTICLES) {
            return particles;
        }
        return particles.subList(0, MAX_KEY_PARTICLES);
    }

    private TranslateResponseDto getFromCache(String cacheKey) {
        Cache cache = cacheManager.getCache(CacheConfig.TRANSLATION_RESULT);
        if (cache == null) {
            return null;
        }
        return cache.get(cacheKey, TranslateResponseDto.class);
    }

    private void putInCache(String cacheKey, TranslateResponseDto response) {
        Cache cache = cacheManager.getCache(CacheConfig.TRANSLATION_RESULT);
        if (cache != null) {
            cache.put(cacheKey, response);
        }
    }

    private TranslateResponseDto copyAsCached(TranslateResponseDto original) {
        return TranslateResponseDto.builder()
                .sourceLang(original.getSourceLang())
                .targetLang(original.getTargetLang())
                .provider(original.getProvider())
                .tone(original.getTone())
                .sourceText(original.getSourceText())
                .translatedText(original.getTranslatedText())
                .sentences(original.getSentences())
                .keyParticles(original.getKeyParticles())
                .cached(true)
                .build();
    }

    private String buildCacheKey(
            String sourceLang,
            String targetLang,
            String tone,
            boolean includeAnalysis,
            String normalizedText
    ) {
        String raw = sourceLang + "|" + targetLang + "|" + tone + "|" + includeAnalysis + "|" + normalizedText;
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(raw.getBytes(StandardCharsets.UTF_8));
            return translationProvider.getName() + ":" + HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException ex) {
            return raw;
        }
    }
}
