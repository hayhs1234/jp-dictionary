package com.jpdictionary.auth.service;

import com.jpdictionary.auth.dto.ForgotPasswordRequest;
import com.jpdictionary.auth.dto.OtpDispatchResponse;
import com.jpdictionary.auth.dto.PasswordResetTokenResponse;
import com.jpdictionary.auth.dto.ResendOtpRequest;
import com.jpdictionary.auth.dto.ResetPasswordRequest;
import com.jpdictionary.auth.dto.VerifyOtpRequest;

public interface PasswordResetService {

    OtpDispatchResponse requestPasswordResetOtp(ForgotPasswordRequest request);

    OtpDispatchResponse resendPasswordResetOtp(ResendOtpRequest request);

    PasswordResetTokenResponse verifyPasswordResetOtp(VerifyOtpRequest request);

    void resetPassword(ResetPasswordRequest request);
}

