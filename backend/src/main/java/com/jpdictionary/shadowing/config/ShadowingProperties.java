package com.jpdictionary.shadowing.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Component
@ConfigurationProperties(prefix = "app.shadowing")
@Getter
@Setter
public class ShadowingProperties {

    private int maxDurationSeconds = 1800;
    private int maxSegments = 1200;
    private long maxUploadBytes = 2_097_152L;
    private int connectTimeoutMs = 5000;
    private int readTimeoutMs = 10000;
    private int translationBatchSize = 20;
    private int maxTranslationBatchChars = 1500;
    private int autoMergeGapMs = 1200;
    private int autoMergeMaxChars = 70;
    private int autoMergeMaxDurationMs = 9000;
}

