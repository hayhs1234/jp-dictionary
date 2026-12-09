package com.jpdictionary.dictionary.service.util;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Utilities for Japanese script detection and Katakana/Hiragana normalization.
 */
public final class JapaneseKanaNormalizer {

    private static final int KANA_OFFSET = 0x60;

    private JapaneseKanaNormalizer() {
    }

    public static String toHiragana(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder(input.length());
        for (int i = 0; i < input.length(); i++) {
            sb.append(toHiraganaChar(input.charAt(i)));
        }
        return sb.toString();
    }

    public static char toHiraganaChar(char ch) {
        if ((ch >= '\u30A1' && ch <= '\u30F6') || ch == '\u30F4') {
            return (char) (ch - KANA_OFFSET);
        }
        return ch;
    }

    public static String toKatakana(String input) {
        if (input == null || input.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder(input.length());
        for (int i = 0; i < input.length(); i++) {
            sb.append(toKatakanaChar(input.charAt(i)));
        }
        return sb.toString();
    }

    public static char toKatakanaChar(char ch) {
        if ((ch >= '\u3041' && ch <= '\u3096') || ch == '\u3094') {
            return (char) (ch + KANA_OFFSET);
        }
        return ch;
    }

    public static boolean containsKatakana(String input) {
        if (input == null || input.isEmpty()) {
            return false;
        }
        for (int i = 0; i < input.length(); i++) {
            char ch = input.charAt(i);
            if ((ch >= '\u30A1' && ch <= '\u30F6') || ch == '\u30F4') {
                return true;
            }
        }
        return false;
    }

    public static boolean containsHiragana(String input) {
        if (input == null || input.isEmpty()) {
            return false;
        }
        for (int i = 0; i < input.length(); i++) {
            char ch = input.charAt(i);
            if ((ch >= '\u3041' && ch <= '\u3096') || ch == '\u3094') {
                return true;
            }
        }
        return false;
    }

    public static boolean containsKanji(String input) {
        if (input == null || input.isEmpty()) {
            return false;
        }
        for (int i = 0; i < input.length(); i++) {
            if (isKanji(input.charAt(i))) {
                return true;
            }
        }
        return false;
    }

    public static boolean containsJapanese(String input) {
        return containsHiragana(input) || containsKatakana(input) || containsKanji(input);
    }

    public static boolean isKanji(char ch) {
        Character.UnicodeBlock block = Character.UnicodeBlock.of(ch);
        return block == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS
                || block == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A
                || block == Character.UnicodeBlock.CJK_COMPATIBILITY_IDEOGRAPHS;
    }

    /**
     * Build distinct Kana variants excluding the original input.
     * Avoids generating nonsensical Katakana okurigana when Kanji is present.
     */
    public static List<String> buildKanaOnlyVariants(String input) {
        if (input == null || input.isBlank()) {
            return List.of();
        }
        String trimmed = input.trim();
        Set<String> variants = new LinkedHashSet<>();
        if (containsKatakana(trimmed)) {
            variants.add(toHiragana(trimmed));
        }
        if (containsHiragana(trimmed) && !containsKanji(trimmed)) {
            variants.add(toKatakana(trimmed));
        }
        variants.remove(trimmed);
        return variants.isEmpty() ? List.of() : new ArrayList<>(variants);
    }
}

