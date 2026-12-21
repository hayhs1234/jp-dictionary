package com.jpdictionary.shadowing.service;

import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import com.jpdictionary.translation.nlp.JapaneseTextAnalyzer;
import com.jpdictionary.translation.nlp.TokenDictionaryLinker;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class ShadowingAnalysisServiceTest {

    @Test
    void analyzesLinksTokensAndCachesBySegmentId() {
        JapaneseTextAnalyzer analyzer = Mockito.mock(JapaneseTextAnalyzer.class);
        TokenDictionaryLinker linker = Mockito.mock(TokenDictionaryLinker.class);
        ShadowingAnalysisService service = new ShadowingAnalysisService(analyzer, linker);

        TranslatedTokenDto token = TranslatedTokenDto.builder()
                .surface("は").reading("は").partOfSpeech("PARTICLE").particle(true).build();
        ParticleNoteDto note = ParticleNoteDto.builder()
                .particle("は").meaning("Đánh dấu chủ đề câu").build();

        when(analyzer.analyze("今日はいい天気。")).thenReturn(List.of(token));
        when(analyzer.extractKeyParticles(List.of(token))).thenReturn(List.of(note));

        ShadowingSegmentAnalysisDto first = service.analyzeSegment(10L, "今日はいい天気。");
        ShadowingSegmentAnalysisDto second = service.analyzeSegment(10L, "今日はいい天気。");

        assertThat(first.getSegmentId()).isEqualTo(10L);
        assertThat(first.getTokens()).hasSize(1);
        assertThat(first.getKeyParticles()).containsExactly(note);
        assertThat(second).isSameAs(first);
        verify(analyzer, times(1)).analyze("今日はいい天気。");
        verify(linker, times(1)).linkTokens(List.of(token));
    }
}

