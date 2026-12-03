package com.jpdictionary.jlpt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SaveTopicToFlashcardResponse {

    private Long deckId;
    private String deckName;
    private boolean createdNewDeck;
    private int addedCount;
    private int skippedCount;
    private int totalCardsInTopic;
}

