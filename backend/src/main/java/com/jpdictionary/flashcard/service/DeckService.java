package com.jpdictionary.flashcard.service;

import com.jpdictionary.flashcard.dto.AddFlashcardRequest;
import com.jpdictionary.flashcard.dto.CreateDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;

import java.util.List;

public interface DeckService {

    List<DeckSummaryDto> getMyDecks(String userIdentifier, Long entryId);

    DeckSummaryDto createDeck(String userIdentifier, CreateDeckRequest request);

    DeckSummaryDto updateDeckVisibility(String userIdentifier, Long deckId, boolean isPublic);

    void deleteDeck(String userIdentifier, Long deckId);

    List<FlashcardDto> getDeckFlashcards(String userIdentifier, Long deckId);

    FlashcardDto addWordToDeck(String userIdentifier, Long deckId, AddFlashcardRequest request);

    void removeWordFromDeck(String userIdentifier, Long deckId, Long entryId);
}
