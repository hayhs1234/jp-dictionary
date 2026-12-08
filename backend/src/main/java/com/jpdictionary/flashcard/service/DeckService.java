package com.jpdictionary.flashcard.service;

import com.jpdictionary.flashcard.dto.AddFlashcardRequest;
import com.jpdictionary.flashcard.dto.AddKanjiFlashcardRequest;
import com.jpdictionary.flashcard.dto.CreateDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;

import java.util.List;

public interface DeckService {

    List<DeckSummaryDto> getMyDecks(String userIdentifier, Long entryId);

    List<DeckSummaryDto> getMyDecks(String userIdentifier, Long entryId, Long kanjiEntryId);

    DeckSummaryDto createDeck(String userIdentifier, CreateDeckRequest request);

    DeckSummaryDto updateDeckVisibility(String userIdentifier, Long deckId, boolean isPublic);

    void deleteDeck(String userIdentifier, Long deckId);

    List<FlashcardDto> getDeckFlashcards(String userIdentifier, Long deckId);

    FlashcardDto addWordToDeck(String userIdentifier, Long deckId, AddFlashcardRequest request);

    FlashcardDto addKanjiToDeck(String userIdentifier, Long deckId, AddKanjiFlashcardRequest request);

    void removeWordFromDeck(String userIdentifier, Long deckId, Long entryId);

    void removeKanjiFromDeck(String userIdentifier, Long deckId, Long kanjiEntryId);
}
