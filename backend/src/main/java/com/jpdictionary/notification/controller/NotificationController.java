package com.jpdictionary.notification.controller;

import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.notification.dto.NotificationDto;
import com.jpdictionary.notification.dto.NotificationPageDto;
import com.jpdictionary.notification.dto.UnreadNotificationCountDto;
import com.jpdictionary.notification.service.NotificationService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/notifications")
@RequiredArgsConstructor
public class NotificationController {

    private final NotificationService notificationService;

    @GetMapping
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<NotificationPageDto>> listNotifications(
            Authentication authentication,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "15") int size
    ) {
        Long userId = resolveUserId(authentication);
        return ResponseEntity.ok(ApiResponse.success(
                notificationService.listMyNotifications(userId, page, size)));
    }

    @GetMapping("/unread-count")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<UnreadNotificationCountDto>> getUnreadCount(
            Authentication authentication
    ) {
        Long userId = resolveUserId(authentication);
        long count = notificationService.countUnread(userId);
        return ResponseEntity.ok(ApiResponse.success(
                UnreadNotificationCountDto.builder().unreadCount(count).build()));
    }

    @PatchMapping("/{notificationId}/read")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<NotificationDto>> markAsRead(
            Authentication authentication,
            @PathVariable("notificationId") Long notificationId
    ) {
        Long userId = resolveUserId(authentication);
        NotificationDto dto = notificationService.markAsRead(userId, notificationId);
        return ResponseEntity.ok(ApiResponse.success("Đã đánh dấu thông báo là đã đọc.", dto));
    }

    @PatchMapping("/read-all")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<UnreadNotificationCountDto>> markAllAsRead(
            Authentication authentication
    ) {
        Long userId = resolveUserId(authentication);
        notificationService.markAllAsRead(userId);
        return ResponseEntity.ok(ApiResponse.success(
                "Đã đánh dấu tất cả thông báo là đã đọc.",
                UnreadNotificationCountDto.builder().unreadCount(0L).build()));
    }

    private Long resolveUserId(Authentication authentication) {
        if (authentication != null && authentication.getPrincipal() instanceof UserPrincipal principal) {
            return principal.getId();
        }
        throw new AccessDeniedException("Không xác định được người dùng hiện tại.");
    }
}

