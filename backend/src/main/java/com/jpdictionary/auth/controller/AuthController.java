package com.jpdictionary.auth.controller;

import com.jpdictionary.auth.dto.AuthResponse;
import com.jpdictionary.auth.dto.ForgotPasswordRequest;
import com.jpdictionary.auth.dto.LoginRequest;
import com.jpdictionary.auth.dto.OtpDispatchResponse;
import com.jpdictionary.auth.dto.PasswordResetTokenResponse;
import com.jpdictionary.auth.dto.RegisterRequest;
import com.jpdictionary.auth.dto.ResendOtpRequest;
import com.jpdictionary.auth.dto.ResetPasswordRequest;
import com.jpdictionary.auth.dto.UpdateProfileRequest;
import com.jpdictionary.auth.dto.UserProfileDto;
import com.jpdictionary.auth.dto.VerifyOtpRequest;
import com.jpdictionary.auth.service.AuthService;
import com.jpdictionary.auth.service.PasswordResetService;
import com.jpdictionary.auth.service.RegistrationService;
import com.jpdictionary.common.response.ApiResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;
    private final RegistrationService registrationService;
    private final PasswordResetService passwordResetService;

    @PostMapping("/register")
    public ResponseEntity<ApiResponse<OtpDispatchResponse>> register(
            @Valid @RequestBody RegisterRequest request
    ) {
        OtpDispatchResponse response = registrationService.requestRegistrationOtp(request);
        return ResponseEntity.ok(
                ApiResponse.success("Mã OTP xác thực đã được gửi đến email của bạn", response));
    }

    @PostMapping("/register/verify-otp")
    public ResponseEntity<ApiResponse<AuthResponse>> verifyRegistrationOtp(
            @Valid @RequestBody VerifyOtpRequest request
    ) {
        AuthResponse response = registrationService.verifyOtpAndCreateUser(request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đăng ký tài khoản thành công", response));
    }

    @PostMapping("/register/resend-otp")
    public ResponseEntity<ApiResponse<OtpDispatchResponse>> resendRegistrationOtp(
            @Valid @RequestBody ResendOtpRequest request
    ) {
        OtpDispatchResponse response = registrationService.resendOtp(request);
        return ResponseEntity.ok(
                ApiResponse.success(
                        "Nếu email hợp lệ và đang chờ xác thực, mã OTP mới đã được gửi đến email của bạn",
                        response));
    }

    @PostMapping("/login")
    public ResponseEntity<ApiResponse<AuthResponse>> login(@Valid @RequestBody LoginRequest request) {
        AuthResponse response = authService.login(request);
        return ResponseEntity.ok(ApiResponse.success("Đăng nhập thành công", response));
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<ApiResponse<OtpDispatchResponse>> requestPasswordResetOtp(
            @Valid @RequestBody ForgotPasswordRequest request
    ) {
        OtpDispatchResponse response = passwordResetService.requestPasswordResetOtp(request);
        return ResponseEntity.ok(
                ApiResponse.success("Mã OTP đặt lại mật khẩu đã được gửi đến email của bạn", response));
    }

    @PostMapping("/forgot-password/resend-otp")
    public ResponseEntity<ApiResponse<OtpDispatchResponse>> resendPasswordResetOtp(
            @Valid @RequestBody ResendOtpRequest request
    ) {
        OtpDispatchResponse response = passwordResetService.resendPasswordResetOtp(request);
        return ResponseEntity.ok(
                ApiResponse.success("Mã OTP đặt lại mật khẩu mới đã được gửi đến email của bạn", response));
    }

    @PostMapping("/forgot-password/verify-otp")
    public ResponseEntity<ApiResponse<PasswordResetTokenResponse>> verifyPasswordResetOtp(
            @Valid @RequestBody VerifyOtpRequest request
    ) {
        PasswordResetTokenResponse response = passwordResetService.verifyPasswordResetOtp(request);
        return ResponseEntity.ok(
                ApiResponse.success("Xác thực mã OTP thành công. Vui lòng tạo mật khẩu mới.", response));
    }

    @PostMapping("/forgot-password/reset")
    public ResponseEntity<ApiResponse<Void>> resetPassword(
            @Valid @RequestBody ResetPasswordRequest request
    ) {
        passwordResetService.resetPassword(request);
        return ResponseEntity.ok(
                ApiResponse.success("Đặt lại mật khẩu thành công. Vui lòng đăng nhập bằng mật khẩu mới.", null));
    }

    @GetMapping("/me")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<UserProfileDto>> getCurrentUser(Authentication authentication) {
        UserProfileDto profile = authService.getCurrentUser(authentication.getName());
        return ResponseEntity.ok(ApiResponse.success(profile));
    }

    @PatchMapping("/me")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<UserProfileDto>> updateProfile(
            Authentication authentication,
            @Valid @RequestBody UpdateProfileRequest request
    ) {
        UserProfileDto updated = authService.updateProfile(authentication.getName(), request);
        return ResponseEntity.ok(ApiResponse.success("Cập nhật thông tin cá nhân thành công", updated));
    }

    @PostMapping("/logout")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<Void>> logout(
            @RequestHeader(value = HttpHeaders.AUTHORIZATION, required = false) String authorizationHeader
    ) {
        authService.logout(authorizationHeader);
        return ResponseEntity.ok(ApiResponse.success("Đăng xuất thành công", null));
    }
}

