package com.jpdictionary.flashcard.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AddFlashcardRequest {

    @NotNull(message = "Thiếu mã từ vựng")
    @Positive(message = "Mã từ vựng không hợp lệ")
    private Long dictionaryEntryId;
}

