package com.jpdictionary.notification.service.impl;

import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.notification.dto.NotificationDto;
import com.jpdictionary.notification.dto.NotificationPageDto;
import com.jpdictionary.notification.entity.Notification;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.notification.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;

@Service
@RequiredArgsConstructor
public class NotificationServiceImpl implements NotificationService {

    private static final int DEFAULT_PAGE_SIZE = 15;
    private static final int MAX_PAGE_SIZE = 50;
    private static final int MAX_TITLE_LENGTH = 150;
    private static final int MAX_MESSAGE_LENGTH = 500;
    private static final int MAX_TARGET_URL_LENGTH = 500;

    private final NotificationRepository notificationRepository;

    @Override
    @Transactional
    public void createNotification(
            Long recipientId,
            NotificationType type,
            String title,
            String message,
            NotificationReferenceType referenceType,
            Long referenceId,
            String targetUrl
    ) {
        if (recipientId == null) {
            return;
        }
        notificationRepository.save(buildEntity(
                recipientId, type, title, message, referenceType, referenceId, targetUrl));
    }

    @Override
    @Transactional
    public void createNotifications(
            Collection<Long> recipientIds,
            NotificationType type,
            String title,
            String message,
            NotificationReferenceType referenceType,
            Long referenceId,
            String targetUrl
    ) {
        if (recipientIds == null || recipientIds.isEmpty()) {
            return;
        }
        List<Notification> entities = recipientIds.stream()
                .filter(id -> id != null)
                .distinct()
                .map(id -> buildEntity(id, type, title, message, referenceType, referenceId, targetUrl))
                .toList();
        if (!entities.isEmpty()) {
            notificationRepository.saveAll(entities);
        }
    }

    @Override
    @Transactional(readOnly = true)
    public NotificationPageDto listMyNotifications(Long recipientId, int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = normalizePageSize(size);
        Pageable pageable = PageRequest.of(safePage, safeSize);
        Page<Notification> result =
                notificationRepository.findByRecipientIdOrderByCreatedAtDescIdDesc(recipientId, pageable);
        long unreadCount = notificationRepository.countByRecipientIdAndReadFalse(recipientId);

        return NotificationPageDto.builder()
                .items(result.getContent().stream().map(this::toDto).toList())
                .page(result.getNumber())
                .size(result.getSize())
                .totalItems(result.getTotalElements())
                .totalPages(result.getTotalPages())
                .unreadCount(unreadCount)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public long countUnread(Long recipientId) {
        return notificationRepository.countByRecipientIdAndReadFalse(recipientId);
    }

    @Override
    @Transactional
    public NotificationDto markAsRead(Long recipientId, Long notificationId) {
        Notification notification = notificationRepository.findByIdAndRecipientId(notificationId, recipientId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy thông báo."));
        if (!notification.isRead()) {
            notification.setRead(true);
            notification.setReadAt(LocalDateTime.now());
            notification = notificationRepository.save(notification);
        }
        return toDto(notification);
    }

    @Override
    @Transactional
    public void markAllAsRead(Long recipientId) {
        notificationRepository.markAllAsRead(recipientId, LocalDateTime.now());
    }

    @Override
    @Transactional
    public void deleteByReference(NotificationReferenceType referenceType, Long referenceId) {
        if (referenceType == null || referenceId == null) {
            return;
        }
        notificationRepository.deleteByReference(referenceType, referenceId);
    }

    private Notification buildEntity(
            Long recipientId,
            NotificationType type,
            String title,
            String message,
            NotificationReferenceType referenceType,
            Long referenceId,
            String targetUrl
    ) {
        return Notification.builder()
                .recipientId(recipientId)
                .type(type)
                .title(truncate(title, MAX_TITLE_LENGTH))
                .message(truncate(message, MAX_MESSAGE_LENGTH))
                .referenceType(referenceType)
                .referenceId(referenceId)
                .targetUrl(sanitizeTargetUrl(targetUrl))
                .read(false)
                .build();
    }

    private int normalizePageSize(int size) {
        if (size <= 0) {
            return DEFAULT_PAGE_SIZE;
        }
        return Math.min(size, MAX_PAGE_SIZE);
    }

    private String truncate(String value, int maxLength) {
        if (value == null) {
            return "";
        }
        String trimmed = value.trim();
        if (trimmed.length() <= maxLength) {
            return trimmed;
        }
        return trimmed.substring(0, maxLength - 1) + "…";
    }

    private String sanitizeTargetUrl(String targetUrl) {
        if (targetUrl == null) {
            return null;
        }
        String trimmed = targetUrl.trim();
        if (trimmed.isEmpty() || !trimmed.startsWith("/") || trimmed.startsWith("//")) {
            return null;
        }
        return trimmed.length() <= MAX_TARGET_URL_LENGTH ? trimmed : null;
    }

    private NotificationDto toDto(Notification notification) {
        return NotificationDto.builder()
                .id(notification.getId())
                .type(notification.getType())
                .title(notification.getTitle())
                .message(notification.getMessage())
                .referenceType(notification.getReferenceType())
                .referenceId(notification.getReferenceId())
                .targetUrl(notification.getTargetUrl())
                .read(notification.isRead())
                .readAt(notification.getReadAt())
                .createdAt(notification.getCreatedAt())
                .build();
    }
}

