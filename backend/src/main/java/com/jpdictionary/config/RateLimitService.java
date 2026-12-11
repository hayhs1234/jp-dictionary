package com.jpdictionary.config;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.script.DefaultRedisScript;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.TimeUnit;

@Service
public class RateLimitService {

    private static final String STORE_REDIS = "redis";
    private static final String STORE_MEMORY = "memory";
    private static final String DEFAULT_KEY_PREFIX = "rate_limit:";
    private static final long DEFAULT_MEMORY_MAX_ENTRIES = 50_000L;

    @SuppressWarnings("rawtypes")
    private static final DefaultRedisScript<List> FIXED_WINDOW_SCRIPT = createFixedWindowScript();

    private final RateLimitProperties properties;
    private final boolean useRedis;
    private final StringRedisTemplate redisTemplate;
    private final String keyPrefix;
    private final Cache<String, WindowCounter> memoryCache;

    @Autowired
    public RateLimitService(
            RateLimitProperties properties,
            ObjectProvider<StringRedisTemplate> redisTemplateProvider
    ) {
        this(properties, redisTemplateProvider != null ? redisTemplateProvider.getIfAvailable() : null);
    }

    RateLimitService(RateLimitProperties properties, StringRedisTemplate redisTemplate) {
        this.properties = properties != null ? properties : new RateLimitProperties();
        String store = normalizeStore(this.properties.getStore());
        if (STORE_REDIS.equals(store) && redisTemplate == null) {
            throw new IllegalStateException("Redis rate limit store requires a StringRedisTemplate bean.");
        }
        this.useRedis = STORE_REDIS.equals(store);
        this.redisTemplate = redisTemplate;
        this.keyPrefix = resolveKeyPrefix(this.properties.getKeyPrefix());
        long maxEntries = this.properties.getMemoryMaxEntries() > 0L
                ? this.properties.getMemoryMaxEntries()
                : DEFAULT_MEMORY_MAX_ENTRIES;
        this.memoryCache = this.useRedis
                ? null
                : Caffeine.newBuilder()
                        .maximumSize(maxEntries)
                        .expireAfterAccess(Duration.ofHours(1))
                        .build();
    }

    public RateLimitDecision check(String bucket, String key, RateLimitProperties.Policy policy) {
        if (!isPolicyActive(policy)) {
            return RateLimitDecision.allowUnlimited();
        }
        String compositeKey = buildCompositeKey(bucket, key);
        if (useRedis) {
            return checkRedis(compositeKey, policy);
        }
        WindowCounter counter = memoryCache.getIfPresent(compositeKey);
        if (counter == null) {
            return new RateLimitDecision(true, policy.getLimit(), policy.getLimit(), 0L);
        }
        return counter.check(policy.getLimit(), System.currentTimeMillis());
    }

    public RateLimitDecision consume(String bucket, String key, RateLimitProperties.Policy policy) {
        if (!isPolicyActive(policy)) {
            return RateLimitDecision.allowUnlimited();
        }
        String compositeKey = buildCompositeKey(bucket, key);
        long windowMillis = policy.getWindowSeconds() * 1000L;
        if (useRedis) {
            return consumeRedis(compositeKey, policy.getLimit(), windowMillis);
        }
        long nowMillis = System.currentTimeMillis();
        WindowCounter counter = memoryCache.get(compositeKey, k -> new WindowCounter(nowMillis + windowMillis));
        return counter.consume(policy.getLimit(), windowMillis, nowMillis);
    }

    public void reset(String bucket, String key) {
        if (bucket == null || key == null) {
            return;
        }
        String compositeKey = buildCompositeKey(bucket, key);
        if (useRedis) {
            redisTemplate.delete(compositeKey);
            return;
        }
        memoryCache.invalidate(compositeKey);
    }

    private boolean isPolicyActive(RateLimitProperties.Policy policy) {
        return properties.isEnabled()
                && policy != null
                && policy.getLimit() > 0
                && policy.getWindowSeconds() > 0L;
    }

    private RateLimitDecision checkRedis(String compositeKey, RateLimitProperties.Policy policy) {
        String rawCount = redisTemplate.opsForValue().get(compositeKey);
        if (rawCount == null) {
            return new RateLimitDecision(true, policy.getLimit(), policy.getLimit(), 0L);
        }
        long count = parseLongOrZero(rawCount);
        if (count < policy.getLimit()) {
            return new RateLimitDecision(true, policy.getLimit(), policy.getLimit() - count, 0L);
        }
        Long ttlMillis = redisTemplate.getExpire(compositeKey, TimeUnit.MILLISECONDS);
        long retrySec = ttlMillis != null && ttlMillis > 0L
                ? toRetrySeconds(ttlMillis)
                : policy.getWindowSeconds();
        return new RateLimitDecision(false, policy.getLimit(), 0L, retrySec);
    }

