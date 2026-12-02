package com.jpdictionary.translation.nlp;

import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JapaneseTextAnalyzerTest {

    private final JapaneseTextAnalyzer analyzer = new JapaneseTextAnalyzer();

    @Test
    void shouldTokenizeJapaneseSentenceWithFuriganaAndLemma() {
        List<TranslatedTokenDto> tokens = analyzer.analyze("森を散策すると、木漏れ日が降り注ぐ。");

        assertFalse(tokens.isEmpty());

        TranslatedTokenDto mori = tokens.stream()
                .filter(t -> "森".equals(t.getSurface()))
                .findFirst()
                .orElseThrow();
        assertEquals("もり", mori.getReading());
        assertEquals("NOUN", mori.getPartOfSpeech());
        assertEquals("森", mori.getFurigana().get(0).getRuby());
        assertEquals("もり", mori.getFurigana().get(0).getRt());

        TranslatedTokenDto wo = tokens.stream()
                .filter(t -> "を".equals(t.getSurface()))
                .findFirst()
                .orElseThrow();
        assertTrue(wo.isParticle());
        assertEquals("PARTICLE", wo.getPartOfSpeech());
    }

    @Test
    void shouldExtractDeduplicatedKeyParticles() {
        List<TranslatedTokenDto> tokens = analyzer.analyze("森を歩くと、鳥が森を飛ぶ。");
        List<ParticleNoteDto> particles = analyzer.extractKeyParticles(tokens);

        long woCount = particles.stream().filter(p -> "を".equals(p.getParticle())).count();
        assertEquals(1, woCount);
        assertTrue(particles.stream().anyMatch(p -> "と".equals(p.getParticle())));
        assertTrue(particles.stream().anyMatch(p -> "が".equals(p.getParticle())));
    }

    @Test
    void shouldConvertKatakanaToHiragana() {
        assertEquals("こもれび", JapaneseTextAnalyzer.katakanaToHiragana("コモレビ"));
        assertEquals("さくら123", JapaneseTextAnalyzer.katakanaToHiragana("サクラ123"));
    }
}

