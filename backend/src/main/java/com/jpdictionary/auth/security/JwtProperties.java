package com.jpdictionary.auth.security;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

@Component
@ConfigurationProperties(prefix = "app.jwt")
@Getter
@Setter
public class JwtProperties {

    private String secret;
    private long expirationMs = 86400000L;
    private long refreshExpirationMs = 604800000L;
    private Revocation revocation = new Revocation();

    @Getter
    @Setter
    public static class Revocation {

        private String store = "redis";
        private String keyPrefix = "auth:revoked:";
        private long memoryMaxEntries = 50_000L;
    }
}

