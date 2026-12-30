package com.jpdictionary.auth.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.Date;
import java.util.Optional;
import java.util.UUID;

@Service
public class JwtService {

    private static final String BEARER_PREFIX = "Bearer ";
    private static final String TOKEN_VERSION_CLAIM = "tv";
    private static final int MIN_SECRET_BYTES = 32;

    private final JwtProperties jwtProperties;
    private final SecretKey signingKey;

    public JwtService(JwtProperties jwtProperties) {
        this.jwtProperties = jwtProperties;
        this.signingKey = buildSigningKey(jwtProperties);
    }

    public String generateAccessToken(UserPrincipal principal) {
        Instant now = Instant.now();
        Instant expiresAt = now.plusMillis(jwtProperties.getExpirationMs());
        return Jwts.builder()
                .id(UUID.randomUUID().toString())
                .subject(principal.getUsername())
                .claim("uid", principal.getId())
                .claim("email", principal.getEmail())
                .claim("role", principal.getRole().name())
                .claim(TOKEN_VERSION_CLAIM, principal.getTokenVersion())
                .issuedAt(Date.from(now))
                .expiration(Date.from(expiresAt))
                .signWith(signingKey)
                .compact();
    }

    public String extractUsername(String token) {
        return parseClaims(token).getSubject();
    }

    public String extractRole(String token) {
        return parseClaims(token).get("role", String.class);
    }

    public int extractTokenVersion(String token) {
        Integer version = parseClaims(token).get(TOKEN_VERSION_CLAIM, Integer.class);
        return version != null ? version : 0;
    }

    public Instant extractExpiration(String token) {
        return parseClaims(token).getExpiration().toInstant();
    }

    public boolean isTokenValid(String token, UserDetails userDetails) {
        String username = extractUsername(token);
        boolean matchesUser = username != null && username.equalsIgnoreCase(userDetails.getUsername());
        if (!matchesUser || isTokenExpired(token)) {
            return false;
        }
        if (userDetails instanceof UserPrincipal principal) {
            return extractTokenVersion(token) == principal.getTokenVersion();
        }
        return true;
    }

    public Optional<String> extractBearerToken(String authorizationHeader) {
        if (authorizationHeader == null || !authorizationHeader.startsWith(BEARER_PREFIX)) {
            return Optional.empty();
        }
        String token = authorizationHeader.substring(BEARER_PREFIX.length()).trim();
        return token.isEmpty() ? Optional.empty() : Optional.of(token);
    }

    private boolean isTokenExpired(String token) {
        return extractExpiration(token).isBefore(Instant.now());
    }

    private Claims parseClaims(String token) {
        return Jwts.parser()
                .verifyWith(signingKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }

    private SecretKey buildSigningKey(JwtProperties properties) {
        String rawSecret = properties != null ? properties.getSecret() : null;
        if (rawSecret == null || rawSecret.trim().isEmpty()) {
            throw new IllegalStateException(
                    "JWT secret is missing. Configure JWT_SECRET (app.jwt.secret) with at least 32 bytes.");
        }
        byte[] keyBytes = rawSecret.trim().getBytes(StandardCharsets.UTF_8);
        if (keyBytes.length < MIN_SECRET_BYTES) {
            throw new IllegalStateException(
                    "JWT secret is too weak (" + keyBytes.length + " bytes). "
                            + "Configure JWT_SECRET with at least " + MIN_SECRET_BYTES + " bytes.");
        }
        return Keys.hmacShaKeyFor(keyBytes);
    }
}

