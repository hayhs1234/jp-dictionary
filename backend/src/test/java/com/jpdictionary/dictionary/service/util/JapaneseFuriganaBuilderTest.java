package com.jpdictionary.dictionary.service.util;

import com.jpdictionary.dictionary.dto.FuriganaSegmentDto;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JapaneseFuriganaBuilderTest {

    @Test
    @DisplayName("Should return empty list when writtenForm is null or empty")
    void testEmptyWrittenForm() {
        assertTrue(JapaneseFuriganaBuilder.build(null, "たべる").isEmpty());
        assertTrue(JapaneseFuriganaBuilder.build("", "たべる").isEmpty());
    }

    @Test
    @DisplayName("Should handle trailing okurigana")
    void testSuffixOkurigana() {
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("食", "た"),
                        new FuriganaSegmentDto("べる", "")),
                JapaneseFuriganaBuilder.build("食べる", "たべる"));
    }

    @Test
    @DisplayName("Should handle prefix and suffix kana")
    void testPrefixAndSuffixKana() {
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("お", ""),
                        new FuriganaSegmentDto("父", "とう"),
                        new FuriganaSegmentDto("さん", "")),
                JapaneseFuriganaBuilder.build("お父さん", "おとうさん"));
    }

    @Test
    @DisplayName("Should handle infix kana in compound words")
    void testInfixKana() {
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("食", "た"),
                        new FuriganaSegmentDto("べ", ""),
                        new FuriganaSegmentDto("物", "もの")),
                JapaneseFuriganaBuilder.build("食べ物", "たべもの"));

        assertEquals(
                List.of(
                        new FuriganaSegmentDto("飲", "の"),
                        new FuriganaSegmentDto("み", ""),
                        new FuriganaSegmentDto("物", "もの")),
                JapaneseFuriganaBuilder.build("飲み物", "のみもの"));

        assertEquals(
                List.of(
                        new FuriganaSegmentDto("取", "と"),
                        new FuriganaSegmentDto("り", ""),
                        new FuriganaSegmentDto("直", "なお"),
                        new FuriganaSegmentDto("す", "")),
                JapaneseFuriganaBuilder.build("取り直す", "とりなおす"));

        assertEquals(
                List.of(
                        new FuriganaSegmentDto("見直", "みなお"),
                        new FuriganaSegmentDto("す", "")),
                JapaneseFuriganaBuilder.build("見直す", "みなおす"));
    }

    @Test
    @DisplayName("Should backtrack accurately when anchor kana repeats in reading")
    void testRepeatedAnchorKanaBacktracking() {
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("言", "い"),
                        new FuriganaSegmentDto("い", ""),
                        new FuriganaSegmentDto("換", "か"),
                        new FuriganaSegmentDto("える", "")),
                JapaneseFuriganaBuilder.build("言い換える", "いいかえる"));

        assertEquals(
                List.of(
                        new FuriganaSegmentDto("可愛", "かわい"),
                        new FuriganaSegmentDto("い", "")),
                JapaneseFuriganaBuilder.build("可愛い", "かわいい"));
    }

    @Test
    @DisplayName("Should match Katakana anchors against Hiragana readings while preserving Katakana ruby")
    void testMixedKanjiAndKatakana() {
        assertEquals(
                List.of(
                        new FuriganaSegmentDto("消", "け"),
                        new FuriganaSegmentDto("しゴム", "")),
                JapaneseFuriganaBuilder.build("消しゴム", "けしごむ"));

        assertEquals(
                List.of(
                        new FuriganaSegmentDto("缶", "かん"),
                        new FuriganaSegmentDto("ビール", "")),
                JapaneseFuriganaBuilder.build("缶ビール", "かんびーる"));
    }

    @Test
    @DisplayName("Should keep Kanji iteration mark '々' within Kanji runs")
    void testKanjiIterationMark() {
        assertEquals(
                List.of(new FuriganaSegmentDto("人々", "ひとびと")),
                JapaneseFuriganaBuilder.build("人々", "ひとびと"));
        assertEquals(
                List.of(new FuriganaSegmentDto("時々", "ときどき")),
                JapaneseFuriganaBuilder.build("時々", "ときどき"));
    }

    @Test
    @DisplayName("Should omit rt for Kana-only words and fallback cleanly for jukujikun")
    void testKanaOnlyAndJukujikunFallback() {
        assertEquals(
                List.of(new FuriganaSegmentDto("スマホ", "")),
                JapaneseFuriganaBuilder.build("スマホ", "すまほ"));
        assertEquals(
                List.of(new FuriganaSegmentDto("大人", "おとな")),
                JapaneseFuriganaBuilder.build("大人", "おとな"));
    }
}
