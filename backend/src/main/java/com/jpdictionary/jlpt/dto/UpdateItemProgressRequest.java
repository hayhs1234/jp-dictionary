package com.jpdictionary.jlpt.dto;

import com.jpdictionary.jlpt.enums.JlptSkillType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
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
public class UpdateItemProgressRequest {

    @NotNull(message = "Loại kiến thức không được để trống")
    private JlptSkillType itemType;

    @NotNull(message = "Mã mục học không được để trống")
    @Positive(message = "Mã mục học phải là số dương")
    private Long itemId;

    @NotBlank(message = "Trạng thái tiến độ không được để trống")
    private String status;
}

