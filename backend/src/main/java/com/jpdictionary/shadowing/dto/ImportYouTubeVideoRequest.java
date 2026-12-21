package com.jpdictionary.shadowing.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ImportYouTubeVideoRequest {

    @NotBlank(message = "Vui lòng nhập đường dẫn YouTube.")
    @Size(max = 500, message = "Đường dẫn YouTube quá dài.")
    private String youtubeUrl;
}

