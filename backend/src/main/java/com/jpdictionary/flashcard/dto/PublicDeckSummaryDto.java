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
public class PublicDeckSummaryDto {

    private Long id;
    private String name;
    private String description;
    private long cardCount;
    private int cloneCount;
    private String authorUsername;
    private String authorDisplayName;
    private String authorAvatarUrl;

    @JsonProperty("isOwner")
    private boolean isOwner;

    private boolean alreadyCloned;
    private Long clonedDeckId;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}

