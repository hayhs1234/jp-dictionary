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
import com.jpdictionary.feedback.service.FeedbackService;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import com.jpdictionary.notification.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.net.URI;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class FeedbackServiceImpl implements FeedbackService {

    private static final String ADMIN_DISPLAY_LABEL = "Quản trị viên";
    private static final int DEFAULT_USER_PAGE_SIZE = 10;
    private static final int DEFAULT_ADMIN_PAGE_SIZE = 20;
    private static final int MAX_PAGE_SIZE = 50;
    private static final int MAX_PAGE_URL_LENGTH = 500;

    private final FeedbackRepository feedbackRepository;
    private final UserRepository userRepository;
    private final NotificationService notificationService;

    @Override
    @Transactional
    public FeedbackDto createFeedback(Long userId, CreateFeedbackRequest request) {
        User submitter = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy tài khoản người dùng."));

        String sanitizedPageUrl = sanitizePageUrl(request.getPageUrl());
        Feedback feedback = Feedback.builder()
                .userId(userId)
                .category(request.getCategory())
                .title(request.getTitle().trim())
                .content(request.getContent().trim())
                .pageUrl(sanitizedPageUrl)
                .status(FeedbackStatus.PENDING)
                .build();

        Feedback saved = feedbackRepository.save(feedback);
        notifyAdminsOfNewFeedback(submitter, saved);
        return toUserDto(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public FeedbackPageDto listMyFeedbacks(Long userId, int page, int size) {
        Pageable pageable = PageRequest.of(
                Math.max(0, page), normalizePageSize(size, DEFAULT_USER_PAGE_SIZE));
        Page<Feedback> result = feedbackRepository.findByUserIdOrderByCreatedAtDescIdDesc(userId, pageable);

        return FeedbackPageDto.builder()
                .items(result.getContent().stream().map(this::toUserDto).toList())
                .page(result.getNumber())
                .size(result.getSize())
                .totalItems(result.getTotalElements())
                .totalPages(result.getTotalPages())
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public FeedbackDto getMyFeedbackDetail(Long userId, Long feedbackId) {
        Feedback feedback = feedbackRepository.findByIdAndUserId(feedbackId, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy góp ý."));
        return toUserDto(feedback);
    }

    @Override
    @Transactional(readOnly = true)
    public AdminFeedbackPageDto listAdminFeedbacks(
            FeedbackStatus status,
            FeedbackCategory category,
            int page,
            int size
    ) {
        Pageable pageable = PageRequest.of(
                Math.max(0, page), normalizePageSize(size, DEFAULT_ADMIN_PAGE_SIZE));
        Page<Feedback> result = feedbackRepository.findForAdmin(status, category, pageable);
        Map<Long, User> usersById = loadUsersById(result.getContent());
        long pendingCount = feedbackRepository.countByStatus(FeedbackStatus.PENDING);

        List<AdminFeedbackDto> items = result.getContent().stream()
                .map(feedback -> toAdminDto(feedback, usersById.get(feedback.getUserId())))
                .toList();

        return AdminFeedbackPageDto.builder()
                .items(items)
                .page(result.getNumber())
                .size(result.getSize())
                .totalItems(result.getTotalElements())
                .totalPages(result.getTotalPages())
                .pendingCount(pendingCount)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public AdminFeedbackDto getAdminFeedbackDetail(Long feedbackId) {
        Feedback feedback = feedbackRepository.findById(feedbackId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy góp ý."));
        User submitter = userRepository.findById(feedback.getUserId()).orElse(null);
        return toAdminDto(feedback, submitter);
    }

    @Override
    @Transactional
    public AdminFeedbackDto updateAdminFeedback(
            Long adminId,
            Long feedbackId,
            AdminUpdateFeedbackRequest request
    ) {
        if (request == null || (request.getStatus() == null && request.getAdminReply() == null)) {
            throw new BadRequestException("Vui lòng cung cấp trạng thái hoặc nội dung phản hồi.");
        }
        String trimmedReply = normalizeAdminReply(request.getAdminReply());

        Feedback feedback = feedbackRepository.findById(feedbackId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy góp ý."));

        boolean isFirstReply = applyReplyAndStatus(feedback, adminId, trimmedReply, request.getStatus());
        Feedback saved = feedbackRepository.save(feedback);

        if (isFirstReply) {
            notifyAuthorOfReply(saved);
        }

        User submitter = userRepository.findById(saved.getUserId()).orElse(null);
        return toAdminDto(saved, submitter);
    }

    @Override
    @Transactional
    public void deleteAdminFeedback(Long feedbackId) {
        Feedback feedback = feedbackRepository.findById(feedbackId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy góp ý."));
        notificationService.deleteByReference(NotificationReferenceType.FEEDBACK, feedback.getId());
        feedbackRepository.delete(feedback);
    }

    private void notifyAdminsOfNewFeedback(User submitter, Feedback feedback) {
        List<Long> adminIds = userRepository.findByRoleAndActiveTrue(Role.ADMIN).stream()
                .map(User::getId)
                .filter(id -> id != null && !id.equals(submitter.getId()))
                .toList();
        if (adminIds.isEmpty()) {
            return;
        }
        String submitterLabel = resolveSubmitterLabel(submitter);
        notificationService.createNotifications(
                adminIds,
                NotificationType.FEEDBACK_NEW,
                "Feedback mới: " + feedback.getTitle(),
                submitterLabel + " đã gửi một góp ý mới.",
                NotificationReferenceType.FEEDBACK,
                feedback.getId(),
                "/admin?tab=feedback&feedbackId=" + feedback.getId()
        );
    }

    private void notifyAuthorOfReply(Feedback feedback) {
        notificationService.createNotification(
                feedback.getUserId(),
                NotificationType.FEEDBACK_REPLIED,
                "Quản trị viên đã phản hồi góp ý của bạn",
                feedback.getTitle(),
                NotificationReferenceType.FEEDBACK,
                feedback.getId(),
                "/feedback?selected=" + feedback.getId()
        );
    }

    private String normalizeAdminReply(String rawReply) {
        if (rawReply == null) {
            return null;
        }
        String trimmed = rawReply.trim();
        if (trimmed.isEmpty()) {
            throw new BadRequestException("Nội dung phản hồi không được để trống.");
        }
        return trimmed;
    }

    private boolean applyReplyAndStatus(
            Feedback feedback,
            Long adminId,
            String trimmedReply,
            FeedbackStatus requestedStatus
    ) {
        boolean wasEmpty = feedback.getAdminReply() == null || feedback.getAdminReply().isBlank();
        boolean isFirstReply = trimmedReply != null && wasEmpty;

        if (trimmedReply != null) {
            feedback.setAdminReply(trimmedReply);
            feedback.setRepliedBy(adminId);
            feedback.setRepliedAt(LocalDateTime.now());
        }

        if (requestedStatus != null) {
            feedback.setStatus(requestedStatus);
        } else if (isFirstReply) {
            feedback.setStatus(FeedbackStatus.RESOLVED);
        }

        return isFirstReply;
    }

    private String sanitizePageUrl(String rawPageUrl) {
        if (rawPageUrl == null) {
            return null;
        }
        String trimmed = rawPageUrl.trim();
        if (trimmed.isEmpty()) {
            return null;
        }
        if (trimmed.length() > MAX_PAGE_URL_LENGTH || containsControlOrWhitespace(trimmed)) {
            throw new BadRequestException("Đường dẫn trang không hợp lệ.");
        }
        if (trimmed.startsWith("/")) {
            if (trimmed.startsWith("//")) {
                throw new BadRequestException("Đường dẫn trang không hợp lệ.");
            }
            return trimmed;
        }
        if (isSafeAbsoluteHttpUrl(trimmed)) {
            return trimmed;
        }
        throw new BadRequestException("Đường dẫn trang không hợp lệ.");
    }

    private boolean containsControlOrWhitespace(String value) {
        for (int i = 0; i < value.length(); i++) {
            char ch = value.charAt(i);
            if (Character.isWhitespace(ch) || Character.isISOControl(ch)) {
                return true;
            }
        }
        return false;
    }

    private boolean isSafeAbsoluteHttpUrl(String value) {
        try {
            URI uri = URI.create(value);
            String scheme = uri.getScheme();
            if (scheme == null) {
                return false;
            }
            String lower = scheme.toLowerCase(Locale.ROOT);
            return ("http".equals(lower) || "https".equals(lower))
                    && uri.getHost() != null
                    && !uri.getHost().isBlank();
        } catch (IllegalArgumentException ex) {
            return false;
        }
    }

    private String resolveSubmitterLabel(User submitter) {
        if (submitter.getDisplayName() != null && !submitter.getDisplayName().isBlank()) {
            return submitter.getDisplayName().trim();
        }
        return "@" + submitter.getUsername();
    }

    private Map<Long, User> loadUsersById(List<Feedback> feedbacks) {
        Set<Long> userIds = feedbacks.stream()
                .map(Feedback::getUserId)
                .collect(Collectors.toSet());
        if (userIds.isEmpty()) {
            return Map.of();
        }
        return userRepository.findAllById(userIds).stream()
                .collect(Collectors.toMap(User::getId, Function.identity()));
    }

    private int normalizePageSize(int size, int defaultSize) {
        if (size <= 0) {
            return defaultSize;
        }
        return Math.min(size, MAX_PAGE_SIZE);
    }

    private FeedbackDto toUserDto(Feedback feedback) {
        boolean hasReply = feedback.getAdminReply() != null && !feedback.getAdminReply().isBlank();
        return FeedbackDto.builder()
                .id(feedback.getId())
                .category(feedback.getCategory())
                .title(feedback.getTitle())
                .content(feedback.getContent())
                .pageUrl(feedback.getPageUrl())
                .status(feedback.getStatus())
                .adminReply(feedback.getAdminReply())
                .repliedByLabel(hasReply ? ADMIN_DISPLAY_LABEL : null)
                .repliedAt(feedback.getRepliedAt())
                .createdAt(feedback.getCreatedAt())
                .updatedAt(feedback.getUpdatedAt())
                .build();
    }

    private AdminFeedbackDto toAdminDto(Feedback feedback, User submitter) {
        return AdminFeedbackDto.builder()
                .id(feedback.getId())
                .userId(feedback.getUserId())
                .username(submitter != null ? submitter.getUsername() : null)
                .displayName(submitter != null ? submitter.getDisplayName() : null)
                .email(submitter != null ? submitter.getEmail() : null)
                .category(feedback.getCategory())
                .title(feedback.getTitle())
                .content(feedback.getContent())
                .pageUrl(feedback.getPageUrl())
                .status(feedback.getStatus())
                .adminReply(feedback.getAdminReply())
                .repliedBy(feedback.getRepliedBy())
                .repliedAt(feedback.getRepliedAt())
                .createdAt(feedback.getCreatedAt())
                .updatedAt(feedback.getUpdatedAt())
                .build();
    }
}

