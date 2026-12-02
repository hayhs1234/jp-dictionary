package com.jpdictionary.translation.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TranslateRequestDto {

    @NotBlank(message = "Vui lòng nhập câu hoặc đoạn văn cần dịch.")
    @Size(max = 5000, message = "Văn bản tối đa 5000 ký tự cho mỗi lần dịch.")
    private String text;

    @NotBlank(message = "Ngôn ngữ nguồn không được để trống.")
    @Pattern(regexp = "^(ja|vi)$", message = "Ngôn ngữ nguồn chỉ hỗ trợ 'ja' hoặc 'vi'.")
    @Builder.Default
    private String sourceLang = "ja";

    @NotBlank(message = "Ngôn ngữ đích không được để trống.")
    @Pattern(regexp = "^(ja|vi)$", message = "Ngôn ngữ đích chỉ hỗ trợ 'ja' hoặc 'vi'.")
    @Builder.Default
    private String targetLang = "vi";

    @Builder.Default
    private String tone = "default";

    @Builder.Default
    private boolean includeAnalysis = true;
}

