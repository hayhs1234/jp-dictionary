package com.jpdictionary.auth.security;

import com.jpdictionary.auth.enums.Role;
import io.jsonwebtoken.JwtException;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.test.context.runner.ApplicationContextRunner;
import org.springframework.context.annotation.Configuration;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JwtServiceTest {

    private static final String SECRET = "test-only-jwt-secret-key-minimum-32-bytes-0123456789";

    private JwtService jwtService;
    private UserPrincipal principal;

    @BeforeEach
    void setUp() {
        JwtProperties properties = new JwtProperties();
        properties.setSecret(SECRET);
        properties.setExpirationMs(3600000L);
        jwtService = new JwtService(properties);
        principal = new UserPrincipal(
                1L,
                "komorebi_user",
                "user@komorebi.jp",
                "encoded",
                Role.USER,
                true
        );
    }

    @Test
    @DisplayName("Should generate and validate JWT token for matching user")
    void testGenerateAndValidateToken() {
        String token = jwtService.generateAccessToken(principal);

        assertEquals("komorebi_user", jwtService.extractUsername(token));
        assertEquals("USER", jwtService.extractRole(token));
        assertEquals(0, jwtService.extractTokenVersion(token));
        assertTrue(jwtService.isTokenValid(token, principal));
    }

    @Test
    @DisplayName("Should invalidate tokens whose token_version differs from principal")
    void testTokenVersionRevocation() {
        String tokenV0 = jwtService.generateAccessToken(principal);

        UserPrincipal bumpedPrincipal = new UserPrincipal(
                1L,
                "komorebi_user",
                "user@komorebi.jp",
                "encoded",
                Role.USER,
                true,
                1
        );
        assertFalse(jwtService.isTokenValid(tokenV0, bumpedPrincipal));

        String tokenV1 = jwtService.generateAccessToken(bumpedPrincipal);
        assertEquals(1, jwtService.extractTokenVersion(tokenV1));
        assertTrue(jwtService.isTokenValid(tokenV1, bumpedPrincipal));
        assertFalse(jwtService.isTokenValid(tokenV1, principal));
    }

    @Test
    @DisplayName("Should treat legacy tokens without tv claim as version 0")
    void testLegacyTokenWithoutVersionClaim() {
        var key = io.jsonwebtoken.security.Keys.hmacShaKeyFor(
                SECRET.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        String legacyToken = io.jsonwebtoken.Jwts.builder()
                .subject("komorebi_user")
                .issuedAt(new java.util.Date())
                .expiration(new java.util.Date(System.currentTimeMillis() + 3600000L))
                .signWith(key)
                .compact();

        assertEquals(0, jwtService.extractTokenVersion(legacyToken));
        assertTrue(jwtService.isTokenValid(legacyToken, principal));

        UserPrincipal bumpedPrincipal = new UserPrincipal(
                1L,
                "komorebi_user",
                "user@komorebi.jp",
                "encoded",
                Role.USER,
                true,
                1
        );
        assertFalse(jwtService.isTokenValid(legacyToken, bumpedPrincipal));
    }

    @Test
    @DisplayName("Should reject token when username does not match or token is expired")
    void testInvalidAndExpiredToken() {
        String token = jwtService.generateAccessToken(principal);
        UserPrincipal otherUser = new UserPrincipal(
                2L,
                "other_user",
                "other@komorebi.jp",
                "encoded",
                Role.ADMIN,
                true
        );
        assertFalse(jwtService.isTokenValid(token, otherUser));

        JwtProperties expiredProperties = new JwtProperties();
        expiredProperties.setSecret(SECRET);
        expiredProperties.setExpirationMs(-1000L);
        JwtService expiredJwtService = new JwtService(expiredProperties);
        String expiredToken = expiredJwtService.generateAccessToken(principal);

        assertThrows(JwtException.class, () -> jwtService.isTokenValid(expiredToken, principal));
    }

    @Test
    @DisplayName("Should extract bearer token cleanly from Authorization header")
    void testExtractBearerToken() {
        assertEquals(Optional.of("abc.def.ghi"), jwtService.extractBearerToken("Bearer abc.def.ghi"));
        assertEquals(Optional.empty(), jwtService.extractBearerToken("Basic abc"));
        assertEquals(Optional.empty(), jwtService.extractBearerToken(null));
    }

    @Test
    @DisplayName("Should reject missing, blank, or weak (< 32 bytes) JWT secrets at initialization")
    void testRejectMissingOrWeakSecrets() {
        JwtProperties nullSecretProps = new JwtProperties();
        assertThrows(IllegalStateException.class, () -> new JwtService(nullSecretProps));

        JwtProperties blankSecretProps = new JwtProperties();
        blankSecretProps.setSecret("   ");
        assertThrows(IllegalStateException.class, () -> new JwtService(blankSecretProps));

        JwtProperties shortSecretProps = new JwtProperties();
        shortSecretProps.setSecret("too-short-secret-key-31-bytes!!");
        assertThrows(IllegalStateException.class, () -> new JwtService(shortSecretProps));
    }

    @Test
    @DisplayName("Should trim surrounding whitespace and accept valid >= 32-byte JWT secret")
    void testTrimAndAcceptValidSecret() {
        JwtProperties props = new JwtProperties();
        props.setSecret("  " + SECRET + "  ");
        props.setExpirationMs(3600000L);

        JwtService service = new JwtService(props);
        String token = service.generateAccessToken(principal);

        assertTrue(service.isTokenValid(token, principal));
        assertTrue(jwtService.isTokenValid(token, principal));
    }

    @Test
    @DisplayName("Should fail Spring context startup when app.jwt.secret is missing or blank")
    void testSpringContextFailsFastWithoutSecret() {
        ApplicationContextRunner contextRunner = new ApplicationContextRunner()
                .withUserConfiguration(JwtTestConfig.class, JwtService.class);

        contextRunner.run(context -> assertNotNull(context.getStartupFailure()));

        contextRunner.withPropertyValues("app.jwt.secret=   ")
                .run(context -> assertNotNull(context.getStartupFailure()));

        contextRunner.withPropertyValues("app.jwt.secret=" + SECRET)
                .run(context -> {
                    assertEquals(null, context.getStartupFailure());
                    assertNotNull(context.getBean(JwtService.class));
                });
    }

    @Configuration
    @EnableConfigurationProperties(JwtProperties.class)
    static class JwtTestConfig {
    }
}

