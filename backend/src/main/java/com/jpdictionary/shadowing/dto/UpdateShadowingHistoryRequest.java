package com.jpdictionary.shadowing.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class UpdateShadowingHistoryRequest {

    @NotNull(message = "Thiếu vị trí phát hiện tại.")
    @Min(value = 0, message = "Vị trí phát không được âm.")
    private Integer lastPositionMs;
}

