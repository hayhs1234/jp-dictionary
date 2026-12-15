package com.jpdictionary.config;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class CorsConfigTest {

    @Test
    @DisplayName("Empty allowedOriginPatterns denies all cross-origin requests by default")
    void testEmptyAllowedOriginPatternsDeniesCrossOrigin() {
        CorsProperties properties = new CorsProperties();
        CorsConfig corsConfig = new CorsConfig(properties);

        CorsConfigurationSource source = corsConfig.corsConfigurationSource();
        CorsConfiguration configuration = source.getCorsConfiguration(new MockHttpServletRequest());

        assertNotNull(configuration);
        assertNull(configuration.checkOrigin("http://localhost:5173"));
        assertNull(configuration.checkOrigin("https://evil.example.com"));
        assertEquals(
                List.of("Authorization", "Content-Type", "Accept", "Origin", "X-Requested-With"),
                configuration.getAllowedHeaders());
    }

    @Test
    @DisplayName("Trims blanks and enforces configured origins and explicit headers")
    void testSanitizesConfiguredOriginsAndRestrictsHeaders() {
        CorsProperties properties = new CorsProperties();
        properties.setAllowedOriginPatterns(List.of("  https://app.komorebi.jp ", " ", ""));

        CorsConfig corsConfig = new CorsConfig(properties);
        CorsConfiguration configuration = corsConfig.corsConfigurationSource()
                .getCorsConfiguration(new MockHttpServletRequest());

        assertNotNull(configuration);
        assertEquals("https://app.komorebi.jp", configuration.checkOrigin("https://app.komorebi.jp"));
        assertNull(configuration.checkOrigin("http://localhost:5173"));
        assertEquals(List.of("Authorization"), configuration.checkHeaders(List.of("Authorization")));
        List<String> unsafeHeaders = configuration.checkHeaders(List.of("X-Unsafe-Header"));
        assertTrue(unsafeHeaders == null || unsafeHeaders.isEmpty());
    }

    @Test
    @DisplayName("Rejects bare wildcard '*' origin when allowCredentials is true")
    void testRejectsWildcardOriginWithCredentials() {
        CorsProperties properties = new CorsProperties();
        properties.setAllowedOriginPatterns(List.of("*"));
        properties.setAllowCredentials(true);

        CorsConfig corsConfig = new CorsConfig(properties);
        assertThrows(IllegalStateException.class, corsConfig::corsConfigurationSource);
    }
}

