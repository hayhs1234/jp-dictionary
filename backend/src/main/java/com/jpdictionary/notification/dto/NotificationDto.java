package com.jpdictionary.notification.dto;

import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NotificationDto {

    private Long id;
    private NotificationType type;
    private String title;
    private String message;
    private NotificationReferenceType referenceType;
    private Long referenceId;
    private String targetUrl;
    private boolean read;
    private LocalDateTime readAt;
    private LocalDateTime createdAt;
}