    @SuppressWarnings("unchecked")
    private RateLimitDecision consumeRedis(String compositeKey, int limit, long windowMillis) {
        List<Object> result = redisTemplate.execute(
                FIXED_WINDOW_SCRIPT,
                List.of(compositeKey),
                String.valueOf(windowMillis)
        );
        if (result == null || result.size() < 2) {
            return new RateLimitDecision(true, limit, Math.max(0, limit - 1), 0L);
        }
        long current = toLong(result.get(0), 1L);
        long ttlMillis = toLong(result.get(1), windowMillis);
        if (current > limit) {
            return new RateLimitDecision(false, limit, 0L, toRetrySeconds(ttlMillis));
        }
        return new RateLimitDecision(true, limit, limit - current, 0L);
    }

    private String buildCompositeKey(String bucket, String key) {
        return keyPrefix + bucket + ":" + key;
    }

    private String normalizeStore(String rawStore) {
        String normalized = rawStore == null ? "" : rawStore.trim().toLowerCase(Locale.ROOT);
        if (STORE_REDIS.equals(normalized) || STORE_MEMORY.equals(normalized)) {
            return normalized;
        }
        throw new IllegalStateException(
                "Unsupported app.rate-limit.store '" + rawStore + "'. Expected 'redis' or 'memory'.");
    }

    private String resolveKeyPrefix(String rawPrefix) {
        if (rawPrefix == null || rawPrefix.isBlank()) {
            return DEFAULT_KEY_PREFIX;
        }
        return rawPrefix.trim();
    }

    private static long parseLongOrZero(String raw) {
        try {
            return Long.parseLong(raw.trim());
        } catch (NumberFormatException ex) {
            return 0L;
        }
    }

    private static long toLong(Object val, long fallback) {
        if (val instanceof Number num) {
            return num.longValue();
        }
        return val != null ? parseLongOrZero(val.toString()) : fallback;
    }

    private static long toRetrySeconds(long millis) {
        return Math.max(1L, (millis + 999L) / 1000L);
    }

    @SuppressWarnings("rawtypes")
    private static DefaultRedisScript<List> createFixedWindowScript() {
        DefaultRedisScript<List> script = new DefaultRedisScript<>();
        script.setResultType(List.class);
        script.setScriptText(
                "local current = redis.call('INCR', KEYS[1]) "
                        + "if current == 1 then redis.call('PEXPIRE', KEYS[1], tonumber(ARGV[1])) end "
                        + "local ttl = redis.call('PTTL', KEYS[1]) "
                        + "if ttl < 0 then redis.call('PEXPIRE', KEYS[1], tonumber(ARGV[1])) "
                        + "ttl = tonumber(ARGV[1]) end "
                        + "return {current, ttl}"
        );
        return script;
    }

    public record RateLimitDecision(boolean allowed, long limit, long remaining, long retryAfterSeconds) {
        static RateLimitDecision allowUnlimited() {
            return new RateLimitDecision(true, 0L, 0L, 0L);
        }
    }

    private static final class WindowCounter {

        private long expiresAtMillis;
        private int count;

        private WindowCounter(long expiresAtMillis) {
            this.expiresAtMillis = expiresAtMillis;
        }

        private synchronized RateLimitDecision check(int limit, long nowMillis) {
            if (nowMillis >= expiresAtMillis) {
                return new RateLimitDecision(true, limit, limit, 0L);
            }
            if (count >= limit) {
                return new RateLimitDecision(false, limit, 0L, toRetrySeconds(expiresAtMillis - nowMillis));
            }
            return new RateLimitDecision(true, limit, limit - count, 0L);
        }

        private synchronized RateLimitDecision consume(int limit, long windowMillis, long nowMillis) {
            if (nowMillis >= expiresAtMillis) {
                expiresAtMillis = nowMillis + windowMillis;
                count = 0;
            }
            count++;
            if (count > limit) {
                return new RateLimitDecision(false, limit, 0L, toRetrySeconds(expiresAtMillis - nowMillis));
            }
            return new RateLimitDecision(true, limit, limit - count, 0L);
        }
    }
}

