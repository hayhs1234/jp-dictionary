package com.jpdictionary.config;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

@Component
@ConfigurationProperties(prefix = "app.rate-limit")
@Getter
@Setter
public class RateLimitProperties {

    private boolean enabled = true;
    private String store = "redis";
    private boolean trustForwardedHeaders = false;
    private List<String> trustedProxies = new ArrayList<>(ClientIpResolver.DEFAULT_TRUSTED_PROXIES);
    private String keyPrefix = "rate_limit:";
    private long memoryMaxEntries = 50_000L;

    private Policy loginIp = new Policy(10, 60L);
    private Policy loginAccountFail = new Policy(5, 300L);
    private Policy registerIp = new Policy(5, 300L);
    private Policy verifyOtpIp = new Policy(10, 300L);
    private Policy forgotPasswordIp = new Policy(5, 300L);
    private Policy resetPasswordIp = new Policy(10, 300L);
    private Policy translate = new Policy(15, 60L);
    private Policy shadowingImport = new Policy(5, 60L);
    private Policy shadowingTranslate = new Policy(10, 60L);
    private Policy kanjiDetail = new Policy(30, 60L);
    private Policy kanjiExternal = new Policy(20, 60L);
    private Policy jlptQuiz = new Policy(30, 60L);
    private Policy jlptQuizSubmit = new Policy(20, 60L);
    private Policy feedbackSubmit = new Policy(5, 900L);

    @Getter
    @Setter
    @NoArgsConstructor
    @AllArgsConstructor
    public static class Policy {

        private int limit = 60;
        private long windowSeconds = 60L;
    }
}
