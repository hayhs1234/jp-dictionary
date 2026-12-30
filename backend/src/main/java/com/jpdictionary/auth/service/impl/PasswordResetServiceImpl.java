package com.jpdictionary.auth.service.impl;

import com.jpdictionary.auth.config.RegistrationProperties;
import com.jpdictionary.auth.dto.ForgotPasswordRequest;
import com.jpdictionary.auth.dto.OtpDispatchResponse;
import com.jpdictionary.auth.dto.PasswordResetTokenResponse;
import com.jpdictionary.auth.dto.ResendOtpRequest;
import com.jpdictionary.auth.dto.ResetPasswordRequest;
import com.jpdictionary.auth.dto.VerifyOtpRequest;
import com.jpdictionary.auth.entity.PasswordReset;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.auth.service.PasswordResetService;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.InvalidOtpException;
import com.jpdictionary.common.exception.RateLimitExceededException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.config.RateLimitService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.Base64;
import java.util.HexFormat;
import java.util.Locale;

@Service
@RequiredArgsConstructor
public class PasswordResetServiceImpl implements PasswordResetService {

    static final long RESET_TOKEN_EXPIRATION_SECONDS = 600L;
    private static final int RESET_TOKEN_BYTES = 32;
    private static final String LOGIN_FAIL_BUCKET = "login_fail";
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    private final UserRepository userRepository;
    private final PasswordResetRepository passwordResetRepository;
    private final PasswordEncoder passwordEncoder;
    private final OtpEmailService otpEmailService;
    private final RegistrationProperties registrationProperties;
    private final RateLimitService rateLimitService;

    @Override
    @Transactional
    public OtpDispatchResponse requestPasswordResetOtp(ForgotPasswordRequest request) {
        return dispatchOtp(request.getEmail());
    }

    @Override
    @Transactional
    public OtpDispatchResponse resendPasswordResetOtp(ResendOtpRequest request) {
        return dispatchOtp(request.getEmail());
    }

    @Override
    @Transactional(noRollbackFor = InvalidOtpException.class)
    public PasswordResetTokenResponse verifyPasswordResetOtp(VerifyOtpRequest request) {
        String email = normalizeEmail(request.getEmail());
        String otp = request.getOtp().trim();
        PasswordReset reset = passwordResetRepository.findByEmailForUpdate(email)
                .orElseThrow(() -> new InvalidOtpException(
                        "Mã OTP không hợp lệ hoặc phiên xác thực đã hết hạn. Vui lòng yêu cầu gửi lại mã mới."));

        LocalDateTime now = LocalDateTime.now();
        validateOtpUsable(reset, now);
        verifyOtpCodeOrIncrementAttempts(reset, otp);

        String rawResetToken = generateResetToken();
        reset.setOtpHash(null);
        reset.setResetTokenHash(hashSha256(rawResetToken));
        reset.setResetTokenExpiresAt(now.plusSeconds(RESET_TOKEN_EXPIRATION_SECONDS));
        passwordResetRepository.save(reset);

        return PasswordResetTokenResponse.builder()
                .email(email)
                .resetToken(rawResetToken)
                .expiresInSeconds(RESET_TOKEN_EXPIRATION_SECONDS)
                .build();
    }

    @Override
    @Transactional
    public void resetPassword(ResetPasswordRequest request) {
        String email = normalizeEmail(request.getEmail());
        String rawResetToken = request.getResetToken().trim();
        PasswordReset reset = passwordResetRepository.findByEmailForUpdate(email)
                .orElseThrow(() -> new InvalidOtpException(
                        "Phiên đặt lại mật khẩu không hợp lệ hoặc đã hết hạn. Vui lòng thực hiện lại."));

        LocalDateTime now = LocalDateTime.now();
        validateResetTokenUsable(reset, rawResetToken, now);

        User user = findActiveUserByEmail(email);
        if (passwordEncoder.matches(request.getNewPassword(), user.getPasswordHash())) {
            throw new BadRequestException("Mật khẩu mới không được trùng với mật khẩu hiện tại.");
        }

        user.setPasswordHash(passwordEncoder.encode(request.getNewPassword()));
        user.setTokenVersion(user.getTokenVersion() + 1);
        userRepository.save(user);
        passwordResetRepository.delete(reset);

        rateLimitService.reset(LOGIN_FAIL_BUCKET, user.getEmail().toLowerCase(Locale.ROOT));
        rateLimitService.reset(LOGIN_FAIL_BUCKET, user.getUsername().toLowerCase(Locale.ROOT));
    }

    private OtpDispatchResponse dispatchOtp(String rawEmail) {
        String email = normalizeEmail(rawEmail);
        LocalDateTime now = LocalDateTime.now();
        passwordResetRepository.deleteExpired(now);

        User user = findActiveUserByEmail(email);
        PasswordReset reset = passwordResetRepository.findByEmailForUpdate(email)
                .orElseGet(PasswordReset::new);

        int nextResendCount = resolveNextResendCount(reset, now);
        String rawOtp = generateNumericOtp(registrationProperties.getOtpLength());

        reset.setUserId(user.getId());
        reset.setEmail(email);
        reset.setOtpHash(passwordEncoder.encode(rawOtp));
        reset.setResetTokenHash(null);
        reset.setResetTokenExpiresAt(null);
        reset.setExpiresAt(now.plusSeconds(registrationProperties.getOtpExpirationSeconds()));
        reset.setLastSentAt(now);
        reset.setAttemptCount(0);
        reset.setResendCount(nextResendCount);
        passwordResetRepository.save(reset);

        long ttlMinutes = Math.max(1L, registrationProperties.getOtpExpirationSeconds() / 60L);
        otpEmailService.sendPasswordResetOtp(email, user.getDisplayName(), rawOtp, ttlMinutes);

        return OtpDispatchResponse.builder()
                .email(email)
                .expiresInSeconds(registrationProperties.getOtpExpirationSeconds())
                .resendCooldownSeconds(registrationProperties.getResendCooldownSeconds())
                .build();
    }

