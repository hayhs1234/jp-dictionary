package com.jpdictionary.dictionary.service.util;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class VietnameseTextNormalizerTest {

    @Test
    @DisplayName("Should fold Vietnamese diacritics and đ/Đ to lowercase ASCII")
    void testToAsciiFolded() {
        assertEquals("", VietnameseTextNormalizer.toAsciiFolded(null));
        assertEquals("", VietnameseTextNormalizer.toAsciiFolded("   "));
        assertEquals(
                "anh nang lot qua ke la; di lai dep",
                VietnameseTextNormalizer.toAsciiFolded("Ánh nắng lọt qua kẽ lá; đi lại Đẹp")
        );
        assertEquals("消しごむ", VietnameseTextNormalizer.toAsciiFolded("消しごむ"));
        assertEquals("がっこう ぱん", VietnameseTextNormalizer.toAsciiFolded("がっこう ぱん"));
    }

    @Test
    @DisplayName("Should build safe MySQL FULLTEXT boolean query and strip special operators")
    void testToBooleanFulltextQuery() {
        assertEquals("", VietnameseTextNormalizer.toBooleanFulltextQuery(null));
        assertEquals("", VietnameseTextNormalizer.toBooleanFulltextQuery("木"));
        assertEquals("", VietnameseTextNormalizer.toBooleanFulltextQuery("+++ --- ()"));
        assertEquals("+an +uong", VietnameseTextNormalizer.toBooleanFulltextQuery("an uong"));
        assertEquals("+từ +vựng", VietnameseTextNormalizer.toBooleanFulltextQuery("từ-vựng* (n)"));
        assertEquals("+tu +vung", VietnameseTextNormalizer.toBooleanFulltextQuery(
                VietnameseTextNormalizer.toAsciiFolded("từ-vựng* (n)")));
        assertEquals("+nghĩa", VietnameseTextNormalizer.toBooleanFulltextQuery("ý nghĩa"));
        assertEquals("+木漏れ日", VietnameseTextNormalizer.toBooleanFulltextQuery("木漏れ日"));
    }

    @Test
    @DisplayName("Should count Unicode code points accurately including surrogate pairs")
    void testCodePointLength() {
        assertEquals(0, VietnameseTextNormalizer.codePointLength(null));
        assertEquals(0, VietnameseTextNormalizer.codePointLength(""));
        assertEquals(1, VietnameseTextNormalizer.codePointLength("木"));
        assertEquals(1, VietnameseTextNormalizer.codePointLength("\uD842\uDFB7"));
        assertEquals(3, VietnameseTextNormalizer.codePointLength("木漏れ"));
    }

    @Test
    @DisplayName("Should detect single ASCII alphanumeric character queries")
    void testIsSingleAsciiAlphanumeric() {
        assertTrue(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("a"));
        assertTrue(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("Z"));
        assertTrue(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("5"));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("ô"));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("本"));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("あ"));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric("ab"));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric(" "));
        assertFalse(VietnameseTextNormalizer.isSingleAsciiAlphanumeric(null));
    }

    @Test
    @DisplayName("Should extract single-code-point tokens from multi-word queries")
    void testExtractSingleCharTokens() {
        assertEquals(List.of(), VietnameseTextNormalizer.extractSingleCharTokens(null));
        assertEquals(List.of(), VietnameseTextNormalizer.extractSingleCharTokens("ăn uống"));
        assertEquals(List.of("ô"), VietnameseTextNormalizer.extractSingleCharTokens("ô tô"));
        assertEquals(List.of("y"), VietnameseTextNormalizer.extractSingleCharTokens("y tế"));
        assertEquals(List.of("ở"), VietnameseTextNormalizer.extractSingleCharTokens("ở nhà"));
    }

    @Test
    @DisplayName("Should distinguish pure ASCII queries from Vietnamese diacritic queries")
    void testIsPureAsciiAndExtractMeaningTokens() {
        assertTrue(VietnameseTextNormalizer.isPureAscii("taberu"));
        assertTrue(VietnameseTextNormalizer.isPureAscii("anh nang"));
        assertFalse(VietnameseTextNormalizer.isPureAscii("ăn"));
        assertFalse(VietnameseTextNormalizer.isPureAscii("ăn uống"));
        assertFalse(VietnameseTextNormalizer.isPureAscii("食べる"));
        assertFalse(VietnameseTextNormalizer.isPureAscii(" "));
        assertFalse(VietnameseTextNormalizer.isPureAscii(null));

        assertEquals(List.of("ăn", "uống"), VietnameseTextNormalizer.extractMeaningTokens("ăn uống"));
        assertEquals(List.of("tô"), VietnameseTextNormalizer.extractMeaningTokens("ô tô"));
    }
}

