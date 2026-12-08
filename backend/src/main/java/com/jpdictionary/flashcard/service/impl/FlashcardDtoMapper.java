package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;
import com.jpdictionary.flashcard.dto.PublicDeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicFlashcardDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.repository.FlashcardRepository;

import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.Function;
import java.util.stream.Collectors;

final class FlashcardDtoMapper {

    private FlashcardDtoMapper() {
    }

    static Map<Long, Long> toCardCountMap(List<FlashcardRepository.DeckCardCountProjection> rows) {
        Map<Long, Long> counts = new HashMap<>();
        for (FlashcardRepository.DeckCardCountProjection row : rows) {
            counts.put(row.getDeckId(), row.getCardCount());
        }
        return counts;
    }

    static Map<Long, DeckSrsCounts> toDeckSrsCountMap(List<FlashcardRepository.DeckSrsCountProjection> rows) {
        if (rows == null || rows.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, DeckSrsCounts> counts = new HashMap<>();
        for (FlashcardRepository.DeckSrsCountProjection row : rows) {
            long dueCount = row.getDueCount() != null ? row.getDueCount() : 0L;
            long newCount = row.getNewCount() != null ? row.getNewCount() : 0L;
            counts.put(row.getDeckId(), new DeckSrsCounts(dueCount, newCount));
        }
        return counts;
    }

    static Map<Long, DictionarySearchIndex> loadSearchIndexMap(
            DictionarySearchIndexRepository searchIndexRepository,
            List<Flashcard> flashcards
    ) {
        List<Long> entryIds = flashcards.stream()
                .map(Flashcard::getDictionaryEntry)
                .filter(Objects::nonNull)
                .map(DictionaryEntry::getId)
                .distinct()
                .toList();
        if (entryIds.isEmpty()) {
            return Collections.emptyMap();
        }
        return searchIndexRepository.findAllById(entryIds).stream()
                .collect(Collectors.toMap(DictionarySearchIndex::getEntryId, Function.identity()));
    }

    static DeckSummaryDto toDeckSummaryDto(Deck deck, long cardCount, boolean containsWord) {
        return toDeckSummaryDto(deck, cardCount, containsWord, false);
    }

    static DeckSummaryDto toDeckSummaryDto(
            Deck deck,
            long cardCount,
            boolean containsWord,
            boolean containsKanji
    ) {
        return toDeckSummaryDto(deck, cardCount, 0L, 0L, containsWord, containsKanji);
    }

    static DeckSummaryDto toDeckSummaryDto(
            Deck deck,
            long cardCount,
            long dueCount,
            long newCount,
            boolean containsWord,
            boolean containsKanji
    ) {
        Deck sourceDeck = deck.getSourceDeck();
        User sourceAuthor = sourceDeck != null ? sourceDeck.getUser() : null;

        return DeckSummaryDto.builder()
                .id(deck.getId())
                .name(deck.getName())
                .description(deck.getDescription())
                .cardCount(cardCount)
                .dueCount(dueCount)
                .newCount(newCount)
                .containsWord(containsWord)
                .containsKanji(containsKanji)
                .isPublic(deck.isPublic())
                .cloneCount(deck.getCloneCount())
                .sourceDeckId(sourceDeck != null ? sourceDeck.getId() : null)
                .sourceDeckName(sourceDeck != null ? sourceDeck.getName() : null)
                .sourceAuthorName(sourceAuthor != null ? sourceAuthor.getDisplayName() : null)
                .createdAt(deck.getCreatedAt())
                .updatedAt(deck.getUpdatedAt())
                .build();
    }

    static PublicDeckSummaryDto toPublicDeckSummaryDto(
            Deck deck,
            long cardCount,
            Long currentUserId,
            Long clonedDeckId
    ) {
        User author = deck.getUser();
        boolean isOwner = currentUserId != null && author != null && currentUserId.equals(author.getId());

        return PublicDeckSummaryDto.builder()
                .id(deck.getId())
                .name(deck.getName())
                .description(deck.getDescription())
                .cardCount(cardCount)
                .cloneCount(deck.getCloneCount())
                .authorUsername(author != null ? author.getUsername() : null)
                .authorDisplayName(author != null ? author.getDisplayName() : null)
                .authorAvatarUrl(author != null ? author.getAvatarUrl() : null)
                .isOwner(isOwner)
                .alreadyCloned(clonedDeckId != null)
                .clonedDeckId(clonedDeckId)
                .createdAt(deck.getCreatedAt())
                .updatedAt(deck.getUpdatedAt())
                .build();
    }

    static FlashcardDto toFlashcardDto(Flashcard card, DictionarySearchIndex searchIndex) {
        if (resolveCardType(card) == FlashcardType.KANJI) {
            return toKanjiFlashcardDto(card);
        }
        return toWordFlashcardDto(card, searchIndex);
    }

    static PublicFlashcardDto toPublicFlashcardDto(Flashcard card, DictionarySearchIndex searchIndex) {
        if (resolveCardType(card) == FlashcardType.KANJI) {
            return toPublicKanjiFlashcardDto(card);
        }
        return toPublicWordFlashcardDto(card, searchIndex);
    }

    private static FlashcardType resolveCardType(Flashcard card) {
        if (card.getCardType() != null) {
            return card.getCardType();
        }
        return card.getKanjiEntry() != null && card.getDictionaryEntry() == null
                ? FlashcardType.KANJI
                : FlashcardType.WORD;
    }

    private static FlashcardDto toWordFlashcardDto(Flashcard card, DictionarySearchIndex searchIndex) {
        DictionaryEntry entry = card.getDictionaryEntry();
        WordPreview preview = resolveWordPreview(entry, searchIndex);

        return FlashcardDto.builder()
                .id(card.getId())
                .deckId(card.getDeck().getId())
                .cardType(FlashcardType.WORD.name())
                .dictionaryEntryId(entry.getId())
                .kanji(preview.kanji())
                .hiragana(preview.hiragana())
                .romaji(preview.romaji())
                .primaryMeaning(preview.primaryMeaning())
                .jlptLevel(preview.jlptLevel())
                .intervalDays(card.getIntervalDays())
                .easeFactor(card.getEaseFactor())
                .repetitions(card.getRepetitions())
                .nextReviewAt(card.getNextReviewAt())
                .createdAt(card.getCreatedAt())
                .build();
    }

    private static FlashcardDto toKanjiFlashcardDto(Flashcard card) {
        KanjiEntry kanji = card.getKanjiEntry();
        return FlashcardDto.builder()
                .id(card.getId())
                .deckId(card.getDeck().getId())
                .cardType(FlashcardType.KANJI.name())
                .kanjiEntryId(kanji.getId())
                .kanji(safeText(kanji.getCharacterText()))
                .hiragana("")
                .romaji("")
                .primaryMeaning(safeText(kanji.getMeaning()))
                .jlptLevel(formatKanjiJlptLevel(kanji.getJlptLevel()))
                .hanViet(safeText(kanji.getHanViet()))
                .onReadings(safeText(kanji.getOnReadings()))
                .kunReadings(safeText(kanji.getKunReadings()))
                .strokeCount(kanji.getStrokeCount())
                .radicals(safeText(kanji.getRadicals()))
                .intervalDays(card.getIntervalDays())
                .easeFactor(card.getEaseFactor())
                .repetitions(card.getRepetitions())
                .nextReviewAt(card.getNextReviewAt())
                .createdAt(card.getCreatedAt())
                .build();
    }

    private static PublicFlashcardDto toPublicWordFlashcardDto(
            Flashcard card,
            DictionarySearchIndex searchIndex
    ) {
        DictionaryEntry entry = card.getDictionaryEntry();
        WordPreview preview = resolveWordPreview(entry, searchIndex);

        return PublicFlashcardDto.builder()
                .id(card.getId())
                .cardType(FlashcardType.WORD.name())
                .dictionaryEntryId(entry.getId())
                .kanji(preview.kanji())
                .hiragana(preview.hiragana())
                .romaji(preview.romaji())
                .primaryMeaning(preview.primaryMeaning())
                .jlptLevel(preview.jlptLevel())
                .build();
    }

    private static PublicFlashcardDto toPublicKanjiFlashcardDto(Flashcard card) {
        KanjiEntry kanji = card.getKanjiEntry();
        return PublicFlashcardDto.builder()
                .id(card.getId())
                .cardType(FlashcardType.KANJI.name())
                .kanjiEntryId(kanji.getId())
                .kanji(safeText(kanji.getCharacterText()))
                .hiragana("")
                .romaji("")
                .primaryMeaning(safeText(kanji.getMeaning()))
                .jlptLevel(formatKanjiJlptLevel(kanji.getJlptLevel()))
                .hanViet(safeText(kanji.getHanViet()))
                .onReadings(safeText(kanji.getOnReadings()))
                .kunReadings(safeText(kanji.getKunReadings()))
                .strokeCount(kanji.getStrokeCount())
                .radicals(safeText(kanji.getRadicals()))
                .build();
    }

    private static WordPreview resolveWordPreview(DictionaryEntry entry, DictionarySearchIndex searchIndex) {
        if (searchIndex != null) {
            String kanji = searchIndex.getPrimaryForm().isBlank()
                    ? searchIndex.getPrimaryReading()
                    : searchIndex.getPrimaryForm();
            return new WordPreview(
                    kanji,
                    searchIndex.getPrimaryReading(),
                    searchIndex.getPrimaryRomaji(),
                    searchIndex.getPrimaryMeaning(),
                    formatJlptLevel(searchIndex.getJlptLevel())
            );
        }

        DictionaryReading reading = extractPrimaryReading(entry);
        String hiragana = reading != null ? safeText(reading.getReading()) : "";
        String romaji = reading != null ? safeText(reading.getRomaji()) : "";
        String form = extractPrimaryForm(entry);
        String kanji = form.isBlank() ? hiragana : form;

        return new WordPreview(
                kanji,
                hiragana,
                romaji,
                extractPrimaryMeaning(entry),
                formatJlptLevel(entry.getJlptLevel())
        );
    }

    private static String extractPrimaryForm(DictionaryEntry entry) {
        List<DictionaryForm> forms = entry.getForms();
        if (forms == null || forms.isEmpty()) {
            return "";
        }
        return forms.stream()
                .filter(form -> Boolean.TRUE.equals(form.getIsPrimary()))
                .map(DictionaryForm::getWrittenForm)
                .findFirst()
                .orElse(safeText(forms.get(0).getWrittenForm()));
    }

    private static DictionaryReading extractPrimaryReading(DictionaryEntry entry) {
        List<DictionaryReading> readings = entry.getReadings();
        if (readings == null || readings.isEmpty()) {
            return null;
        }
        return readings.stream()
                .filter(reading -> Boolean.TRUE.equals(reading.getIsPrimary()))
                .findFirst()
                .orElse(readings.get(0));
    }

    private static String extractPrimaryMeaning(DictionaryEntry entry) {
        List<DictionarySense> senses = entry.getSenses();
        if (senses == null || senses.isEmpty()) {
            return "";
        }
        for (DictionarySense sense : senses) {
            String meaning = extractFirstGloss(sense.getGlosses());
            if (!meaning.isBlank()) {
                return meaning;
            }
        }
        return "";
    }

    private static String extractFirstGloss(List<SenseGloss> glosses) {
        if (glosses == null || glosses.isEmpty()) {
            return "";
        }
        return glosses.stream()
                .filter(gloss -> "vi".equalsIgnoreCase(gloss.getLanguageCode()))
                .map(SenseGloss::getMeaning)
                .findFirst()
                .orElse(safeText(glosses.get(0).getMeaning()));
    }

    private static String formatJlptLevel(Byte jlptLevel) {
        return jlptLevel != null ? "N" + jlptLevel : "N/A";
    }

    private static String formatKanjiJlptLevel(String jlptLevel) {
        return jlptLevel != null && !jlptLevel.isBlank() ? jlptLevel : "N/A";
    }

    private static String safeText(String value) {
        return value == null ? "" : value;
    }

    record DeckSrsCounts(long dueCount, long newCount) {
    }

    private record WordPreview(
            String kanji,
            String hiragana,
            String romaji,
            String primaryMeaning,
            String jlptLevel
    ) {
    }
}
