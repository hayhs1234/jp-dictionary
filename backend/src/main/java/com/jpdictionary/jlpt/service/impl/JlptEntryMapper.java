package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.ExampleSentence;
import com.jpdictionary.dictionary.entity.ExampleTranslation;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.dictionary.service.util.PitchAccentFormatter;
import com.jpdictionary.jlpt.dto.JlptGrammarExampleDto;
import com.jpdictionary.jlpt.dto.JlptGrammarItemDto;
import com.jpdictionary.jlpt.dto.JlptKanjiItemDto;
import com.jpdictionary.jlpt.dto.JlptTopicSnapshot;
import com.jpdictionary.jlpt.dto.JlptTopicSummaryDto;
import com.jpdictionary.jlpt.dto.JlptVocabItemDto;
import com.jpdictionary.jlpt.entity.JlptGrammarExample;
import com.jpdictionary.jlpt.entity.JlptGrammarPoint;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import com.jpdictionary.jlpt.entity.UserJlptTopicQuizResult;
import com.jpdictionary.jlpt.enums.JlptProgressStatus;

import java.util.Collections;
import java.util.List;

final class JlptEntryMapper {

    private JlptEntryMapper() {
    }

    static JlptTopicSummaryDto toTopicSummaryDto(
            JlptTopic topic,
            int totalItems,
            int learnedItems,
            UserJlptTopicQuizResult quizResult
    ) {
        return toTopicSummaryDto(JlptTopicSnapshot.from(topic), totalItems, learnedItems, quizResult);
    }

    static JlptTopicSummaryDto toTopicSummaryDto(
            JlptTopicSnapshot topic,
            int totalItems,
            int learnedItems,
            UserJlptTopicQuizResult quizResult
    ) {
        int safeTotal = Math.max(totalItems, 0);
        int safeLearned = Math.min(Math.max(learnedItems, 0), safeTotal);
        int percent = safeTotal == 0 ? 0 : (int) Math.round((safeLearned * 100.0) / safeTotal);

        return JlptTopicSummaryDto.builder()
                .id(topic.id())
                .code(topic.code())
                .jlptLevel(topic.jlptLevel())
                .skillType(topic.skillType().name())
                .title(topic.title())
                .description(topic.description())
                .displayOrder(topic.displayOrder() != null ? topic.displayOrder() : 0)
                .estimatedMinutes(topic.estimatedMinutes() != null ? topic.estimatedMinutes() : 15)
                .totalItems(safeTotal)
                .learnedItems(safeLearned)
                .completionPercent(percent)
                .quizPassed(quizResult != null && quizResult.isPassed())
                .bestQuizScore(quizResult != null ? quizResult.getBestScore() : null)
                .totalQuizQuestions(quizResult != null ? quizResult.getTotalQuestions() : null)
                .build();
    }

    static JlptVocabItemDto toVocabItemDto(JlptTopicVocabItem item, JlptProgressStatus status) {
        DictionaryEntry entry = item.getDictionaryEntry();
        DictionaryReading primaryReading = extractPrimaryReading(entry);
        ExampleSentence firstExample = extractFirstExample(entry);

        String readingText = primaryReading != null ? primaryReading.getReading() : "";
        String romajiText = primaryReading != null ? primaryReading.getRomaji() : "";
        String writtenForm = extractWrittenForm(entry, readingText);

        return JlptVocabItemDto.builder()
                .itemId(entry.getId())
                .topicItemId(item.getId())
                .displayOrder(item.getDisplayOrder() != null ? item.getDisplayOrder() : 0)
                .writtenForm(writtenForm)
                .reading(readingText)
                .romaji(romajiText)
                .pitchAccent(PitchAccentFormatter.format(primaryReading))
                .coreMeaningVi(extractMeaningVi(entry, item.getCoreMeaningVi()))
                .partOfSpeech(extractPartOfSpeech(entry))
                .usageNote(item.getUsageNote())
                .exampleJapanese(firstExample != null ? firstExample.getJapaneseText() : null)
                .exampleReading(firstExample != null ? firstExample.getReading() : null)
                .exampleMeaningVi(extractExampleTranslationVi(firstExample))
                .learned(status == JlptProgressStatus.LEARNED)
                .status(status != null ? status.name() : null)
                .build();
    }

