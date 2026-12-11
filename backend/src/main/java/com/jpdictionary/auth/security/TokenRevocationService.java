package com.jpdictionary.auth.security;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.github.benmanes.caffeine.cache.Expiry;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Duration;
import java.time.Instant;
import java.util.HexFormat;
import java.util.Locale;

@Service
public class TokenRevocationService {

    private static final String STORE_REDIS = "redis";
    private static final String STORE_MEMORY = "memory";
    private static final String DEFAULT_KEY_PREFIX = "auth:revoked:";
    private static final long DEFAULT_MEMORY_MAX_ENTRIES = 50_000L;

    private final boolean useRedis;
    private final StringRedisTemplate redisTemplate;
    private final String keyPrefix;
    private final Cache<String, Instant> memoryCache;

    @Autowired
    public TokenRevocationService(
            JwtProperties jwtProperties,
            ObjectProvider<StringRedisTemplate> redisTemplateProvider
    ) {
        this(jwtProperties, redisTemplateProvider != null ? redisTemplateProvider.getIfAvailable() : null);
    }

    TokenRevocationService(JwtProperties jwtProperties, StringRedisTemplate redisTemplate) {
        JwtProperties.Revocation revocation = jwtProperties != null && jwtProperties.getRevocation() != null
                ? jwtProperties.getRevocation()
                : new JwtProperties.Revocation();
        String store = normalizeStore(revocation.getStore());
        if (STORE_REDIS.equals(store) && redisTemplate == null) {
            throw new IllegalStateException(
                    "Redis token revocation store requires a StringRedisTemplate bean.");
        }
        this.useRedis = STORE_REDIS.equals(store);
        this.redisTemplate = redisTemplate;
        this.keyPrefix = resolveKeyPrefix(revocation.getKeyPrefix());
        long maxEntries = revocation.getMemoryMaxEntries() > 0L
                ? revocation.getMemoryMaxEntries()
                : DEFAULT_MEMORY_MAX_ENTRIES;
        this.memoryCache = this.useRedis ? null : buildMemoryCache(maxEntries);
    }

    public void revoke(String token, Instant expiresAt) {
        if (token == null || token.isBlank() || expiresAt == null) {
            return;
        }
        Duration ttl = Duration.between(Instant.now(), expiresAt);
        if (ttl.isZero() || ttl.isNegative()) {
            return;
        }
        String tokenHash = hashToken(token);
        if (useRedis) {
            redisTemplate.opsForValue().set(keyPrefix + tokenHash, "1", ttl);
            return;
        }
        memoryCache.put(tokenHash, expiresAt);
    }

    public boolean isRevoked(String token) {
        if (token == null || token.isBlank()) {
            return false;
        }
        String tokenHash = hashToken(token);
        if (useRedis) {
            return Boolean.TRUE.equals(redisTemplate.hasKey(keyPrefix + tokenHash));
        }
        Instant expiresAt = memoryCache.getIfPresent(tokenHash);
        if (expiresAt == null) {
            return false;
        }
        if (!expiresAt.isAfter(Instant.now())) {
            memoryCache.invalidate(tokenHash);
            return false;
        }
        return true;
    }

    void cleanupMemoryCache() {
        if (memoryCache != null) {
            memoryCache.cleanUp();
        }
    }

    long estimatedMemorySize() {
        return memoryCache != null ? memoryCache.estimatedSize() : 0L;
    }

    private String normalizeStore(String rawStore) {
        String normalized = rawStore == null ? "" : rawStore.trim().toLowerCase(Locale.ROOT);
        if (STORE_REDIS.equals(normalized) || STORE_MEMORY.equals(normalized)) {
            return normalized;
        }
        throw new IllegalStateException(
                "Unsupported app.jwt.revocation.store '" + rawStore + "'. Expected 'redis' or 'memory'.");
    }

    private String resolveKeyPrefix(String rawPrefix) {
        if (rawPrefix == null || rawPrefix.isBlank()) {
            return DEFAULT_KEY_PREFIX;
        }
        return rawPrefix.trim();
    }

    private Cache<String, Instant> buildMemoryCache(long maxEntries) {
        return Caffeine.newBuilder()
                .maximumSize(maxEntries)
                .expireAfter(new Expiry<String, Instant>() {
                    @Override
                    public long expireAfterCreate(String key, Instant expiresAt, long currentTime) {
                        return Math.max(0L, Duration.between(Instant.now(), expiresAt).toNanos());
                    }

                    @Override
                    public long expireAfterUpdate(
                            String key,
                            Instant expiresAt,
                            long currentTime,
                            long currentDuration
                    ) {
                        return Math.max(0L, Duration.between(Instant.now(), expiresAt).toNanos());
                    }

                    @Override
                    public long expireAfterRead(
                            String key,
                            Instant expiresAt,
                            long currentTime,
                            long currentDuration
                    ) {
                        return currentDuration;
                    }
                })
                .build();
    }

    private String hashToken(String token) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(token.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException("SHA-256 algorithm is unavailable", ex);
        }
    }
}
