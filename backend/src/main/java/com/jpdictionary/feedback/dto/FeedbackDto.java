package com.jpdictionary.feedback.dto;

import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FeedbackDto {

    private Long id;
    private FeedbackCategory category;
    private String title;
    private String content;
    private String pageUrl;
    private FeedbackStatus status;
    private String adminReply;
    private String repliedByLabel;
    private LocalDateTime repliedAt;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}

