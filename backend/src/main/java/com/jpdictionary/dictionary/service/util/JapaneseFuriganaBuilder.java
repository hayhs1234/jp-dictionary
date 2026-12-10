package com.jpdictionary.dictionary.service.util;

import com.jpdictionary.dictionary.dto.FuriganaSegmentDto;

import java.util.ArrayList;
import java.util.List;

/**
 * Splits a Japanese headword or token into aligned {@link FuriganaSegmentDto} parts
 * using kana runs (prefix, infix, and suffix) as anchors against its reading.
 */
public final class JapaneseFuriganaBuilder {

    private static final int MAX_BACKTRACK_STEPS = 64;
    private static final char KANJI_ITERATION_MARK = '々';

    private record Run(String text, String normalized, boolean kanji) {
    }

    private JapaneseFuriganaBuilder() {
    }

    public static List<FuriganaSegmentDto> build(String writtenForm, String reading) {
        if (writtenForm == null || writtenForm.isEmpty()) {
            return List.of();
        }
        if (reading == null || reading.isEmpty() || writtenForm.equals(reading)
                || !containsKanjiOrIteration(writtenForm)) {
            return List.of(new FuriganaSegmentDto(writtenForm, ""));
        }

        String normReading = JapaneseKanaNormalizer.toHiragana(reading);
        List<Run> runs = tokenizeRuns(writtenForm);
        int[] minRemaining = computeMinRemaining(runs);
        List<FuriganaSegmentDto> segments = new ArrayList<>(runs.size());

        if (matchRuns(runs, 0, normReading, 0, minRemaining, segments, new int[]{0})) {
            return segments;
        }
        return List.of(new FuriganaSegmentDto(writtenForm, reading));
    }

    private static boolean containsKanjiOrIteration(String text) {
        for (int i = 0; i < text.length(); i++) {
            if (isKanjiOrIteration(text.charAt(i))) {
                return true;
            }
        }
        return false;
    }

    private static boolean isKanjiOrIteration(char ch) {
        return JapaneseKanaNormalizer.isKanji(ch) || ch == KANJI_ITERATION_MARK;
    }

    private static List<Run> tokenizeRuns(String text) {
        List<Run> runs = new ArrayList<>();
        int start = 0;
        boolean currentIsKanji = isKanjiOrIteration(text.charAt(0));

        for (int i = 1; i < text.length(); i++) {
            boolean chIsKanji = isKanjiOrIteration(text.charAt(i));
            if (chIsKanji != currentIsKanji) {
                runs.add(createRun(text.substring(start, i), currentIsKanji));
                start = i;
                currentIsKanji = chIsKanji;
            }
        }
        runs.add(createRun(text.substring(start), currentIsKanji));
        return runs;
    }

    private static Run createRun(String slice, boolean kanji) {
        String normalized = kanji ? slice : JapaneseKanaNormalizer.toHiragana(slice);
        return new Run(slice, normalized, kanji);
    }

    private static int[] computeMinRemaining(List<Run> runs) {
        int[] minRemaining = new int[runs.size() + 1];
        for (int i = runs.size() - 1; i >= 0; i--) {
            Run run = runs.get(i);
            int minLen = run.kanji() ? run.text().length() : run.normalized().length();
            minRemaining[i] = minRemaining[i + 1] + minLen;
        }
        return minRemaining;
    }

    private static boolean matchRuns(
            List<Run> runs,
            int runIdx,
            String normReading,
            int readIdx,
            int[] minRemaining,
            List<FuriganaSegmentDto> out,
            int[] steps) {
        if (++steps[0] > MAX_BACKTRACK_STEPS) {
            return false;
        }
        if (runIdx == runs.size()) {
            return readIdx == normReading.length();
        }
        Run run = runs.get(runIdx);
        if (!run.kanji()) {
            return matchKanaRun(runs, runIdx, run, normReading, readIdx, minRemaining, out, steps);
        }
        return matchKanjiRun(runs, runIdx, run, normReading, readIdx, minRemaining, out, steps);
    }

    private static boolean matchKanaRun(
            List<Run> runs,
            int runIdx,
            Run run,
            String normReading,
            int readIdx,
            int[] minRemaining,
            List<FuriganaSegmentDto> out,
            int[] steps) {
        String anchor = run.normalized();
        if (!normReading.startsWith(anchor, readIdx)) {
            return false;
        }
        out.add(new FuriganaSegmentDto(run.text(), ""));
        if (matchRuns(runs, runIdx + 1, normReading, readIdx + anchor.length(), minRemaining, out, steps)) {
            return true;
        }
        out.remove(out.size() - 1);
        return false;
    }

    private static boolean matchKanjiRun(
            List<Run> runs,
            int runIdx,
            Run run,
            String normReading,
            int readIdx,
            int[] minRemaining,
            List<FuriganaSegmentDto> out,
            int[] steps) {
        int minKanjiLen = run.text().length();
        if (runIdx == runs.size() - 1) {
            if (normReading.length() - readIdx < minKanjiLen) {
                return false;
            }
            out.add(new FuriganaSegmentDto(run.text(), normReading.substring(readIdx)));
            return true;
        }

        Run nextKana = runs.get(runIdx + 1);
        int minStart = readIdx + minKanjiLen;
        int maxStart = normReading.length() - minRemaining[runIdx + 1];

        for (int pos = minStart; pos <= maxStart; pos++) {
            if (normReading.startsWith(nextKana.normalized(), pos)) {
                out.add(new FuriganaSegmentDto(run.text(), normReading.substring(readIdx, pos)));
                if (matchRuns(runs, runIdx + 1, normReading, pos, minRemaining, out, steps)) {
                    return true;
                }
                out.remove(out.size() - 1);
            }
        }
        return false;
    }
}

