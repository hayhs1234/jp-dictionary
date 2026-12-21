package com.jpdictionary.shadowing.dto;

import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AdminUpdateShadowingVideoRequest {

    @Size(max = 255, message = "Tiêu đề tối đa 255 ký tự.")
    private String title;

    private String jlptLevel;

    private Boolean featured;

    private Boolean hidden;
}

