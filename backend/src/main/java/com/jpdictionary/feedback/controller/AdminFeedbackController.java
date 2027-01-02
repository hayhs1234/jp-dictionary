package com.jpdictionary.feedback.controller;

import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.feedback.dto.AdminFeedbackDto;
import com.jpdictionary.feedback.dto.AdminFeedbackPageDto;
import com.jpdictionary.feedback.dto.AdminUpdateFeedbackRequest;
import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;
import com.jpdictionary.feedback.service.FeedbackService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/admin/feedbacks")
@RequiredArgsConstructor
public class AdminFeedbackController {

    private final FeedbackService feedbackService;

    @GetMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<AdminFeedbackPageDto>> listFeedbacks(
            @RequestParam(name = "status", required = false) FeedbackStatus status,
            @RequestParam(name = "category", required = false) FeedbackCategory category,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "20") int size
    ) {
        return ResponseEntity.ok(ApiResponse.success(
                feedbackService.listAdminFeedbacks(status, category, page, size)));
    }

    @GetMapping("/{feedbackId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<AdminFeedbackDto>> getFeedbackDetail(
            @PathVariable("feedbackId") Long feedbackId
    ) {
        return ResponseEntity.ok(ApiResponse.success(feedbackService.getAdminFeedbackDetail(feedbackId)));
    }

    @PatchMapping("/{feedbackId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<AdminFeedbackDto>> updateFeedback(
            Authentication authentication,
            @PathVariable("feedbackId") Long feedbackId,
            @Valid @RequestBody AdminUpdateFeedbackRequest request
    ) {
        Long adminId = resolveUserId(authentication);
        AdminFeedbackDto updated = feedbackService.updateAdminFeedback(adminId, feedbackId, request);
        return ResponseEntity.ok(ApiResponse.success("Đã cập nhật góp ý.", updated));
    }

    @DeleteMapping("/{feedbackId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Void>> deleteFeedback(
            @PathVariable("feedbackId") Long feedbackId
    ) {
        feedbackService.deleteAdminFeedback(feedbackId);
        return ResponseEntity.ok(ApiResponse.success("Đã xóa góp ý.", null));
    }

    private Long resolveUserId(Authentication authentication) {
        if (authentication != null && authentication.getPrincipal() instanceof UserPrincipal principal) {
            return principal.getId();
        }
        throw new AccessDeniedException("Không xác định được người dùng hiện tại.");
    }
}

