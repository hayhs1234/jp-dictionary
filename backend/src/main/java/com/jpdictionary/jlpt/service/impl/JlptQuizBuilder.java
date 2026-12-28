package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.jlpt.dto.JlptQuizAnswerItemRequest;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionDto;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionFeedbackDto;
import com.jpdictionary.jlpt.entity.JlptQuizQuestion;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

final class JlptQuizBuilder {

    static final int PASS_THRESHOLD_PERCENT = 70;
    private static final int MAX_DYNAMIC_QUESTIONS = 8;
    private static final int OPTION_COUNT = 4;
    private static final int MAX_MEANING_SUMMARY_LENGTH = 42;
    private static final int MAX_MEANING_CLAUSES = 2;

    private JlptQuizBuilder() {
    }

    static List<JlptQuizQuestionDto> buildGrammarQuestions(List<JlptQuizQuestion> questions) {
        return questions.stream()
                .map(q -> JlptQuizQuestionDto.builder()
                        .questionKey("G-" + q.getId())
                        .prompt(q.getQuestionText())
                        .promptSubtext(q.getQuestionReading())
                        .options(List.of(q.getOptionA(), q.getOptionB(), q.getOptionC(), q.getOptionD()))
                        .build())
                .toList();
    }

    static List<JlptQuizQuestionDto> buildVocabQuestions(
            List<JlptTopicVocabItem> topicItems,
            List<String> levelMeaningPool
    ) {
        if (topicItems == null || topicItems.isEmpty()) {
            return Collections.emptyList();
        }
        List<JlptTopicVocabItem> picked = new ArrayList<>(topicItems);
        Collections.shuffle(picked);
        int limit = Math.min(MAX_DYNAMIC_QUESTIONS, picked.size());

        List<String> meaningPool = mergeDistinctDistractors(
                levelMeaningPool,
                extractVocabMeanings(topicItems)
        );
        List<JlptQuizQuestionDto> result = new ArrayList<>(limit);
        for (int i = 0; i < limit; i++) {
            JlptTopicVocabItem item = picked.get(i);
            DictionaryEntry entry = item.getDictionaryEntry();
            DictionaryReading primaryReading = JlptEntryMapper.extractPrimaryReading(entry);
            String readingText = primaryReading != null ? primaryReading.getReading() : "";
            String writtenForm = JlptEntryMapper.extractWrittenForm(entry, readingText);
            String correctMeaning = JlptEntryMapper.extractMeaningVi(entry, item.getCoreMeaningVi());

            result.add(JlptQuizQuestionDto.builder()
                    .questionKey("V-" + entry.getId())
                    .prompt("Từ 「" + writtenForm + "」 có nghĩa là gì?")
                    .promptSubtext(readingText.isBlank() || readingText.equals(writtenForm) ? null : readingText)
                    .options(pickOptions(correctMeaning, meaningPool))
                    .build());
        }
        return result;
    }

    static List<JlptQuizQuestionDto> buildKanjiQuestions(
            List<JlptTopicKanjiItem> topicItems,
            List<String> levelAnswerPool
    ) {
        if (topicItems == null || topicItems.isEmpty()) {
            return Collections.emptyList();
        }
        List<JlptTopicKanjiItem> picked = new ArrayList<>(topicItems);
        Collections.shuffle(picked);
        int limit = Math.min(MAX_DYNAMIC_QUESTIONS, picked.size());

        List<String> hanVietPool = mergeDistinctDistractors(
                levelAnswerPool,
                extractKanjiAnswers(topicItems)
        );
        List<JlptQuizQuestionDto> result = new ArrayList<>(limit);
        for (int i = 0; i < limit; i++) {
            KanjiEntry kanji = picked.get(i).getKanjiEntry();
            String correctAnswer = formatKanjiQuizAnswer(kanji);
            result.add(JlptQuizQuestionDto.builder()
                    .questionKey("K-" + kanji.getId())
                    .prompt("Chữ Hán 「" + kanji.getCharacterText() + "」 có âm Hán Việt và nghĩa nào?")
                    .promptSubtext(buildKanjiHint(kanji))
                    .options(pickOptions(correctAnswer, hanVietPool))
                    .build());
        }
        return result;
    }

