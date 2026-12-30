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
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.InvalidOtpException;
import com.jpdictionary.common.exception.RateLimitExceededException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.config.RateLimitService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.LocalDateTime;
import java.util.HexFormat;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class PasswordResetServiceImplTest {

    @Mock
    private UserRepository userRepository;

    @Mock
    private PasswordResetRepository passwordResetRepository;

    @Mock
    private OtpEmailService otpEmailService;

    @Mock
    private RateLimitService rateLimitService;

    private PasswordEncoder passwordEncoder;
    private RegistrationProperties registrationProperties;
    private PasswordResetServiceImpl service;

    @BeforeEach
    void setUp() {
        passwordEncoder = new BCryptPasswordEncoder();
        registrationProperties = new RegistrationProperties();
        registrationProperties.setOtpLength(6);
        registrationProperties.setOtpExpirationSeconds(300L);
        registrationProperties.setMaxAttempts(5);
        registrationProperties.setResendCooldownSeconds(60L);
        registrationProperties.setMaxResends(5);

        service = new PasswordResetServiceImpl(
                userRepository,
                passwordResetRepository,
                passwordEncoder,
                otpEmailService,
                registrationProperties,
                rateLimitService
        );
    }

    @Test
    @DisplayName("Should reject unknown email with ResourceNotFoundException")
    void testRequestOtpUnknownEmail() {
        when(userRepository.findByEmailIgnoreCase("missing@gmail.com")).thenReturn(Optional.empty());

        ResourceNotFoundException ex = assertThrows(
                ResourceNotFoundException.class,
                () -> service.requestPasswordResetOtp(new ForgotPasswordRequest("Missing@gmail.com"))
        );
        assertEquals("Tài khoản với email này không tồn tại.", ex.getMessage());
        verify(otpEmailService, never()).sendPasswordResetOtp(any(), any(), any(), eq(5L));
    }

    @Test
    @DisplayName("Should reject inactive user account with BadRequestException")
    void testRequestOtpInactiveUser() {
        User inactive = buildUser(1L, "locked@gmail.com", "locked_user", "OldPass1", Role.USER, false, 0);
        when(userRepository.findByEmailIgnoreCase("locked@gmail.com")).thenReturn(Optional.of(inactive));

        assertThrows(
                BadRequestException.class,
                () -> service.requestPasswordResetOtp(new ForgotPasswordRequest("locked@gmail.com"))
        );
        verify(otpEmailService, never()).sendPasswordResetOtp(any(), any(), any(), eq(5L));
    }

    @Test
    @DisplayName("Should allow ADMIN and USER to request OTP and clear any previous reset token")
    void testRequestOtpAllowsAdminAndClearsPriorResetToken() {
        User admin = buildUser(2L, "admin@komorebi.jp", "admin_user", "AdminPass1", Role.ADMIN, true, 0);
        PasswordReset existing = PasswordReset.builder()
                .id(5L)
                .userId(2L)
                .email("admin@komorebi.jp")
                .resetTokenHash("stale-token-hash")
                .resetTokenExpiresAt(LocalDateTime.now().plusMinutes(5))
                .expiresAt(LocalDateTime.now().minusMinutes(1))
                .lastSentAt(LocalDateTime.now().minusSeconds(90))
                .attemptCount(3)
                .resendCount(1)
                .build();

        when(userRepository.findByEmailIgnoreCase("admin@komorebi.jp")).thenReturn(Optional.of(admin));
        when(passwordResetRepository.findByEmailForUpdate("admin@komorebi.jp")).thenReturn(Optional.of(existing));
        when(passwordResetRepository.save(any(PasswordReset.class))).thenAnswer(inv -> inv.getArgument(0));

        OtpDispatchResponse response =
                service.requestPasswordResetOtp(new ForgotPasswordRequest("ADMIN@komorebi.jp"));

        assertEquals("admin@komorebi.jp", response.getEmail());
        assertEquals(300L, response.getExpiresInSeconds());
        assertEquals(60L, response.getResendCooldownSeconds());
        assertNull(existing.getResetTokenHash());
        assertNull(existing.getResetTokenExpiresAt());
        assertEquals(0, existing.getAttemptCount());
        assertEquals(2, existing.getResendCount());

        ArgumentCaptor<String> otpCaptor = ArgumentCaptor.forClass(String.class);
        verify(otpEmailService).sendPasswordResetOtp(
                eq("admin@komorebi.jp"), eq("Test User"), otpCaptor.capture(), eq(5L));
        assertTrue(passwordEncoder.matches(otpCaptor.getValue(), existing.getOtpHash()));
    }

    @Test
    @DisplayName("Should enforce resend cooldown and maxResends limit")
    void testResendCooldownAndMaxLimit() {
        User user = buildUser(1L, "user@gmail.com", "user1", "OldPass1", Role.USER, true, 0);
        when(userRepository.findByEmailIgnoreCase("user@gmail.com")).thenReturn(Optional.of(user));

        PasswordReset cooling = PasswordReset.builder()
                .id(1L)
                .userId(1L)
                .email("user@gmail.com")
                .lastSentAt(LocalDateTime.now().minusSeconds(20))
                .resendCount(0)
                .build();
        when(passwordResetRepository.findByEmailForUpdate("user@gmail.com")).thenReturn(Optional.of(cooling));
        assertThrows(
                RateLimitExceededException.class,
                () -> service.resendPasswordResetOtp(new ResendOtpRequest("user@gmail.com"))
        );

        cooling.setLastSentAt(LocalDateTime.now().minusSeconds(120));
        cooling.setResendCount(5);
        assertThrows(
                RateLimitExceededException.class,
                () -> service.resendPasswordResetOtp(new ResendOtpRequest("user@gmail.com"))
        );
    }

    @Test
    @DisplayName("Should increment attempt count on wrong OTP and issue hashed resetToken on valid OTP")
    void testVerifyOtpAttemptsAndSuccess() {
        PasswordReset reset = PasswordReset.builder()
                .id(3L)
                .userId(1L)
                .email("user@gmail.com")
                .otpHash(passwordEncoder.encode("123456"))
                .expiresAt(LocalDateTime.now().plusMinutes(4))
                .lastSentAt(LocalDateTime.now())
                .attemptCount(0)
                .resendCount(0)
                .build();
        when(passwordResetRepository.findByEmailForUpdate("user@gmail.com")).thenReturn(Optional.of(reset));
        when(passwordResetRepository.save(any(PasswordReset.class))).thenAnswer(inv -> inv.getArgument(0));

        InvalidOtpException wrongEx = assertThrows(
                InvalidOtpException.class,
                () -> service.verifyPasswordResetOtp(new VerifyOtpRequest("user@gmail.com", "000000"))
        );
        assertTrue(wrongEx.getMessage().contains("4 lần thử"));
        assertEquals(1, reset.getAttemptCount());

        PasswordResetTokenResponse tokenResp =
                service.verifyPasswordResetOtp(new VerifyOtpRequest("user@gmail.com", "123456"));
        assertEquals("user@gmail.com", tokenResp.getEmail());
        assertEquals(PasswordResetServiceImpl.RESET_TOKEN_EXPIRATION_SECONDS, tokenResp.getExpiresInSeconds());
        assertNotNull(tokenResp.getResetToken());
        assertNull(reset.getOtpHash());
        assertEquals(sha256(tokenResp.getResetToken()), reset.getResetTokenHash());
        assertNotNull(reset.getResetTokenExpiresAt());
    }

    @Test
    @DisplayName("Should reject expired, already-used, or over-attempted OTP")
    void testVerifyOtpInvalidStates() {
        when(passwordResetRepository.findByEmailForUpdate("none@gmail.com")).thenReturn(Optional.empty());
        assertThrows(
                InvalidOtpException.class,
                () -> service.verifyPasswordResetOtp(new VerifyOtpRequest("none@gmail.com", "123456"))
        );

        PasswordReset used = PasswordReset.builder()
                .id(4L)
                .otpHash(null)
                .expiresAt(LocalDateTime.now().plusMinutes(4))
                .attemptCount(0)
                .build();
        when(passwordResetRepository.findByEmailForUpdate("used@gmail.com")).thenReturn(Optional.of(used));
        assertThrows(
                InvalidOtpException.class,
                () -> service.verifyPasswordResetOtp(new VerifyOtpRequest("used@gmail.com", "123456"))
        );

        PasswordReset expired = PasswordReset.builder()
                .id(5L)
                .otpHash("hash")
                .expiresAt(LocalDateTime.now().minusSeconds(1))
                .attemptCount(0)
                .build();
        when(passwordResetRepository.findByEmailForUpdate("exp@gmail.com")).thenReturn(Optional.of(expired));
        assertThrows(
                InvalidOtpException.class,
                () -> service.verifyPasswordResetOtp(new VerifyOtpRequest("exp@gmail.com", "123456"))
        );

        PasswordReset locked = PasswordReset.builder()
                .id(6L)
                .otpHash("hash")
                .expiresAt(LocalDateTime.now().plusMinutes(4))
                .attemptCount(5)
                .build();
        when(passwordResetRepository.findByEmailForUpdate("max@gmail.com")).thenReturn(Optional.of(locked));
        assertThrows(
                InvalidOtpException.class,
                () -> service.verifyPasswordResetOtp(new VerifyOtpRequest("max@gmail.com", "123456"))
        );
    }

    @Test
    @DisplayName("Should reject wrong/expired resetToken and same password, and bump tokenVersion on success")
    void testResetPasswordValidationAndSuccess() {
        User user = buildUser(1L, "user@gmail.com", "KomorebiUser", "OldPass1", Role.USER, true, 2);
        String validToken = "valid-opaque-reset-token";
        PasswordReset reset = PasswordReset.builder()
                .id(7L)
                .userId(1L)
                .email("user@gmail.com")
                .resetTokenHash(sha256(validToken))
                .resetTokenExpiresAt(LocalDateTime.now().plusMinutes(8))
                .expiresAt(LocalDateTime.now().plusMinutes(2))
                .lastSentAt(LocalDateTime.now())
                .build();

        when(passwordResetRepository.findByEmailForUpdate("user@gmail.com")).thenReturn(Optional.of(reset));
        when(userRepository.findByEmailIgnoreCase("user@gmail.com")).thenReturn(Optional.of(user));
        when(userRepository.save(any(User.class))).thenAnswer(inv -> inv.getArgument(0));

        assertThrows(
                InvalidOtpException.class,
                () -> service.resetPassword(new ResetPasswordRequest("user@gmail.com", "wrong-token", "NewPass1"))
        );

        assertThrows(
                BadRequestException.class,
                () -> service.resetPassword(new ResetPasswordRequest("user@gmail.com", validToken, "OldPass1"))
        );

        String oldHash = user.getPasswordHash();
        service.resetPassword(new ResetPasswordRequest("user@gmail.com", validToken, "NewPass1"));

        assertNotEquals(oldHash, user.getPasswordHash());
        assertTrue(passwordEncoder.matches("NewPass1", user.getPasswordHash()));
        assertEquals(3, user.getTokenVersion());
        verify(passwordResetRepository).delete(reset);
        verify(rateLimitService).reset("login_fail", "user@gmail.com");
        verify(rateLimitService).reset("login_fail", "komorebiuser");

        reset.setResetTokenExpiresAt(LocalDateTime.now().minusSeconds(1));
        assertThrows(
                InvalidOtpException.class,
                () -> service.resetPassword(new ResetPasswordRequest("user@gmail.com", validToken, "AnotherPass2"))
        );
    }

    private User buildUser(
            Long id,
            String email,
            String username,
            String rawPassword,
            Role role,
            boolean active,
            int tokenVersion
    ) {
        return User.builder()
                .id(id)
                .email(email)
                .username(username)
                .displayName("Test User")
                .passwordHash(passwordEncoder.encode(rawPassword))
                .role(role)
                .active(active)
                .tokenVersion(tokenVersion)
                .build();
    }

    private String sha256(String value) throws RuntimeException {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            return HexFormat.of().formatHex(digest.digest(value.getBytes(StandardCharsets.UTF_8)));
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
    }
}

