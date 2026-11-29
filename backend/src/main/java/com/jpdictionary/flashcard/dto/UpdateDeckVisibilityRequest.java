package com.jpdictionary.flashcard.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateDeckVisibilityRequest {

    @NotNull(message = "Thiếu trạng thái công khai")
    @JsonProperty("isPublic")
    private Boolean isPublic;
}

