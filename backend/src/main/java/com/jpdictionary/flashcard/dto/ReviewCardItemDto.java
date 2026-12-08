package com.jpdictionary.flashcard.dto;

import com.jpdictionary.flashcard.enums.ReviewRating;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewCardItemDto {

    private FlashcardDto flashcard;
    private Map<ReviewRating, String> intervalPreviews;
}

