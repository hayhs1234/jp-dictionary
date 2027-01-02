package com.jpdictionary.feedback.service;

import com.jpdictionary.feedback.dto.AdminFeedbackDto;
import com.jpdictionary.feedback.dto.AdminFeedbackPageDto;
import com.jpdictionary.feedback.dto.AdminUpdateFeedbackRequest;
import com.jpdictionary.feedback.dto.CreateFeedbackRequest;
import com.jpdictionary.feedback.dto.FeedbackDto;
import com.jpdictionary.feedback.dto.FeedbackPageDto;
import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;

public interface FeedbackService {

    FeedbackDto createFeedback(Long userId, CreateFeedbackRequest request);

    FeedbackPageDto listMyFeedbacks(Long userId, int page, int size);

    FeedbackDto getMyFeedbackDetail(Long userId, Long feedbackId);

    AdminFeedbackPageDto listAdminFeedbacks(
            FeedbackStatus status,
            FeedbackCategory category,
            int page,
            int size
    );

    AdminFeedbackDto getAdminFeedbackDetail(Long feedbackId);

    AdminFeedbackDto updateAdminFeedback(Long adminId, Long feedbackId, AdminUpdateFeedbackRequest request);

    void deleteAdminFeedback(Long feedbackId);
}

