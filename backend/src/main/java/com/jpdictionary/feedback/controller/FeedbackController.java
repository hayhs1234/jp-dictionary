package com.jpdictionary.feedback.controller;

import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.feedback.dto.CreateFeedbackRequest;
import com.jpdictionary.feedback.dto.FeedbackDto;
import com.jpdictionary.feedback.dto.FeedbackPageDto;
import com.jpdictionary.feedback.service.FeedbackService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/feedbacks")
@RequiredArgsConstructor
public class FeedbackController {

    private final FeedbackService feedbackService;

    @PostMapping
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<FeedbackDto>> createFeedback(
            Authentication authentication,
            @Valid @RequestBody CreateFeedbackRequest request
    ) {
        Long userId = resolveUserId(authentication);
        FeedbackDto created = feedbackService.createFeedback(userId, request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Cảm ơn bạn! Góp ý đã được gửi thành công.", created));
    }

    @GetMapping("/me")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<FeedbackPageDto>> listMyFeedbacks(
            Authentication authentication,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "10") int size
    ) {
        Long userId = resolveUserId(authentication);
        return ResponseEntity.ok(ApiResponse.success(
                feedbackService.listMyFeedbacks(userId, page, size)));
    }

    @GetMapping("/me/{feedbackId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<FeedbackDto>> getMyFeedbackDetail(
            Authentication authentication,
            @PathVariable("feedbackId") Long feedbackId
    ) {
        Long userId = resolveUserId(authentication);
        return ResponseEntity.ok(ApiResponse.success(
                feedbackService.getMyFeedbackDetail(userId, feedbackId)));
    }

    private Long resolveUserId(Authentication authentication) {
        if (authentication != null && authentication.getPrincipal() instanceof UserPrincipal principal) {
            return principal.getId();
        }
        throw new AccessDeniedException("Không xác định được người dùng hiện tại.");
    }
}

