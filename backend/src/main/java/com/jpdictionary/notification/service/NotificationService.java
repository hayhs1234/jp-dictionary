package com.jpdictionary.notification.service;

import com.jpdictionary.notification.dto.NotificationDto;
import com.jpdictionary.notification.dto.NotificationPageDto;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;

import java.util.Collection;

public interface NotificationService {

    void createNotification(
            Long recipientId,
            NotificationType type,
            String title,
            String message,
            NotificationReferenceType referenceType,
            Long referenceId,
            String targetUrl
    );

    void createNotifications(
            Collection<Long> recipientIds,
            NotificationType type,
            String title,
            String message,
            NotificationReferenceType referenceType,
            Long referenceId,
            String targetUrl
    );

    NotificationPageDto listMyNotifications(Long recipientId, int page, int size);

    long countUnread(Long recipientId);

    NotificationDto markAsRead(Long recipientId, Long notificationId);

    void markAllAsRead(Long recipientId);

    void deleteByReference(NotificationReferenceType referenceType, Long referenceId);
}

