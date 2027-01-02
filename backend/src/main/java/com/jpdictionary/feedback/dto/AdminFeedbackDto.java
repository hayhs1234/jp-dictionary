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
public class AdminFeedbackDto {

    private Long id;
    private Long userId;
    private String username;
    private String displayName;
    private String email;
    private FeedbackCategory category;
    private String title;
    private String content;
    private String pageUrl;
    private FeedbackStatus status;
    private String adminReply;
    private Long repliedBy;
    private LocalDateTime repliedAt;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}

