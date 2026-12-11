package com.jpdictionary.auth.security;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.ValueOperations;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.Duration;
import java.time.Instant;
import java.util.HexFormat;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class TokenRevocationServiceTest {

    @Test
    @DisplayName("Should store hashed JWT in Redis with remaining TTL and check revocation via hasKey")
    @SuppressWarnings("unchecked")
    void testRedisStoreRevokeAndCheck() throws Exception {
        StringRedisTemplate redisTemplate = mock(StringRedisTemplate.class);
        ValueOperations<String, String> valueOps = mock(ValueOperations.class);
        when(redisTemplate.opsForValue()).thenReturn(valueOps);

        JwtProperties properties = new JwtProperties();
        properties.getRevocation().setStore("redis");
        properties.getRevocation().setKeyPrefix("auth:revoked:");

        TokenRevocationService service = new TokenRevocationService(properties, redisTemplate);
        String token = "header.payload.signature";
        String expectedKey = "auth:revoked:" + sha256(token);
        Instant expiresAt = Instant.now().plusSeconds(120);

        service.revoke(token, expiresAt);

        ArgumentCaptor<Duration> ttlCaptor = ArgumentCaptor.forClass(Duration.class);
        verify(valueOps).set(eq(expectedKey), eq("1"), ttlCaptor.capture());
        assertTrue(ttlCaptor.getValue().toMillis() > 0L);
        assertTrue(ttlCaptor.getValue().toMillis() <= 120_000L);

        when(redisTemplate.hasKey(expectedKey)).thenReturn(Boolean.TRUE);
        assertTrue(service.isRevoked(token));

        when(redisTemplate.hasKey(expectedKey)).thenReturn(null);
        assertFalse(service.isRevoked(token));
    }

    @Test
    @DisplayName("Should skip Redis write for blank token or already-expired timestamp")
    @SuppressWarnings("unchecked")
    void testRedisSkipsInvalidOrExpiredRevocation() {
        StringRedisTemplate redisTemplate = mock(StringRedisTemplate.class);
        ValueOperations<String, String> valueOps = mock(ValueOperations.class);
        when(redisTemplate.opsForValue()).thenReturn(valueOps);

        JwtProperties properties = new JwtProperties();
        properties.getRevocation().setStore("redis");
        TokenRevocationService service = new TokenRevocationService(properties, redisTemplate);

        service.revoke(null, Instant.now().plusSeconds(60));
        service.revoke("   ", Instant.now().plusSeconds(60));
        service.revoke("abc.def.ghi", null);
        service.revoke("abc.def.ghi", Instant.now().minusSeconds(1));

        verify(valueOps, never()).set(anyString(), anyString(), any(Duration.class));
        assertFalse(service.isRevoked(null));
        assertFalse(service.isRevoked(" "));
    }

    @Test
    @DisplayName("Should fail fast when redis store is configured without StringRedisTemplate or unknown mode")
    void testFailFastOnMisconfiguredStore() {
        JwtProperties redisProps = new JwtProperties();
        redisProps.getRevocation().setStore("redis");
        assertThrows(IllegalStateException.class,
                () -> new TokenRevocationService(redisProps, (StringRedisTemplate) null));

        JwtProperties unknownProps = new JwtProperties();
        unknownProps.getRevocation().setStore("invalid-store");
        assertThrows(IllegalStateException.class,
                () -> new TokenRevocationService(unknownProps, (StringRedisTemplate) null));
    }

    @Test
    @DisplayName("Should support bounded memory Caffeine fallback for dev/test without Redis")
    void testMemoryFallbackStoreAndBounds() {
        JwtProperties properties = new JwtProperties();
        properties.getRevocation().setStore("memory");
        properties.getRevocation().setMemoryMaxEntries(2L);

        TokenRevocationService service = new TokenRevocationService(properties, (StringRedisTemplate) null);
        Instant future = Instant.now().plusSeconds(300);

        service.revoke("token-1", future);
        assertTrue(service.isRevoked("token-1"));

        service.revoke("expired-token", Instant.now().minusSeconds(10));
        assertFalse(service.isRevoked("expired-token"));

        service.revoke("token-2", future);
        service.revoke("token-3", future);
        service.cleanupMemoryCache();
        assertEquals(2L, service.estimatedMemorySize());
    }

    private String sha256(String value) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hash = digest.digest(value.getBytes(StandardCharsets.UTF_8));
        return HexFormat.of().formatHex(hash);
    }
}

