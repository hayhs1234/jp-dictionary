package com.jpdictionary.flashcard.dto;

import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CloneDeckRequest {

    @Size(max = 150, message = "Tên bộ thẻ tối đa 150 ký tự")
    private String name;
}

