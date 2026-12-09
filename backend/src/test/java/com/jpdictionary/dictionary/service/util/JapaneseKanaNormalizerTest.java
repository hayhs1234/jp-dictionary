package com.jpdictionary.dictionary.service.util;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JapaneseKanaNormalizerTest {

    @Test
    @DisplayName("Converts Katakana to Hiragana while preserving choonpu, kanji, and ASCII")
    void testToHiragana() {
        assertEquals("", JapaneseKanaNormalizer.toHiragana(null));
        assertEquals("", JapaneseKanaNormalizer.toHiragana(""));
        assertEquals("たべる", JapaneseKanaNormalizer.toHiragana("タベル"));
        assertEquals("こーひー", JapaneseKanaNormalizer.toHiragana("コーヒー"));
        assertEquals("ゔぁいおりん", JapaneseKanaNormalizer.toHiragana("ヴァイオリン"));
        assertEquals("食べた", JapaneseKanaNormalizer.toHiragana("食ベタ"));
        assertEquals("abc123", JapaneseKanaNormalizer.toHiragana("abc123"));
    }

    @Test
    @DisplayName("Converts Hiragana to Katakana while preserving choonpu and ASCII")
    void testToKatakana() {
        assertEquals("", JapaneseKanaNormalizer.toKatakana(null));
        assertEquals("", JapaneseKanaNormalizer.toKatakana(""));
        assertEquals("スマホ", JapaneseKanaNormalizer.toKatakana("すまほ"));
        assertEquals("コーヒー", JapaneseKanaNormalizer.toKatakana("こーひー"));
        assertEquals("ヴァ", JapaneseKanaNormalizer.toKatakana("ゔぁ"));
        assertEquals("abc", JapaneseKanaNormalizer.toKatakana("abc"));
    }

    @Test
    @DisplayName("Detects Hiragana, Katakana, and Kanji accurately")
    void testCharacterDetectors() {
        assertTrue(JapaneseKanaNormalizer.containsKatakana("スマホ"));
        assertTrue(JapaneseKanaNormalizer.containsKatakana("食ベタ"));
        assertFalse(JapaneseKanaNormalizer.containsKatakana("たべる"));

        assertTrue(JapaneseKanaNormalizer.containsHiragana("たべる"));
        assertFalse(JapaneseKanaNormalizer.containsHiragana("スマホ"));

        assertTrue(JapaneseKanaNormalizer.containsKanji("食べる"));
        assertFalse(JapaneseKanaNormalizer.containsKanji("たべる"));
        assertFalse(JapaneseKanaNormalizer.containsKanji("コーヒー"));
    }

    @Test
    @DisplayName("Builds kana-only variants without emitting Katakana for Kanji+Hiragana words")
    void testBuildKanaOnlyVariants() {
        assertEquals(List.of(), JapaneseKanaNormalizer.buildKanaOnlyVariants(null));
        assertEquals(List.of(), JapaneseKanaNormalizer.buildKanaOnlyVariants("  "));
        assertEquals(List.of(), JapaneseKanaNormalizer.buildKanaOnlyVariants("taberu"));
        assertEquals(List.of(), JapaneseKanaNormalizer.buildKanaOnlyVariants("食べる"));
        assertEquals(List.of("たべる"), JapaneseKanaNormalizer.buildKanaOnlyVariants("タベル"));
        assertEquals(List.of("スマホ"), JapaneseKanaNormalizer.buildKanaOnlyVariants("すまほ"));
        assertEquals(List.of("食べた"), JapaneseKanaNormalizer.buildKanaOnlyVariants("食ベタ"));
        assertEquals(List.of("こーひー"), JapaneseKanaNormalizer.buildKanaOnlyVariants("コーヒー"));
    }
}

