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
public class AddKanjiFlashcardRequest {

    @NotNull(message = "Thiếu mã chữ Hán")
    @Positive(message = "Mã chữ Hán không hợp lệ")
    private Long kanjiEntryId;
}

