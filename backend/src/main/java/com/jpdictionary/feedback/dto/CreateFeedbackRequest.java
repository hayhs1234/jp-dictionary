package com.jpdictionary.feedback.dto;

import com.jpdictionary.feedback.enums.FeedbackCategory;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateFeedbackRequest {

    @NotNull(message = "Vui lòng chọn phân loại góp ý.")
    private FeedbackCategory category;

    @NotBlank(message = "Vui lòng nhập tiêu đề góp ý.")
    @Size(max = 150, message = "Tiêu đề tối đa 150 ký tự.")
    private String title;

    @NotBlank(message = "Vui lòng nhập nội dung góp ý.")
    @Size(max = 2000, message = "Nội dung tối đa 2000 ký tự.")
    private String content;

    @Size(max = 500, message = "Đường dẫn trang tối đa 500 ký tự.")
    private String pageUrl;
}

