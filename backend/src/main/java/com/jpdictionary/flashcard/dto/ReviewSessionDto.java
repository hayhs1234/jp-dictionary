package com.jpdictionary.flashcard.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewSessionDto {

    private Long deckId;
    private String deckName;
    private long totalCards;
    private long dueCount;
    private long newCount;
    private long reviewedTodayCount;
    private List<ReviewCardItemDto> cards;
}

