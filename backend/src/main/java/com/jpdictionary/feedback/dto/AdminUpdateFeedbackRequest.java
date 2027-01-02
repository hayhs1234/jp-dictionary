package com.jpdictionary.feedback.dto;

import com.jpdictionary.feedback.enums.FeedbackStatus;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminUpdateFeedbackRequest {

    private FeedbackStatus status;

    @Size(max = 2000, message = "Nội dung phản hồi tối đa 2000 ký tự.")
    private String adminReply;
}