    static List<JlptQuizQuestionFeedbackDto> gradeGrammarAnswers(
            List<JlptQuizAnswerItemRequest> answers,
            List<JlptQuizQuestion> questions
    ) {
        Map<String, JlptQuizQuestion> byKey = new LinkedHashMap<>();
        for (JlptQuizQuestion question : questions) {
            byKey.put("G-" + question.getId(), question);
        }

        List<JlptQuizQuestionFeedbackDto> feedback = new ArrayList<>();
        for (JlptQuizAnswerItemRequest answer : answers) {
            JlptQuizQuestion question = byKey.get(answer.getQuestionKey());
            if (question == null) {
                continue;
            }
            String correctText = resolveCorrectGrammarOption(question);
            String selected = normalizeText(answer.getSelectedAnswer());
            feedback.add(JlptQuizQuestionFeedbackDto.builder()
                    .questionKey(answer.getQuestionKey())
                    .selectedAnswer(selected)
                    .correctAnswer(correctText)
                    .correct(correctText.equals(selected))
                    .explanation(question.getExplanation())
                    .build());
        }
        return feedback;
    }

    static List<JlptQuizQuestionFeedbackDto> gradeVocabAnswers(
            List<JlptQuizAnswerItemRequest> answers,
            List<JlptTopicVocabItem> topicItems
    ) {
        Map<String, JlptTopicVocabItem> byKey = new LinkedHashMap<>();
        for (JlptTopicVocabItem item : topicItems) {
            byKey.put("V-" + item.getDictionaryEntry().getId(), item);
        }

        List<JlptQuizQuestionFeedbackDto> feedback = new ArrayList<>();
        for (JlptQuizAnswerItemRequest answer : answers) {
            JlptTopicVocabItem item = byKey.get(answer.getQuestionKey());
            if (item == null) {
                continue;
            }
            DictionaryEntry entry = item.getDictionaryEntry();
            DictionaryReading primaryReading = JlptEntryMapper.extractPrimaryReading(entry);
            String readingText = primaryReading != null ? primaryReading.getReading() : "";
            String writtenForm = JlptEntryMapper.extractWrittenForm(entry, readingText);
            String correctMeaning = JlptEntryMapper.extractMeaningVi(entry, item.getCoreMeaningVi());
            String selected = normalizeText(answer.getSelectedAnswer());

            feedback.add(JlptQuizQuestionFeedbackDto.builder()
                    .questionKey(answer.getQuestionKey())
                    .selectedAnswer(selected)
                    .correctAnswer(correctMeaning)
                    .correct(correctMeaning.equals(selected))
                    .explanation("「" + writtenForm + " (" + readingText + ")」 có nghĩa là: " + correctMeaning + ".")
                    .build());
        }
        return feedback;
    }

    static List<JlptQuizQuestionFeedbackDto> gradeKanjiAnswers(
            List<JlptQuizAnswerItemRequest> answers,
            List<JlptTopicKanjiItem> topicItems
    ) {
        Map<String, KanjiEntry> byKey = new LinkedHashMap<>();
        for (JlptTopicKanjiItem item : topicItems) {
            byKey.put("K-" + item.getKanjiEntry().getId(), item.getKanjiEntry());
        }

        List<JlptQuizQuestionFeedbackDto> feedback = new ArrayList<>();
        for (JlptQuizAnswerItemRequest answer : answers) {
            KanjiEntry kanji = byKey.get(answer.getQuestionKey());
            if (kanji == null) {
                continue;
            }
            String correctAnswer = formatKanjiQuizAnswer(kanji);
            String selected = normalizeText(answer.getSelectedAnswer());

            feedback.add(JlptQuizQuestionFeedbackDto.builder()
                    .questionKey(answer.getQuestionKey())
                    .selectedAnswer(selected)
                    .correctAnswer(correctAnswer)
                    .correct(correctAnswer.equals(selected))
                    .explanation(buildKanjiExplanation(kanji))
                    .build());
        }
        return feedback;
    }

    private static List<String> mergeDistinctDistractors(
            List<String> levelPool,
            List<String> fallbackPool
    ) {
        Set<String> merged = new LinkedHashSet<>();
        addNonBlank(merged, levelPool);
        addNonBlank(merged, fallbackPool);
        return new ArrayList<>(merged);
    }

    private static void addNonBlank(Set<String> target, List<String> values) {
        if (values == null) {
            return;
        }
        for (String value : values) {
            String normalized = normalizeText(value);
            if (!normalized.isEmpty()) {
                target.add(normalized);
            }
        }
    }

    private static List<String> extractVocabMeanings(List<JlptTopicVocabItem> topicItems) {
        List<String> meanings = new ArrayList<>(topicItems.size());
        for (JlptTopicVocabItem item : topicItems) {
            meanings.add(JlptEntryMapper.extractMeaningVi(item.getDictionaryEntry(), item.getCoreMeaningVi()));
        }
        return meanings;
    }

    private static List<String> extractKanjiAnswers(List<JlptTopicKanjiItem> topicItems) {
        List<String> answers = new ArrayList<>(topicItems.size());
        for (JlptTopicKanjiItem item : topicItems) {
            answers.add(formatKanjiQuizAnswer(item.getKanjiEntry()));
        }
        return answers;
    }

