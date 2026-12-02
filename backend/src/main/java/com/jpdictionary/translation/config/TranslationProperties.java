package com.jpdictionary.translation.config;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Data
@Component
@ConfigurationProperties(prefix = "app.translation")
public class TranslationProperties {

    private String provider = "google";
    private int maxTextLength = 5000;
    private int connectTimeoutMs = 5000;
    private int readTimeoutMs = 10000;
    private Google google = new Google();

    @Data
    public static class Google {
        private String freeBaseUrl = "https://translate.googleapis.com";
        private String cloudBaseUrl = "https://translation.googleapis.com";
        private String apiKey = "";
    }
}