    private User findActiveUserByEmail(String email) {
        User user = userRepository.findByEmailIgnoreCase(email)
                .orElseThrow(() -> new ResourceNotFoundException("Tài khoản với email này không tồn tại."));
        if (!user.isActive()) {
            throw new BadRequestException(
                    "Tài khoản này đã bị vô hiệu hóa. Vui lòng liên hệ quản trị viên.");
        }
        return user;
    }

    private int resolveNextResendCount(PasswordReset reset, LocalDateTime now) {
        if (reset.getId() == null) {
            return 0;
        }
        long elapsedSeconds = Duration.between(reset.getLastSentAt(), now).getSeconds();
        long cooldownSeconds = registrationProperties.getResendCooldownSeconds();
        if (elapsedSeconds < cooldownSeconds) {
            long waitSeconds = Math.max(1L, cooldownSeconds - elapsedSeconds);
            throw new RateLimitExceededException(
                    "Vui lòng đợi " + waitSeconds + " giây trước khi gửi lại mã OTP.");
        }
        int nextCount = reset.getResendCount() + 1;
        if (nextCount > registrationProperties.getMaxResends()) {
            throw new RateLimitExceededException(
                    "Bạn đã vượt quá số lần gửi lại mã OTP cho phép. Vui lòng thử lại sau.");
        }
        return nextCount;
    }

    private void validateOtpUsable(PasswordReset reset, LocalDateTime now) {
        if (reset.getOtpHash() == null || reset.getOtpHash().isBlank()) {
            throw new InvalidOtpException(
                    "Mã OTP đã được sử dụng hoặc không hợp lệ. Vui lòng yêu cầu gửi lại mã mới.");
        }
        if (reset.getExpiresAt().isBefore(now)) {
            throw new InvalidOtpException("Mã OTP đã hết hạn. Vui lòng yêu cầu gửi lại mã mới.");
        }
        if (reset.getAttemptCount() >= registrationProperties.getMaxAttempts()) {
            throw new InvalidOtpException(
                    "Bạn đã nhập sai OTP quá số lần cho phép. Vui lòng yêu cầu gửi lại mã mới.");
        }
    }

    private void verifyOtpCodeOrIncrementAttempts(PasswordReset reset, String otp) {
        if (passwordEncoder.matches(otp, reset.getOtpHash())) {
            return;
        }
        int updatedAttempts = reset.getAttemptCount() + 1;
        reset.setAttemptCount(updatedAttempts);
        passwordResetRepository.save(reset);

        int remaining = Math.max(0, registrationProperties.getMaxAttempts() - updatedAttempts);
        if (remaining == 0) {
            throw new InvalidOtpException(
                    "Mã OTP không chính xác. Bạn đã hết lượt thử, vui lòng yêu cầu gửi lại mã mới.");
        }
        throw new InvalidOtpException(
                "Mã OTP không chính xác. Bạn còn " + remaining + " lần thử.");
    }

    private void validateResetTokenUsable(PasswordReset reset, String rawResetToken, LocalDateTime now) {
        String storedHash = reset.getResetTokenHash();
        LocalDateTime expiresAt = reset.getResetTokenExpiresAt();
        if (storedHash == null || storedHash.isBlank() || expiresAt == null || expiresAt.isBefore(now)) {
            throw new InvalidOtpException(
                    "Phiên đặt lại mật khẩu không hợp lệ hoặc đã hết hạn. Vui lòng thực hiện lại.");
        }
        String candidateHash = hashSha256(rawResetToken);
        boolean matches = MessageDigest.isEqual(
                storedHash.getBytes(StandardCharsets.UTF_8),
                candidateHash.getBytes(StandardCharsets.UTF_8));
        if (!matches) {
            throw new InvalidOtpException(
                    "Phiên đặt lại mật khẩu không hợp lệ hoặc đã hết hạn. Vui lòng thực hiện lại.");
        }
    }

    private String generateNumericOtp(int length) {
        int digits = Math.max(4, length);
        StringBuilder sb = new StringBuilder(digits);
        for (int i = 0; i < digits; i++) {
            sb.append(SECURE_RANDOM.nextInt(10));
        }
        return sb.toString();
    }

    private String generateResetToken() {
        byte[] bytes = new byte[RESET_TOKEN_BYTES];
        SECURE_RANDOM.nextBytes(bytes);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    private String hashSha256(String value) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(value.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException("SHA-256 algorithm is unavailable", ex);
        }
    }

    private String normalizeEmail(String email) {
        return email == null ? "" : email.trim().toLowerCase(Locale.ROOT);
    }
}