    private static List<String> pickOptions(String correctAnswer, List<String> pool) {
        List<String> distractors = new ArrayList<>();
        for (String candidate : pool) {
            if (!candidate.equals(correctAnswer)) {
                distractors.add(candidate);
            }
        }
        Collections.shuffle(distractors);

        List<String> options = new ArrayList<>(OPTION_COUNT);
        options.add(correctAnswer);
        for (int i = 0; i < distractors.size() && options.size() < OPTION_COUNT; i++) {
            options.add(distractors.get(i));
        }
        Collections.shuffle(options);
        return options;
    }

    private static String resolveCorrectGrammarOption(JlptQuizQuestion q) {
        int idx = q.getCorrectOption() != null ? q.getCorrectOption().intValue() : 0;
        return switch (idx) {
            case 1 -> q.getOptionB();
            case 2 -> q.getOptionC();
            case 3 -> q.getOptionD();
            default -> q.getOptionA();
        };
    }

    private static String buildKanjiHint(KanjiEntry kanji) {
        String on = kanji.getOnReadings() != null && !kanji.getOnReadings().isBlank()
                ? "On: " + kanji.getOnReadings()
                : "";
        String kun = kanji.getKunReadings() != null && !kanji.getKunReadings().isBlank()
                ? "Kun: " + kanji.getKunReadings()
                : "";
        if (!on.isEmpty() && !kun.isEmpty()) {
            return on + " • " + kun;
        }
        return on.isEmpty() ? kun : on;
    }

    private static String buildKanjiExplanation(KanjiEntry kanji) {
        String hint = buildKanjiHint(kanji);
        return "Chữ 「" + kanji.getCharacterText() + "」: " + formatKanjiQuizAnswer(kanji)
                + (hint.isEmpty() ? "" : " (" + hint + ")") + ".";
    }

    static String formatKanjiQuizAnswer(KanjiEntry kanji) {
        if (kanji == null) {
            return "";
        }
        return formatKanjiQuizAnswer(kanji.getHanViet(), kanji.getMeaning());
    }

    static String formatKanjiQuizAnswer(String rawHanViet, String rawMeaning) {
        String hv = normalizeText(rawHanViet);
        String shortMeaning = summarizeKanjiMeaning(rawMeaning);
        if (hv.isBlank() || "-".equals(hv)) {
            return shortMeaning.isBlank() ? hv : "Quốc tự (" + shortMeaning + ")";
        }
        if (hv.contains("(") || shortMeaning.isBlank()) {
            return hv;
        }
        return hv + " (" + shortMeaning + ")";
    }

    private static String summarizeKanjiMeaning(String rawMeaning) {
        String cleaned = stripTrailingAsciiParens(normalizeText(rawMeaning));
        if (cleaned.isEmpty()) {
            return "";
        }
        List<String> clauses = new ArrayList<>();
        int totalLen = 0;
        for (String rawPart : cleaned.split("[;,]")) {
            String part = rawPart.trim();
            if (part.isEmpty()) {
                continue;
            }
            int nextLen = clauses.isEmpty() ? part.length() : totalLen + 2 + part.length();
            if (!clauses.isEmpty() && nextLen > MAX_MEANING_SUMMARY_LENGTH) {
                break;
            }
            clauses.add(part);
            totalLen = nextLen;
            if (clauses.size() == MAX_MEANING_CLAUSES) {
                break;
            }
        }
        return String.join(", ", clauses);
    }

    private static String stripTrailingAsciiParens(String text) {
        String result = text;
        while (result.endsWith(")")) {
            int openIdx = findMatchingOpenParen(result, result.length() - 1);
            if (openIdx <= 0) {
                break;
            }
            String inside = result.substring(openIdx + 1, result.length() - 1).trim();
            if (!isPureAscii(inside)) {
                break;
            }
            result = result.substring(0, openIdx).trim();
        }
        return result;
    }

    private static int findMatchingOpenParen(String text, int closeIdx) {
        int depth = 0;
        for (int i = closeIdx; i >= 0; i--) {
            char ch = text.charAt(i);
            if (ch == ')') {
                depth++;
            } else if (ch == '(') {
                depth--;
                if (depth == 0) {
                    return i;
                }
            }
        }
        return -1;
    }

    private static boolean isPureAscii(String value) {
        for (int i = 0; i < value.length(); i++) {
            if (value.charAt(i) > 127) {
                return false;
            }
        }
        return true;
    }

    private static String normalizeText(String raw) {
        return raw == null ? "" : raw.trim();
    }
}

