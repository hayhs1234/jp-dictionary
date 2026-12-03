package com.jpdictionary.jlpt.dto;

import jakarta.validation.constraints.NotBlank;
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
public class JlptQuizAnswerItemRequest {

    @NotBlank(message = "Mã câu hỏi không được để trống")
    private String questionKey;

    private String selectedAnswer;
}

