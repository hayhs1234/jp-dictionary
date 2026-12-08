package com.jpdictionary.flashcard.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewOverviewDto {

    private long totalCards;
    private long dueCount;
    private long newCount;
    private long reviewedTodayCount;
}

