package com.jpdictionary.auth.service.impl;

import com.jpdictionary.auth.dto.AdminUserPageDto;
import com.jpdictionary.auth.dto.AuthResponse;
import com.jpdictionary.auth.dto.LoginRequest;
import com.jpdictionary.auth.dto.UpdateProfileRequest;
import com.jpdictionary.auth.dto.UserProfileDto;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.security.JwtProperties;
import com.jpdictionary.auth.security.JwtService;
import com.jpdictionary.auth.security.TokenRevocationService;
import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.auth.service.AuthService;
import com.jpdictionary.common.exception.RateLimitExceededException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.config.RateLimitProperties;
import com.jpdictionary.config.RateLimitService;
import io.jsonwebtoken.JwtException;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.AuthenticationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.Locale;

@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private static final int MAX_PAGE_SIZE = 50;

    private final AuthenticationManager authenticationManager;
    private final UserRepository userRepository;
    private final JwtService jwtService;
    private final JwtProperties jwtProperties;
    private final TokenRevocationService tokenRevocationService;
    private final RateLimitService rateLimitService;
    private final RateLimitProperties rateLimitProperties;

    @Override
    @Transactional(readOnly = true)
    public AuthResponse login(LoginRequest request) {
        String cleanIdentifier = request.getIdentifier().trim();
        String accountKey = cleanIdentifier.toLowerCase(Locale.ROOT);
        RateLimitService.RateLimitDecision decision = rateLimitService.check(
                "login_fail", accountKey, rateLimitProperties.getLoginAccountFail());
        if (!decision.allowed()) {
            throw new RateLimitExceededException(
                    "Đăng nhập sai quá nhiều lần. Vui lòng thử lại sau "
                            + decision.retryAfterSeconds() + " giây.");
        }

        try {
            authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(cleanIdentifier, request.getPassword())
            );
        } catch (AuthenticationException ex) {
            rateLimitService.consume("login_fail", accountKey, rateLimitProperties.getLoginAccountFail());
            throw ex;
        }
        rateLimitService.reset("login_fail", accountKey);

        User user = findUserByIdentifier(cleanIdentifier);
        String accessToken = jwtService.generateAccessToken(UserPrincipal.from(user));

        return AuthResponse.builder()
                .accessToken(accessToken)
                .tokenType("Bearer")
                .expiresIn(jwtProperties.getExpirationMs())
                .user(UserProfileDto.from(user))
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public UserProfileDto getCurrentUser(String identifier) {
        return UserProfileDto.from(findUserByIdentifier(identifier));
    }

    @Override
    @Transactional
    public UserProfileDto updateProfile(String identifier, UpdateProfileRequest request) {
        User user = findUserByIdentifier(identifier);
        user.setDisplayName(request.getDisplayName().trim());
        if (request.getJlptTarget() != null && !request.getJlptTarget().isBlank()) {
            user.setJlptTarget(request.getJlptTarget().trim().toUpperCase());
        }
        if (request.getBio() != null) {
            String trimmedBio = request.getBio().trim();
            user.setBio(trimmedBio.isEmpty() ? null : trimmedBio);
        }
        return UserProfileDto.from(userRepository.save(user));
    }

    @Override
    public void logout(String authorizationHeader) {
        jwtService.extractBearerToken(authorizationHeader).ifPresent(this::revokeTokenSafely);
    }

    @Override
    @Transactional(readOnly = true)
    public AdminUserPageDto listUsers(int page, int size) {
        int safePage = Math.max(0, page);
        int safeSize = Math.min(Math.max(1, size), MAX_PAGE_SIZE);
        Page<User> userPage = userRepository.findAll(
                PageRequest.of(safePage, safeSize, Sort.by(Sort.Direction.ASC, "id"))
        );
        List<UserProfileDto> items = userPage.getContent().stream()
                .map(UserProfileDto::from)
                .toList();
        return AdminUserPageDto.builder()
                .items(items)
                .page(userPage.getNumber())
                .size(userPage.getSize())
                .totalItems(userPage.getTotalElements())
                .totalPages(userPage.getTotalPages())
                .build();
    }

    private User findUserByIdentifier(String identifier) {
        String clean = identifier == null ? "" : identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(clean, clean)
                .orElseThrow(() -> new ResourceNotFoundException("User", "identifier", clean));
    }

    private void revokeTokenSafely(String token) {
        try {
            Instant expiresAt = jwtService.extractExpiration(token);
            tokenRevocationService.revoke(token, expiresAt);
        } catch (JwtException | IllegalArgumentException ignored) {
            // Ignore malformed/already expired tokens on logout
        }
    }
}

