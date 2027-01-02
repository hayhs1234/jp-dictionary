package com.jpdictionary.feedback.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.feedback.dto.AdminFeedbackDto;
import com.jpdictionary.feedback.dto.AdminFeedbackPageDto;
import com.jpdictionary.feedback.dto.AdminUpdateFeedbackRequest;
import com.jpdictionary.feedback.dto.CreateFeedbackRequest;
import com.jpdictionary.feedback.dto.FeedbackDto;
import com.jpdictionary.feedback.dto.FeedbackPageDto;
import com.jpdictionary.feedback.entity.Feedback;
import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import com.jpdictionary.notification.service.NotificationService;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.inOrder;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class FeedbackServiceImplTest {

    @Mock
    private FeedbackRepository feedbackRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private NotificationService notificationService;

    @InjectMocks
    private FeedbackServiceImpl feedbackService;

    @Test
    void createFeedback_savesPendingAndNotifiesAllActiveAdmins() {
        User user = user(10L, "alice", "Alice Nguyen", "alice@example.com", Role.USER);
        User admin1 = user(1L, "admin1", "Admin 1", "admin1@example.com", Role.ADMIN);
        User admin2 = user(2L, "admin2", "Admin 2", "admin2@example.com", Role.ADMIN);
        CreateFeedbackRequest request = CreateFeedbackRequest.builder()
                .category(FeedbackCategory.BUG)
                .title("  Lỗi hiển thị furigana  ")
                .content("  Khi tra từ bị lệch dòng  ")
                .pageUrl(" /search?q=猫 ")
                .build();

        when(userRepository.findById(10L)).thenReturn(Optional.of(user));
        when(userRepository.findByRoleAndActiveTrue(Role.ADMIN)).thenReturn(List.of(admin1, admin2));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> {
            Feedback f = inv.getArgument(0);
            f.setId(55L);
            return f;
        });

        FeedbackDto created = feedbackService.createFeedback(10L, request);

        assertThat(created.getId()).isEqualTo(55L);
        assertThat(created.getStatus()).isEqualTo(FeedbackStatus.PENDING);
        assertThat(created.getTitle()).isEqualTo("Lỗi hiển thị furigana");
        assertThat(created.getContent()).isEqualTo("Khi tra từ bị lệch dòng");
        assertThat(created.getPageUrl()).isEqualTo("/search?q=猫");
        assertThat(created.getRepliedByLabel()).isNull();

        verify(notificationService).createNotifications(
                eq(List.of(1L, 2L)),
                eq(NotificationType.FEEDBACK_NEW),
                eq("Feedback mới: Lỗi hiển thị furigana"),
                eq("Alice Nguyen đã gửi một góp ý mới."),
                eq(NotificationReferenceType.FEEDBACK),
                eq(55L),
                eq("/admin?tab=feedback&feedbackId=55")
        );
    }

    @Test
    void createFeedback_rejectsUnsafePageUrl() {
        User user = user(10L, "alice", "Alice", "alice@example.com", Role.USER);
        when(userRepository.findById(10L)).thenReturn(Optional.of(user));

        CreateFeedbackRequest jsUrl = CreateFeedbackRequest.builder()
                .category(FeedbackCategory.BUG)
                .title("Test")
                .content("Content")
                .pageUrl("javascript:alert(1)")
                .build();
        assertThatThrownBy(() -> feedbackService.createFeedback(10L, jsUrl))
                .isInstanceOf(BadRequestException.class);

        CreateFeedbackRequest protoRelative = CreateFeedbackRequest.builder()
                .category(FeedbackCategory.BUG)
                .title("Test")
                .content("Content")
                .pageUrl("//evil.example/path")
                .build();
        assertThatThrownBy(() -> feedbackService.createFeedback(10L, protoRelative))
                .isInstanceOf(BadRequestException.class);
        verify(feedbackRepository, never()).save(any());
    }

    @Test
    void createFeedback_whenAdminSubmits_doesNotNotifySelf() {
        User admin1 = user(1L, "admin1", "Admin 1", "admin1@example.com", Role.ADMIN);
        User admin2 = user(2L, "admin2", "Admin 2", "admin2@example.com", Role.ADMIN);
        CreateFeedbackRequest request = CreateFeedbackRequest.builder()
                .category(FeedbackCategory.FEATURE_REQUEST)
                .title("Tự test góp ý")
                .content("Nội dung kiểm thử")
                .pageUrl("https://komorebi.example/decks")
                .build();

        when(userRepository.findById(1L)).thenReturn(Optional.of(admin1));
        when(userRepository.findByRoleAndActiveTrue(Role.ADMIN)).thenReturn(List.of(admin1, admin2));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> {
            Feedback f = inv.getArgument(0);
            f.setId(88L);
            return f;
        });

        feedbackService.createFeedback(1L, request);

        verify(notificationService).createNotifications(
                eq(List.of(2L)),
                eq(NotificationType.FEEDBACK_NEW),
                anyString(),
                anyString(),
                eq(NotificationReferenceType.FEEDBACK),
                eq(88L),
                eq("/admin?tab=feedback&feedbackId=88")
        );
    }

    @Test
    void createFeedback_whenOnlySubmittingAdminExists_skipsNotificationCall() {
        User admin1 = user(1L, "admin1", "Admin 1", "admin1@example.com", Role.ADMIN);
        CreateFeedbackRequest request = CreateFeedbackRequest.builder()
                .category(FeedbackCategory.OTHER)
                .title("Solo admin")
                .content("Test")
                .build();

        when(userRepository.findById(1L)).thenReturn(Optional.of(admin1));
        when(userRepository.findByRoleAndActiveTrue(Role.ADMIN)).thenReturn(List.of(admin1));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> {
            Feedback f = inv.getArgument(0);
            f.setId(9L);
            return f;
        });

        feedbackService.createFeedback(1L, request);

        verify(notificationService, never()).createNotifications(anyList(), any(), any(), any(), any(), any(), any());
    }

    @Test
    void listAndGetMyFeedback_masksAdminIdentityAndChecksOwnership() {
        Feedback feedback = Feedback.builder()
                .id(12L)
                .userId(10L)
                .category(FeedbackCategory.DATA_ERROR)
                .title("Sai nghĩa")
                .content("Chi tiết")
                .status(FeedbackStatus.RESOLVED)
                .adminReply("Đã cập nhật nghĩa mới.")
                .repliedBy(1L)
                .repliedAt(LocalDateTime.of(2027, 1, 2, 10, 0))
                .build();

        when(feedbackRepository.findByUserIdOrderByCreatedAtDescIdDesc(eq(10L), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(feedback), PageRequest.of(0, 10), 1));
        when(feedbackRepository.findByIdAndUserId(12L, 10L)).thenReturn(Optional.of(feedback));
        when(feedbackRepository.findByIdAndUserId(12L, 99L)).thenReturn(Optional.empty());

        FeedbackPageDto page = feedbackService.listMyFeedbacks(10L, 0, 10);
        assertThat(page.getItems()).hasSize(1);
        assertThat(page.getItems().get(0).getRepliedByLabel()).isEqualTo("Quản trị viên");

        FeedbackDto detail = feedbackService.getMyFeedbackDetail(10L, 12L);
        assertThat(detail.getAdminReply()).isEqualTo("Đã cập nhật nghĩa mới.");
        assertThat(detail.getRepliedByLabel()).isEqualTo("Quản trị viên");

        assertThatThrownBy(() -> feedbackService.getMyFeedbackDetail(99L, 12L))
                .isInstanceOf(ResourceNotFoundException.class);
    }

    @Test
    void listAdminFeedbacks_filtersAndIncludesPendingCountAndSubmitterInfo() {
        Feedback feedback = Feedback.builder()
                .id(3L)
                .userId(10L)
                .category(FeedbackCategory.BUG)
                .title("Lỗi mobile")
                .content("Bị tràn ngang")
                .status(FeedbackStatus.PENDING)
                .build();
        User alice = user(10L, "alice", "Alice", "alice@example.com", Role.USER);

        when(feedbackRepository.findForAdmin(eq(FeedbackStatus.PENDING), eq(FeedbackCategory.BUG), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(feedback), PageRequest.of(0, 20), 1));
        when(userRepository.findAllById(any())).thenReturn(List.of(alice));
        when(feedbackRepository.countByStatus(FeedbackStatus.PENDING)).thenReturn(4L);

        AdminFeedbackPageDto page = feedbackService.listAdminFeedbacks(
                FeedbackStatus.PENDING, FeedbackCategory.BUG, 0, 20);

        assertThat(page.getPendingCount()).isEqualTo(4L);
        assertThat(page.getItems()).hasSize(1);
        AdminFeedbackDto dto = page.getItems().get(0);
        assertThat(dto.getUsername()).isEqualTo("alice");
        assertThat(dto.getDisplayName()).isEqualTo("Alice");
        assertThat(dto.getEmail()).isEqualTo("alice@example.com");
    }

    @Test
    void updateAdminFeedback_firstReplyDefaultsToResolvedAndNotifiesAuthor() {
        Feedback feedback = Feedback.builder()
                .id(20L)
                .userId(10L)
                .category(FeedbackCategory.BUG)
                .title("Lỗi tìm kiếm")
                .content("Chi tiết")
                .status(FeedbackStatus.PENDING)
                .build();
        User alice = user(10L, "alice", "Alice", "alice@example.com", Role.USER);

        when(feedbackRepository.findById(20L)).thenReturn(Optional.of(feedback));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> inv.getArgument(0));
        when(userRepository.findById(10L)).thenReturn(Optional.of(alice));

        AdminFeedbackDto updated = feedbackService.updateAdminFeedback(
                1L, 20L, AdminUpdateFeedbackRequest.builder().adminReply("  Đã sửa xong rồi nhé.  ").build());

        assertThat(updated.getStatus()).isEqualTo(FeedbackStatus.RESOLVED);
        assertThat(updated.getAdminReply()).isEqualTo("Đã sửa xong rồi nhé.");
        assertThat(updated.getRepliedBy()).isEqualTo(1L);
        assertThat(updated.getRepliedAt()).isNotNull();

        verify(notificationService).createNotification(
                10L,
                NotificationType.FEEDBACK_REPLIED,
                "Quản trị viên đã phản hồi góp ý của bạn",
                "Lỗi tìm kiếm",
                NotificationReferenceType.FEEDBACK,
                20L,
                "/feedback?selected=20"
        );
    }

    @Test
    void updateAdminFeedback_firstReplyRespectsExplicitStatus() {
        Feedback feedback = Feedback.builder()
                .id(21L)
                .userId(10L)
                .category(FeedbackCategory.BUG)
                .title("Đang kiểm tra")
                .content("Chi tiết")
                .status(FeedbackStatus.PENDING)
                .build();

        when(feedbackRepository.findById(21L)).thenReturn(Optional.of(feedback));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> inv.getArgument(0));
        when(userRepository.findById(10L)).thenReturn(Optional.empty());

        AdminFeedbackDto updated = feedbackService.updateAdminFeedback(
                1L,
                21L,
                AdminUpdateFeedbackRequest.builder()
                        .status(FeedbackStatus.IN_PROGRESS)
                        .adminReply("Team đang xử lý.")
                        .build()
        );

        assertThat(updated.getStatus()).isEqualTo(FeedbackStatus.IN_PROGRESS);
        verify(notificationService).createNotification(
                eq(10L),
                eq(NotificationType.FEEDBACK_REPLIED),
                anyString(),
                anyString(),
                eq(NotificationReferenceType.FEEDBACK),
                eq(21L),
                eq("/feedback?selected=21")
        );
    }

    @Test
    void updateAdminFeedback_editingExistingReplyDoesNotRenotify() {
        Feedback feedback = Feedback.builder()
                .id(22L)
                .userId(10L)
                .title("Góp ý")
                .status(FeedbackStatus.RESOLVED)
                .adminReply("Phản hồi cũ")
                .repliedBy(1L)
                .build();

        when(feedbackRepository.findById(22L)).thenReturn(Optional.of(feedback));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> inv.getArgument(0));
        when(userRepository.findById(10L)).thenReturn(Optional.empty());

        AdminFeedbackDto updated = feedbackService.updateAdminFeedback(
                2L, 22L, AdminUpdateFeedbackRequest.builder().adminReply("Phản hồi đã chỉnh sửa").build());

        assertThat(updated.getAdminReply()).isEqualTo("Phản hồi đã chỉnh sửa");
        assertThat(updated.getRepliedBy()).isEqualTo(2L);
        verify(notificationService, never()).createNotification(any(), any(), any(), any(), any(), any(), any());
    }

    @Test
    void updateAdminFeedback_statusChangeOnlyDoesNotNotify() {
        Feedback feedback = Feedback.builder()
                .id(23L)
                .userId(10L)
                .title("Góp ý")
                .status(FeedbackStatus.PENDING)
                .build();

        when(feedbackRepository.findById(23L)).thenReturn(Optional.of(feedback));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> inv.getArgument(0));
        when(userRepository.findById(10L)).thenReturn(Optional.empty());

        AdminFeedbackDto updated = feedbackService.updateAdminFeedback(
                1L, 23L, AdminUpdateFeedbackRequest.builder().status(FeedbackStatus.IN_PROGRESS).build());

        assertThat(updated.getStatus()).isEqualTo(FeedbackStatus.IN_PROGRESS);
        assertThat(updated.getAdminReply()).isNull();
        verify(notificationService, never()).createNotification(any(), any(), any(), any(), any(), any(), any());
    }

    @Test
    void updateAdminFeedback_rejectsEmptyPayloadOrBlankReply() {
        assertThatThrownBy(() -> feedbackService.updateAdminFeedback(
                1L, 1L, AdminUpdateFeedbackRequest.builder().build()))
                .isInstanceOf(BadRequestException.class);

        assertThatThrownBy(() -> feedbackService.updateAdminFeedback(
                1L, 1L, AdminUpdateFeedbackRequest.builder().adminReply("   ").build()))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    void deleteAdminFeedback_deletesNotificationsBeforeFeedback() {
        Feedback feedback = Feedback.builder().id(30L).userId(10L).build();
        when(feedbackRepository.findById(30L)).thenReturn(Optional.of(feedback));

        feedbackService.deleteAdminFeedback(30L);

        var order = inOrder(notificationService, feedbackRepository);
        order.verify(notificationService).deleteByReference(NotificationReferenceType.FEEDBACK, 30L);
        order.verify(feedbackRepository).delete(feedback);
    }

    private User user(Long id, String username, String displayName, String email, Role role) {
        return User.builder()
                .id(id)
                .username(username)
                .displayName(displayName)
                .email(email)
                .role(role)
                .active(true)
                .build();
    }
}

