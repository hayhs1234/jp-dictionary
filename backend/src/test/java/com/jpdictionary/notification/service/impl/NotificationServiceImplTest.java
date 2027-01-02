package com.jpdictionary.notification.service.impl;

import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.notification.dto.NotificationDto;
import com.jpdictionary.notification.dto.NotificationPageDto;
import com.jpdictionary.notification.entity.Notification;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import com.jpdictionary.notification.repository.NotificationRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class NotificationServiceImplTest {

    @Mock
    private NotificationRepository notificationRepository;

    @InjectMocks
    private NotificationServiceImpl notificationService;

    @Test
    void createNotification_savesSanitizedNotificationAndTruncatesLongMessage() {
        String longTitle = "A".repeat(180);
        String longMessage = "B".repeat(520);

        notificationService.createNotification(
                10L,
                NotificationType.FEEDBACK_REPLIED,
                longTitle,
                longMessage,
                NotificationReferenceType.FEEDBACK,
                42L,
                "/feedback?selected=42"
        );

        ArgumentCaptor<Notification> captor = ArgumentCaptor.forClass(Notification.class);
        verify(notificationRepository).save(captor.capture());
        Notification saved = captor.getValue();
        assertThat(saved.getRecipientId()).isEqualTo(10L);
        assertThat(saved.getType()).isEqualTo(NotificationType.FEEDBACK_REPLIED);
        assertThat(saved.getTitle()).hasSize(150);
        assertThat(saved.getMessage()).hasSize(500);
        assertThat(saved.getReferenceType()).isEqualTo(NotificationReferenceType.FEEDBACK);
        assertThat(saved.getReferenceId()).isEqualTo(42L);
        assertThat(saved.getTargetUrl()).isEqualTo("/feedback?selected=42");
        assertThat(saved.isRead()).isFalse();
    }

    @Test
    void createNotification_dropsUnsafeExternalOrProtocolRelativeTargetUrl() {
        notificationService.createNotification(
                10L,
                NotificationType.FEEDBACK_REPLIED,
                "Title",
                "Message",
                NotificationReferenceType.FEEDBACK,
                1L,
                "//evil.example/phish"
        );

        ArgumentCaptor<Notification> captor = ArgumentCaptor.forClass(Notification.class);
        verify(notificationRepository).save(captor.capture());
        assertThat(captor.getValue().getTargetUrl()).isNull();
    }

    @Test
    void createNotifications_deduplicatesAndIgnoresNullRecipients() {
        notificationService.createNotifications(
                Arrays.asList(1L, 2L, 1L, null),
                NotificationType.FEEDBACK_NEW,
                "Feedback mới",
                "Có góp ý mới",
                NotificationReferenceType.FEEDBACK,
                7L,
                "/admin?tab=feedback&feedbackId=7"
        );

        @SuppressWarnings("unchecked")
        ArgumentCaptor<List<Notification>> captor = ArgumentCaptor.forClass(List.class);
        verify(notificationRepository).saveAll(captor.capture());
        assertThat(captor.getValue())
                .extracting(Notification::getRecipientId)
                .containsExactly(1L, 2L);
    }

    @Test
    void listMyNotifications_clampsPageSizeAndIncludesUnreadCount() {
        Notification notification = Notification.builder()
                .id(5L)
                .recipientId(10L)
                .type(NotificationType.FEEDBACK_REPLIED)
                .title("Admin đã phản hồi")
                .message("Xem chi tiết")
                .referenceType(NotificationReferenceType.FEEDBACK)
                .referenceId(42L)
                .targetUrl("/feedback?selected=42")
                .read(false)
                .createdAt(LocalDateTime.of(2027, 1, 2, 9, 0))
                .build();

        when(notificationRepository.findByRecipientIdOrderByCreatedAtDescIdDesc(eq(10L), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(notification), PageRequest.of(0, 50), 1));
        when(notificationRepository.countByRecipientIdAndReadFalse(10L)).thenReturn(3L);

        NotificationPageDto page = notificationService.listMyNotifications(10L, -1, 200);

        ArgumentCaptor<Pageable> pageableCaptor = ArgumentCaptor.forClass(Pageable.class);
        verify(notificationRepository).findByRecipientIdOrderByCreatedAtDescIdDesc(eq(10L), pageableCaptor.capture());
        assertThat(pageableCaptor.getValue().getPageNumber()).isZero();
        assertThat(pageableCaptor.getValue().getPageSize()).isEqualTo(50);
        assertThat(page.getUnreadCount()).isEqualTo(3L);
        assertThat(page.getItems()).hasSize(1);
        assertThat(page.getItems().get(0).getId()).isEqualTo(5L);
    }

    @Test
    void markAsRead_marksUnreadNotificationAndIsIdempotentWhenAlreadyRead() {
        Notification unread = Notification.builder()
                .id(9L)
                .recipientId(10L)
                .type(NotificationType.FEEDBACK_REPLIED)
                .title("Title")
                .message("Msg")
                .read(false)
                .build();
        when(notificationRepository.findByIdAndRecipientId(9L, 10L)).thenReturn(Optional.of(unread));
        when(notificationRepository.save(any(Notification.class))).thenAnswer(inv -> inv.getArgument(0));

        NotificationDto dto = notificationService.markAsRead(10L, 9L);

        assertThat(dto.isRead()).isTrue();
        assertThat(dto.getReadAt()).isNotNull();
        verify(notificationRepository).save(unread);

        LocalDateTime readAt = dto.getReadAt();
        NotificationDto second = notificationService.markAsRead(10L, 9L);
        assertThat(second.getReadAt()).isEqualTo(readAt);
        verify(notificationRepository).save(unread);
    }

    @Test
    void markAsRead_throwsWhenNotOwnedOrMissing() {
        when(notificationRepository.findByIdAndRecipientId(99L, 10L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> notificationService.markAsRead(10L, 99L))
                .isInstanceOf(ResourceNotFoundException.class);
        verify(notificationRepository, never()).save(any());
    }

    @Test
    void markAllAsRead_andDeleteByReferenceDelegateToRepository() {
        notificationService.markAllAsRead(10L);
        verify(notificationRepository).markAllAsRead(eq(10L), any(LocalDateTime.class));

        notificationService.deleteByReference(NotificationReferenceType.FEEDBACK, 42L);
        verify(notificationRepository).deleteByReference(NotificationReferenceType.FEEDBACK, 42L);
    }
}

