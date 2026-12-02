package com.jpdictionary.translation.nlp;

import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

@Component
public class SentenceSplitter {

    private static final Set<Character> JP_ENDINGS = Set.of('。', '！', '？', '｡');
    private static final Set<Character> LATIN_ENDINGS = Set.of('.', '!', '?');
    private static final Set<Character> OPEN_QUOTES = Set.of('「', '『', '（', '(');
    private static final Set<Character> CLOSE_QUOTES = Set.of('」', '』', '）', ')');

    public List<String> split(String text) {
        List<String> sentences = new ArrayList<>();
        if (text == null || text.isBlank()) {
            return sentences;
        }

        String normalized = text.replace("\r\n", "\n").replace('\r', '\n');
        StringBuilder current = new StringBuilder();
        int quoteDepth = 0;

        for (int i = 0; i < normalized.length(); i++) {
            char ch = normalized.charAt(i);
            if (ch == '\n') {
                flushSentence(sentences, current);
                quoteDepth = 0;
                continue;
            }

            current.append(ch);
            quoteDepth = updateQuoteDepth(quoteDepth, ch);

            if (quoteDepth == 0 && isSentenceTerminator(normalized, i, ch)) {
                int nextIdx = consumeTrailingClosingQuotes(normalized, i, current);
                i = nextIdx;
                flushSentence(sentences, current);
            }
        }

        flushSentence(sentences, current);
        return sentences;
    }

    private int updateQuoteDepth(int depth, char ch) {
        if (OPEN_QUOTES.contains(ch)) {
            return depth + 1;
        }
        if (CLOSE_QUOTES.contains(ch) && depth > 0) {
            return depth - 1;
        }
        return depth;
    }

    private boolean isSentenceTerminator(String text, int index, char ch) {
        if (JP_ENDINGS.contains(ch)) {
            return !isRepeatedTerminatorNext(text, index);
        }
        if (!LATIN_ENDINGS.contains(ch)) {
            return false;
        }
        if (ch == '.' && isDecimalDot(text, index)) {
            return false;
        }
        return !isRepeatedTerminatorNext(text, index);
    }

    private boolean isRepeatedTerminatorNext(String text, int index) {
        if (index + 1 >= text.length()) {
            return false;
        }
        char next = text.charAt(index + 1);
        return JP_ENDINGS.contains(next) || LATIN_ENDINGS.contains(next);
    }

    private boolean isDecimalDot(String text, int index) {
        if (index == 0 || index + 1 >= text.length()) {
            return false;
        }
        return Character.isDigit(text.charAt(index - 1))
                && Character.isDigit(text.charAt(index + 1));
    }

    private int consumeTrailingClosingQuotes(String text, int index, StringBuilder current) {
        int cursor = index;
        while (cursor + 1 < text.length() && CLOSE_QUOTES.contains(text.charAt(cursor + 1))) {
            cursor++;
            current.append(text.charAt(cursor));
        }
        return cursor;
    }

    private void flushSentence(List<String> sentences, StringBuilder current) {
        String candidate = current.toString().trim();
        if (!candidate.isEmpty()) {
            sentences.add(candidate);
        }
        current.setLength(0);
    }
}

