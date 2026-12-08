package com.jpdictionary.flashcard.dto;

import com.jpdictionary.flashcard.enums.ReviewRating;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ReviewCardRequest {

    @NotNull(message = "Đánh giá ôn tập không được để trống")
    private ReviewRating rating;

    @Min(value = 0, message = "Thời gian phản hồi không hợp lệ")
    private Integer responseTimeMs;
}

