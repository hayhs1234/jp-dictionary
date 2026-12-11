package com.jpdictionary.config;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.script.RedisScript;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class RateLimitServiceTest {

    @Test
    @DisplayName("Memory store enforces fixed window limit, read-only check, and reset")
    void testMemoryRateLimitLifecycle() {
        RateLimitProperties props = new RateLimitProperties();
        props.setStore("memory");
        RateLimitService service = new RateLimitService(props, (StringRedisTemplate) null);
        RateLimitProperties.Policy policy = new RateLimitProperties.Policy(2, 60);

        RateLimitService.RateLimitDecision check0 = service.check("login_fail", "user1", policy);
        assertTrue(check0.allowed());
        assertEquals(2L, check0.remaining());

        RateLimitService.RateLimitDecision d1 = service.consume("login_fail", "user1", policy);
        assertTrue(d1.allowed());
        assertEquals(1L, d1.remaining());

        RateLimitService.RateLimitDecision d2 = service.consume("login_fail", "user1", policy);
        assertTrue(d2.allowed());
        assertEquals(0L, d2.remaining());

        RateLimitService.RateLimitDecision checkLocked = service.check("login_fail", "user1", policy);
        assertFalse(checkLocked.allowed());
        assertTrue(checkLocked.retryAfterSeconds() >= 1L);

        RateLimitService.RateLimitDecision d3 = service.consume("login_fail", "user1", policy);
        assertFalse(d3.allowed());
        assertEquals(0L, d3.remaining());

        service.reset("login_fail", "user1");
        RateLimitService.RateLimitDecision afterReset = service.consume("login_fail", "user1", policy);
        assertTrue(afterReset.allowed());
        assertEquals(1L, afterReset.remaining());
    }

    @Test
    @DisplayName("Disabled rate limit always allows requests without blocking")
    void testDisabledRateLimitAllowsAll() {
        RateLimitProperties props = new RateLimitProperties();
        props.setEnabled(false);
        props.setStore("memory");
        RateLimitService service = new RateLimitService(props, (StringRedisTemplate) null);
        RateLimitProperties.Policy policy = new RateLimitProperties.Policy(1, 60);

        assertTrue(service.consume("translate", "ip:1.1.1.1", policy).allowed());
        assertTrue(service.consume("translate", "ip:1.1.1.1", policy).allowed());
    }

    @Test
    @DisplayName("Redis store executes atomic script and translates count/TTL into RateLimitDecision")
    @SuppressWarnings("unchecked")
    void testRedisStoreConsumeAndReset() {
        StringRedisTemplate redisTemplate = mock(StringRedisTemplate.class);
        RateLimitProperties props = new RateLimitProperties();
        props.setStore("redis");
        props.setKeyPrefix("rl:");

        RateLimitService service = new RateLimitService(props, redisTemplate);
        RateLimitProperties.Policy policy = new RateLimitProperties.Policy(3, 60);

        when(redisTemplate.execute(any(RedisScript.class), anyList(), anyString()))
                .thenReturn(List.of(2L, 45_000L))
                .thenReturn(List.of(4L, 44_200L));

        RateLimitService.RateLimitDecision allowed = service.consume("translate", "ip:10.0.0.1", policy);
        assertTrue(allowed.allowed());
        assertEquals(1L, allowed.remaining());

        RateLimitService.RateLimitDecision blocked = service.consume("translate", "ip:10.0.0.1", policy);
        assertFalse(blocked.allowed());
        assertEquals(0L, blocked.remaining());
        assertEquals(45L, blocked.retryAfterSeconds());

        service.reset("translate", "ip:10.0.0.1");
        verify(redisTemplate).delete("rl:translate:ip:10.0.0.1");
    }

    @Test
    @DisplayName("Should fail fast when redis store has no StringRedisTemplate or store is invalid")
    void testFailFastOnMisconfiguredStore() {
        RateLimitProperties missingRedis = new RateLimitProperties();
        missingRedis.setStore("redis");
        assertThrows(IllegalStateException.class,
                () -> new RateLimitService(missingRedis, (StringRedisTemplate) null));

        RateLimitProperties invalidStore = new RateLimitProperties();
        invalidStore.setStore("unknown");
        assertThrows(IllegalStateException.class,
                () -> new RateLimitService(invalidStore, (StringRedisTemplate) null));
    }
}