    static JlptKanjiItemDto toKanjiItemDto(JlptTopicKanjiItem item, JlptProgressStatus status) {
        KanjiEntry kanji = item.getKanjiEntry();
        return JlptKanjiItemDto.builder()
                .itemId(kanji.getId())
                .topicItemId(item.getId())
                .displayOrder(item.getDisplayOrder() != null ? item.getDisplayOrder() : 0)
                .character(kanji.getCharacterText())
                .strokeCount(kanji.getStrokeCount() != null ? kanji.getStrokeCount() : 0)
                .jlptLevel(kanji.getJlptLevel())
                .hanViet(kanji.getHanViet())
                .onReadings(kanji.getOnReadings())
                .kunReadings(kanji.getKunReadings())
                .meaning(kanji.getMeaning())
                .radicals(kanji.getRadicals())
                .mnemonicNote(item.getMnemonicNote())
                .sampleWords(item.getSampleWords())
                .learned(status == JlptProgressStatus.LEARNED)
                .status(status != null ? status.name() : null)
                .build();
    }

    static JlptGrammarItemDto toGrammarItemDto(JlptGrammarPoint point, JlptProgressStatus status) {
        List<JlptGrammarExample> rawExamples = point.getExamples();
        List<JlptGrammarExampleDto> examples = rawExamples == null
                ? Collections.emptyList()
                : rawExamples.stream()
                        .map(ex -> JlptGrammarExampleDto.builder()
                                .id(ex.getId())
                                .japaneseText(ex.getJapaneseText())
                                .readingText(ex.getReadingText())
                                .vietnameseTranslation(ex.getVietnameseTranslation())
                                .displayOrder(ex.getDisplayOrder() != null ? ex.getDisplayOrder() : 0)
                                .build())
                        .toList();

        return JlptGrammarItemDto.builder()
                .itemId(point.getId())
                .code(point.getCode())
                .displayOrder(point.getDisplayOrder() != null ? point.getDisplayOrder() : 0)
                .pattern(point.getPattern())
                .structure(point.getStructure())
                .meaning(point.getMeaning())
                .explanation(point.getExplanation())
                .commonMistakes(point.getCommonMistakes())
                .examples(examples)
                .learned(status == JlptProgressStatus.LEARNED)
                .status(status != null ? status.name() : null)
                .build();
    }

    static String extractMeaningVi(DictionaryEntry entry, String overrideMeaning) {
        if (overrideMeaning != null && !overrideMeaning.isBlank()) {
            return overrideMeaning.trim();
        }
        List<DictionarySense> senses = entry.getSenses();
        if (senses == null || senses.isEmpty()) {
            return "";
        }
        List<SenseGloss> glosses = senses.get(0).getGlosses();
        if (glosses == null || glosses.isEmpty()) {
            return "";
        }
        return glosses.stream()
                .filter(g -> "vi".equalsIgnoreCase(g.getLanguageCode()))
                .map(SenseGloss::getMeaning)
                .findFirst()
                .orElse(glosses.get(0).getMeaning());
    }

    static String extractWrittenForm(DictionaryEntry entry, String fallbackReading) {
        List<DictionaryForm> forms = entry.getForms();
        if (forms == null || forms.isEmpty()) {
            return fallbackReading;
        }
        return forms.stream()
                .filter(f -> Boolean.TRUE.equals(f.getIsPrimary()))
                .map(DictionaryForm::getWrittenForm)
                .findFirst()
                .orElse(forms.get(0).getWrittenForm());
    }

    static DictionaryReading extractPrimaryReading(DictionaryEntry entry) {
        List<DictionaryReading> readings = entry.getReadings();
        if (readings == null || readings.isEmpty()) {
            return null;
        }
        return readings.stream()
                .filter(r -> Boolean.TRUE.equals(r.getIsPrimary()))
                .findFirst()
                .orElse(readings.get(0));
    }

    private static String extractPartOfSpeech(DictionaryEntry entry) {
        List<DictionarySense> senses = entry.getSenses();
        if (senses == null || senses.isEmpty()) {
            return "";
        }
        return senses.get(0).getPartOfSpeech();
    }

    private static ExampleSentence extractFirstExample(DictionaryEntry entry) {
        List<ExampleSentence> examples = entry.getExamples();
        if (examples == null || examples.isEmpty()) {
            return null;
        }
        return examples.get(0);
    }

    private static String extractExampleTranslationVi(ExampleSentence example) {
        if (example == null || example.getTranslations() == null || example.getTranslations().isEmpty()) {
            return null;
        }
        return example.getTranslations().stream()
                .filter(t -> "vi".equalsIgnoreCase(t.getLanguageCode()))
                .map(ExampleTranslation::getTranslatedText)
                .findFirst()
                .orElse(example.getTranslations().get(0).getTranslatedText());
    }
}

