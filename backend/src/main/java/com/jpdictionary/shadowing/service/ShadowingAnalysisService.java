package com.jpdictionary.shadowing.service;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import com.jpdictionary.translation.nlp.TokenDictionaryLinker;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ShadowingAnalysisService {

    private final JapaneseTextAnalyzer japaneseTextAnalyzer;
    private final TokenDictionaryLinker tokenDictionaryLinker;

    private final Cache<Long, ShadowingSegmentAnalysisDto> analysisCache = Caffeine.newBuilder()
            .expireAfterWrite(Duration.ofHours(6))
            .maximumSize(5_000)
            .build();

    public ShadowingSegmentAnalysisDto analyzeSegment(Long segmentId, String textJa) {
        return analysisCache.get(segmentId, id -> buildAnalysis(id, textJa));
    }

    public void evictSegment(Long segmentId) {
        analysisCache.invalidate(segmentId);
    }

    private ShadowingSegmentAnalysisDto buildAnalysis(Long segmentId, String textJa) {
        List<TranslatedTokenDto> tokens = japaneseTextAnalyzer.analyze(textJa);
        tokenDictionaryLinker.linkTokens(tokens);
        List<ParticleNoteDto> keyParticles = japaneseTextAnalyzer.extractKeyParticles(tokens);
        return ShadowingSegmentAnalysisDto.builder()
                .segmentId(segmentId)
                .textJa(textJa)
                .tokens(tokens)
                .keyParticles(keyParticles)
                .build();
    }
}

