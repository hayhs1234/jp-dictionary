package com.jpdictionary.jlpt.dto;

import jakarta.validation.constraints.Size;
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
public class SaveTopicToFlashcardRequest {

    private Long targetDeckId;

    @Size(max = 150, message = "Tên bộ thẻ tối đa 150 ký tự")
    private String deckName;

    @Size(max = 1000, message = "Mô tả tối đa 1000 ký tự")
    private String deckDescription;
}

