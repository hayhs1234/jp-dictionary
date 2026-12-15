package com.jpdictionary.jlpt.dto;

import jakarta.validation.constraints.NotBlank;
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
public class JlptQuizAnswerItemRequest {

    @NotBlank(message = "Mã câu hỏi không được để trống")
    @Size(max = 100, message = "Mã câu hỏi tối đa 100 ký tự")
    private String questionKey;

    @Size(max = 500, message = "Câu trả lời tối đa 500 ký tự")
    private String selectedAnswer;
}

