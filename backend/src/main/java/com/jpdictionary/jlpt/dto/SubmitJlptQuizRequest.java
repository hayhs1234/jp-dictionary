package com.jpdictionary.jlpt.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubmitJlptQuizRequest {

    @Valid
    @NotEmpty(message = "Danh sách câu trả lời không được để trống")
    @Size(max = 50, message = "Số lượng câu trả lời tối đa là 50")
    private List<JlptQuizAnswerItemRequest> answers;
}

