package com.jpdictionary.flashcard.service;

import com.jpdictionary.flashcard.dto.ReviewCardRequest;
import com.jpdictionary.flashcard.dto.ReviewOverviewDto;
import com.jpdictionary.flashcard.dto.ReviewResultDto;
import com.jpdictionary.flashcard.dto.ReviewSessionDto;

public interface FlashcardReviewService {

    ReviewOverviewDto getReviewOverview(String userIdentifier);

    ReviewSessionDto getReviewSession(
            String userIdentifier,
            Long deckId,
            boolean includeNew,
            int dueLimit,
            int newLimit
    );

    ReviewResultDto submitReview(
            String userIdentifier,
            Long deckId,
            Long flashcardId,
            ReviewCardRequest request
    );
}

