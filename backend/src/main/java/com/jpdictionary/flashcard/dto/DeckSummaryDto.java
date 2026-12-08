package com.jpdictionary.flashcard.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DeckSummaryDto {

    private Long id;
    private String name;
    private String description;
    private long cardCount;
    private long dueCount;
    private long newCount;
    private boolean containsWord;
    private boolean containsKanji;

    @JsonProperty("isPublic")
    private boolean isPublic;

    private int cloneCount;
    private Long sourceDeckId;
    private String sourceDeckName;
    private String sourceAuthorName;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
