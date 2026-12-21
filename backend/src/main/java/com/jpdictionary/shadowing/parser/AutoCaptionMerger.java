package com.jpdictionary.shadowing.parser;

import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public final class AutoCaptionMerger {

    private static final Set<Character> SENTENCE_ENDINGS = Set.of('。', '！', '？', '!', '?');

    private AutoCaptionMerger() {
    }

    public static List<CaptionCue> merge(
            List<CaptionCue> rawCues,
            int maxGapMs,
            int maxChars,
            int maxDurationMs) {
        if (rawCues == null || rawCues.isEmpty()) {
            return List.of();
        }
        List<CaptionCue> merged = new ArrayList<>();
        CaptionCue current = null;
        for (CaptionCue next : rawCues) {
            if (isBlankCue(next)) {
                continue;
            }
            if (current == null) {
                current = normalizeCue(next);
                continue;
            }
            String nextText = trimRollingPrefix(current.text(), next.text().trim());
            if (nextText.isEmpty()) {
                current = new CaptionCue(current.startMs(), Math.max(current.endMs(), next.endMs()), current.text());
                continue;
            }
            if (shouldFlush(current, next, nextText, maxGapMs, maxChars, maxDurationMs)) {
                merged.add(current);
                current = new CaptionCue(next.startMs(), Math.max(next.endMs(), next.startMs() + 500), nextText);
            } else {
                String combined = joinJapanese(current.text(), nextText);
                current = new CaptionCue(current.startMs(), Math.max(current.endMs(), next.endMs()), combined);
            }
        }
        if (current != null) {
            merged.add(current);
        }
        return merged;
    }

    private static boolean isBlankCue(CaptionCue cue) {
        return cue == null || cue.text() == null || cue.text().isBlank();
    }

    private static CaptionCue normalizeCue(CaptionCue cue) {
        int endMs = Math.max(cue.endMs(), cue.startMs() + 500);
        return new CaptionCue(cue.startMs(), endMs, cue.text().trim());
    }

    private static boolean shouldFlush(
            CaptionCue current,
            CaptionCue next,
            String nextText,
            int maxGapMs,
            int maxChars,
            int maxDurationMs) {
        int gap = next.startMs() - current.endMs();
        int projectedDuration = Math.max(current.endMs(), next.endMs()) - current.startMs();
        int projectedLength = current.text().length() + nextText.length();
        return endsWithSentencePunctuation(current.text())
                || gap > maxGapMs
                || projectedLength > maxChars
                || projectedDuration > maxDurationMs;
    }

    private static boolean endsWithSentencePunctuation(String text) {
        if (text.isEmpty()) {
            return false;
        }
        return SENTENCE_ENDINGS.contains(text.charAt(text.length() - 1));
    }

    private static String trimRollingPrefix(String previous, String next) {
        if (previous.endsWith(next)) {
            return "";
        }
        int maxOverlap = Math.min(previous.length(), next.length());
        for (int len = maxOverlap; len >= 2; len--) {
            if (previous.endsWith(next.substring(0, len))) {
                return next.substring(len).trim();
            }
        }
        return next;
    }

    private static String joinJapanese(String left, String right) {
        if (left.isEmpty()) {
            return right;
        }
        char lastChar = left.charAt(left.length() - 1);
        char firstChar = right.charAt(0);
        if (isAsciiWordChar(lastChar) && isAsciiWordChar(firstChar)) {
            return left + " " + right;
        }
        return left + right;
    }

    private static boolean isAsciiWordChar(char ch) {
        return ch < 128 && Character.isLetterOrDigit(ch);
    }
}
