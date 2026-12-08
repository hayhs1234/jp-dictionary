package com.jpdictionary.flashcard.dto;

import com.jpdictionary.flashcard.enums.ReviewRating;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewResultDto {

    private FlashcardDto flashcard;
    private ReviewRating rating;
    private int previousIntervalDays;
    private int nextIntervalDays;
    private LocalDateTime nextReviewAt;
    private Map<ReviewRating, String> intervalPreviews;
}

