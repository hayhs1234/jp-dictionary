package com.jpdictionary.dictionary.service.util;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/**
 * Text normalization utilities for Vietnamese ASCII folding and
 * safe MySQL FULLTEXT (ngram / boolean mode) query construction.
 */
public final class VietnameseTextNormalizer {

    private static final Pattern COMBINING_MARKS = Pattern.compile("\\p{InCombiningDiacriticalMarks}+");
    private static final Pattern BOOLEAN_OPERATORS = Pattern.compile("[+\\-~*\"@<>()]+");
    private static final Pattern WHITESPACE = Pattern.compile("\\s+");

    private VietnameseTextNormalizer() {
    }

    /**
     * Fold Vietnamese/Latin diacritics to lowercase ASCII (including đ/Đ -> d).
     */
    public static String toAsciiFolded(String input) {
        if (input == null || input.isBlank()) {
            return "";
        }
        String replaced = input.replace('đ', 'd').replace('Đ', 'D');
        String decomposed = Normalizer.normalize(replaced, Normalizer.Form.NFD);
        String stripped = COMBINING_MARKS.matcher(decomposed).replaceAll("");
        String recomposed = Normalizer.normalize(stripped, Normalizer.Form.NFC);
        return WHITESPACE.matcher(recomposed).replaceAll(" ").trim().toLowerCase(Locale.ROOT);
    }

    /**
     * Build a safe MySQL FULLTEXT IN BOOLEAN MODE query string.
     * Each whitespace-separated token of length >= 2 is prefixed with '+' so all words must match.
     * Returns empty string when no valid ngram token (>= 2 code points) can be formed.
     */
    public static String toBooleanFulltextQuery(String input) {
        String[] parts = splitCleanedParts(input);
        if (parts.length == 0) {
            return "";
        }
        List<String> tokens = new ArrayList<>();
        for (String part : parts) {
            if (!part.isEmpty() && part.codePointCount(0, part.length()) >= 2) {
                tokens.add("+" + part);
            }
        }
        return String.join(" ", tokens);
    }

    /**
     * Extract single-code-point tokens dropped by ngram boolean query construction
     * (e.g. "ô" in "ô tô", "y" in "y tế") for secondary filtering.
     */
    public static List<String> extractSingleCharTokens(String input) {
        String[] parts = splitCleanedParts(input);
        if (parts.length == 0) {
            return List.of();
        }
        List<String> singleTokens = new ArrayList<>();
        for (String part : parts) {
            if (!part.isEmpty() && part.codePointCount(0, part.length()) == 1) {
                singleTokens.add(part);
            }
        }
        return singleTokens;
    }

    /**
     * Return true when the trimmed input is a single ASCII letter or digit.
     */
    public static boolean isSingleAsciiAlphanumeric(String input) {
        if (input == null) {
            return false;
        }
        String trimmed = input.trim();
        if (trimmed.length() != 1) {
            return false;
        }
        char ch = trimmed.charAt(0);
        return (ch >= 'a' && ch <= 'z')
                || (ch >= 'A' && ch <= 'Z')
                || (ch >= '0' && ch <= '9');
    }

    /**
     * Return true when every character in the input is 7-bit ASCII (eligible for Romaji matching).
     */
    public static boolean isPureAscii(String input) {
        if (input == null || input.isBlank()) {
            return false;
        }
        for (int i = 0; i < input.length(); i++) {
            if (input.charAt(i) > 0x7F) {
                return false;
            }
        }
        return true;
    }

    /**
     * Return distinct whitespace-separated tokens of length >= 2 (up to 3) for Vietnamese gloss matching.
     */
    public static List<String> extractMeaningTokens(String input) {
        String[] parts = splitCleanedParts(input);
        if (parts.length == 0) {
            return List.of();
        }
        List<String> tokens = new ArrayList<>();
        for (String part : parts) {
            if (!part.isEmpty() && part.codePointCount(0, part.length()) >= 2 && !tokens.contains(part)) {
                tokens.add(part);
                if (tokens.size() >= 3) {
                    break;
                }
            }
        }
        return tokens;
    }

    private static String[] splitCleanedParts(String input) {
        if (input == null || input.isBlank()) {
            return new String[0];
        }
        String cleaned = BOOLEAN_OPERATORS.matcher(input.trim()).replaceAll(" ").trim();
        if (cleaned.isEmpty()) {
            return new String[0];
        }
        return WHITESPACE.split(cleaned);
    }

    /**
     * Count Unicode code points safely (handles surrogate pairs properly).
     */
    public static int codePointLength(String input) {
        if (input == null || input.isEmpty()) {
            return 0;
        }
        return input.codePointCount(0, input.length());
    }
}

