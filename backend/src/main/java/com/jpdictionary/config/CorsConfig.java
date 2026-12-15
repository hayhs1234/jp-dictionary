package com.jpdictionary.config;

import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import java.util.List;

@Configuration
@RequiredArgsConstructor
public class CorsConfig {

    private final CorsProperties corsProperties;

    @Bean
    public CorsConfigurationSource corsConfigurationSource() {
        List<String> sanitizedOriginPatterns = sanitizeList(corsProperties.getAllowedOriginPatterns());
        if (corsProperties.isAllowCredentials() && sanitizedOriginPatterns.contains("*")) {
            throw new IllegalStateException(
                    "app.cors.allowed-origin-patterns cannot contain wildcard '*' when allowCredentials is true");
        }

        CorsConfiguration configuration = new CorsConfiguration();
        configuration.setAllowedOriginPatterns(sanitizedOriginPatterns);
        configuration.setAllowedMethods(sanitizeList(corsProperties.getAllowedMethods()));
        configuration.setAllowedHeaders(sanitizeList(corsProperties.getAllowedHeaders()));
        configuration.setAllowCredentials(corsProperties.isAllowCredentials());
        configuration.setMaxAge(corsProperties.getMaxAge());

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", configuration);
        return source;
    }

    private List<String> sanitizeList(List<String> values) {
        if (values == null || values.isEmpty()) {
            return List.of();
        }
        return values.stream()
                .filter(item -> item != null && !item.isBlank())
                .map(String::trim)
                .toList();
    }
}
