package com.jpdictionary.flashcard.service;

import com.jpdictionary.flashcard.dto.CloneDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicDeckDetailDto;
import com.jpdictionary.flashcard.dto.PublicDeckPageDto;

public interface PublicDeckService {

    PublicDeckPageDto getPublicDecks(
            String optionalUserIdentifier,
            String query,
            String sort,
            int page,
            int size
    );

    PublicDeckDetailDto getPublicDeckDetail(String optionalUserIdentifier, Long deckId);

    DeckSummaryDto clonePublicDeck(String userIdentifier, Long sourceDeckId, CloneDeckRequest request);
}

