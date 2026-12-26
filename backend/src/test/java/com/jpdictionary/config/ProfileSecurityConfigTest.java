package com.jpdictionary.config;

import com.jpdictionary.auth.config.AuthDemoDataInitializer;
import com.jpdictionary.auth.repository.UserRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.boot.autoconfigure.web.servlet.MultipartProperties;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.env.YamlPropertySourceLoader;
import org.springframework.boot.test.context.runner.ApplicationContextRunner;
import org.springframework.core.env.PropertySource;
import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.util.unit.DataSize;
import org.yaml.snakeyaml.Yaml;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.mock;

class ProfileSecurityConfigTest {

    private final YamlPropertySourceLoader yamlLoader = new YamlPropertySourceLoader();

    @Test
    @DisplayName("Base application.yml must not activate dev profile or expose Swagger publicly")
    void testBaseApplicationDoesNotActivateDevProfile() throws IOException {
        List<PropertySource<?>> sources = yamlLoader.load("application", new ClassPathResource("application.yml"));
        Object activeProfile = findProperty(sources, "spring.profiles.active");
        assertNull(activeProfile, "spring.profiles.active should not be hardcoded in application.yml");
        assertEquals("${PUBLIC_SWAGGER:false}", findProperty(sources, "app.security.public-swagger"));
        assertEquals("${SPRINGDOC_API_DOCS_ENABLED:false}", findProperty(sources, "springdoc.api-docs.enabled"));
        assertEquals("${SPRINGDOC_SWAGGER_UI_ENABLED:false}", findProperty(sources, "springdoc.swagger-ui.enabled"));
        assertEquals("${MAIL_HEALTH_ENABLED:false}", findProperty(sources, "management.health.mail.enabled"));
    }

    @Test
    @DisplayName("Production profile must enforce TLS, no SQL logging, and strict Flyway/DB settings")
    void testProdProfileConfigurationIsSecure() throws IOException {
        ClassPathResource prodResource = new ClassPathResource("application-prod.yml");
        assertTrue(prodResource.exists(), "application-prod.yml must exist");

        List<PropertySource<?>> sources = yamlLoader.load("application-prod", prodResource);
        assertEquals(Boolean.FALSE, findProperty(sources, "spring.jpa.show-sql"));
        assertEquals(Boolean.FALSE, findProperty(sources, "spring.flyway.baseline-on-migrate"));
        assertEquals("validate", findProperty(sources, "spring.jpa.hibernate.ddl-auto"));
        assertEquals(Boolean.FALSE, findProperty(sources, "springdoc.api-docs.enabled"));
        assertEquals(Boolean.FALSE, findProperty(sources, "springdoc.swagger-ui.enabled"));
        assertEquals(Boolean.FALSE, findProperty(sources, "app.security.public-swagger"));
        assertEquals("health,info", findProperty(sources, "management.endpoints.web.exposure.include"));

        String rawProd = new String(prodResource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertTrue(rawProd.contains("sslMode=REQUIRED"));
        assertFalse(rawProd.contains("allowPublicKeyRetrieval=true"));
        assertFalse(rawProd.contains("createDatabaseIfNotExist=true"));
        assertTrue(rawProd.contains("${DB_PASSWORD}"));
        assertTrue(rawProd.contains("${TOKEN_REVOCATION_STORE:redis}"));
    }

    @Test
    @DisplayName("CORS origins must be externalized in base/prod and explicit in dev")
    void testCorsConfigurationPerProfile() throws IOException {
        List<PropertySource<?>> baseSources = yamlLoader.load("application", new ClassPathResource("application.yml"));
        assertEquals("${CORS_ALLOWED_ORIGINS:}", findProperty(baseSources, "app.cors.allowed-origin-patterns"));

        List<PropertySource<?>> prodSources = yamlLoader.load(
                "application-prod", new ClassPathResource("application-prod.yml"));
        assertEquals("${CORS_ALLOWED_ORIGINS:}", findProperty(prodSources, "app.cors.allowed-origin-patterns"));

        ClassPathResource devResource = new ClassPathResource("application-dev.yml");
        List<PropertySource<?>> devSources = yamlLoader.load("application-dev", devResource);
        assertEquals(
                "${CORS_ALLOWED_ORIGINS:http://localhost:5173,http://127.0.0.1:5173}",
                findProperty(devSources, "app.cors.allowed-origin-patterns"));
        String rawDev = new String(devResource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertFalse(rawDev.contains("localhost:*"), "application-dev.yml must not use wildcard localhost port");
        assertFalse(rawDev.contains("127.0.0.1:*"), "application-dev.yml must not use wildcard loopback port");
    }

    @Test
    @DisplayName("Dev config and docker-compose must not contain weak hardcoded default secrets")
    void testNoWeakFallbackSecretsInDevOrCompose() throws IOException {
        ClassPathResource devResource = new ClassPathResource("application-dev.yml");
        String devYaml = new String(devResource.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertFalse(devYaml.contains(":123456}"), "application-dev.yml must not fallback DB_PASSWORD to 123456");

        Path composePath = Files.exists(Path.of("../docker-compose.yml"))
                ? Path.of("../docker-compose.yml")
                : Path.of("docker-compose.yml");
        String composeYaml = Files.readString(composePath, StandardCharsets.UTF_8);
        assertFalse(composeYaml.contains(":-123456}"), "docker-compose.yml must not fallback DB_PASSWORD to 123456");
        assertFalse(composeYaml.contains("dev_meili_master_key_change_me"));
        assertTrue(composeYaml.contains("--requirepass"));
    }

    @Test
    @DisplayName("Backend Dockerfile HEALTHCHECK must match servlet context-path /api/actuator/health")
    void testBackendDockerfileHealthcheckUsesContextPath() throws IOException {
        List<PropertySource<?>> sources = yamlLoader.load("application", new ClassPathResource("application.yml"));
        Object rawContextPath = findProperty(sources, "server.servlet.context-path");
        assertEquals("/api", rawContextPath);

        Path dockerfilePath = Files.exists(Path.of("Dockerfile"))
                ? Path.of("Dockerfile")
                : Path.of("backend/Dockerfile");
        String dockerfile = Files.readString(dockerfilePath, StandardCharsets.UTF_8);
        String expectedHealthUrl = "http://127.0.0.1:8080" + rawContextPath + "/actuator/health";

        assertTrue(dockerfile.contains("HEALTHCHECK"), "backend/Dockerfile must define HEALTHCHECK");
        assertTrue(dockerfile.contains("--start-period=45s"),
                "backend/Dockerfile HEALTHCHECK should allow 45s startup period");
        assertTrue(dockerfile.contains(expectedHealthUrl),
                "backend/Dockerfile HEALTHCHECK must target " + expectedHealthUrl);
        assertFalse(dockerfile.contains("8080/actuator/health"),
                "backend/Dockerfile HEALTHCHECK must not omit servlet context-path /api");
    }

    @Test
    @DisplayName("docker-compose.yml wires full-stack services, healthchecks, and prod proxy security")
    void testDockerComposeFullStackServicesAndSecurity() throws IOException {
        Path composePath = Files.exists(Path.of("../docker-compose.yml"))
                ? Path.of("../docker-compose.yml")
                : Path.of("docker-compose.yml");
        String composeYaml = Files.readString(composePath, StandardCharsets.UTF_8);

        Map<String, Object> root = new Yaml().load(composeYaml);
        Map<String, Object> services = asStringMap(root.get("services"));
        assertTrue(services.containsKey("mysql"));
        assertTrue(services.containsKey("redis"));
        assertTrue(services.containsKey("meilisearch"));
        assertTrue(services.containsKey("backend"));
        assertTrue(services.containsKey("frontend"));

        Map<String, Object> meilisearch = asStringMap(services.get("meilisearch"));
        assertNotNull(meilisearch.get("healthcheck"), "meilisearch must define healthcheck");

        Map<String, Object> backend = asStringMap(services.get("backend"));
        assertNull(backend.get("ports"), "backend must not expose port 8080 directly on host");
        Map<String, Object> backendDependsOn = asStringMap(backend.get("depends_on"));
        assertServiceHealthy(backendDependsOn, "mysql");
        assertServiceHealthy(backendDependsOn, "redis");
        assertServiceHealthy(backendDependsOn, "meilisearch");

        Map<String, Object> backendEnv = asStringMap(backend.get("environment"));
        assertEquals("prod", backendEnv.get("SPRING_PROFILES_ACTIVE"));
        assertEquals("${RATE_LIMIT_TRUST_FORWARDED_HEADERS:-true}",
                backendEnv.get("RATE_LIMIT_TRUST_FORWARDED_HEADERS"));
        assertEquals(
                "${RATE_LIMIT_TRUSTED_PROXIES:-127.0.0.1/32,::1/128,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16}",
                backendEnv.get("RATE_LIMIT_TRUSTED_PROXIES"));
        assertTrue(String.valueOf(backendEnv.get("JWT_SECRET")).contains("JWT_SECRET"));
        assertTrue(String.valueOf(backendEnv.get("DB_PASSWORD")).contains("DB_PASSWORD"));
        assertTrue(String.valueOf(backendEnv.get("REDIS_PASSWORD")).contains("REDIS_PASSWORD"));

        Map<String, Object> frontend = asStringMap(services.get("frontend"));
        Map<String, Object> frontendDependsOn = asStringMap(frontend.get("depends_on"));
        assertServiceHealthy(frontendDependsOn, "backend");
    }

    @Test
    @DisplayName("backend/.dockerignore must exclude build artifacts, .env secrets, and .git")
    void testBackendDockerignoreExcludesBuildArtifactsAndSecrets() throws IOException {
        Path dockerignorePath = Files.exists(Path.of(".dockerignore"))
                ? Path.of(".dockerignore")
                : Path.of("backend/.dockerignore");
        assertTrue(Files.exists(dockerignorePath), "backend/.dockerignore must exist");

        List<String> lines = Files.readAllLines(dockerignorePath, StandardCharsets.UTF_8).stream()
                .map(String::trim)
                .toList();
        assertTrue(lines.contains("target/"));
        assertTrue(lines.contains(".env"));
        assertTrue(lines.contains(".env.*"));
        assertTrue(lines.contains(".git/"));
    }

    @Test
    @DisplayName("CI workflow must validate compose config, nginx config, and container health smoke-test")
    void testCiWorkflowValidatesComposeNginxAndContainerHealth() throws IOException {
        Path ciPath = Files.exists(Path.of("../.github/workflows/ci.yml"))
                ? Path.of("../.github/workflows/ci.yml")
                : Path.of(".github/workflows/ci.yml");
        String ciYaml = Files.readString(ciPath, StandardCharsets.UTF_8);

        Map<String, Object> root = new Yaml().load(ciYaml);
        Map<String, Object> jobs = asStringMap(root.get("jobs"));
        Map<String, Object> dockerBuild = asStringMap(jobs.get("docker-build"));
        assertNotNull(dockerBuild.get("steps"), "docker-build job must define steps");

        assertTrue(ciYaml.contains("docker compose config -q"),
                "CI must validate docker-compose.yml with docker compose config -q");
        assertTrue(ciYaml.contains("--entrypoint nginx"),
                "CI must verify frontend Nginx configuration syntax");
        assertTrue(ciYaml.contains(".State.Health.Status"),
                "CI must verify backend container reaches Docker healthy state");
        assertTrue(ciYaml.contains("/api/actuator/health"),
                "CI must smoke-test /api/actuator/health through Nginx reverse proxy");
        assertTrue(ciYaml.contains("X-Forwarded-For: 203.0.113."),
                "CI must smoke-test spoofed X-Forwarded-For protection through Nginx");
    }

    @Test
    @DisplayName("application.yml configures multipart limits matching shadowing max-upload-bytes")
    void testMultipartUploadLimitsMatchShadowingConfig() throws IOException {
        List<PropertySource<?>> sources = yamlLoader.load("application", new ClassPathResource("application.yml"));
        assertEquals("2MB", findProperty(sources, "spring.servlet.multipart.max-file-size"));
        assertEquals("3MB", findProperty(sources, "spring.servlet.multipart.max-request-size"));

        ApplicationContextRunner runner = new ApplicationContextRunner()
                .withUserConfiguration(MultipartPropertiesBindingConfig.class)
                .withInitializer(ctx -> sources.forEach(src -> ctx.getEnvironment().getPropertySources().addLast(src)));

        runner.run(ctx -> {
            MultipartProperties props = ctx.getBean(MultipartProperties.class);
            long shadowingLimit = ctx.getEnvironment().getProperty(
                    "app.shadowing.max-upload-bytes", Long.class, 0L);
            assertEquals(DataSize.ofMegabytes(2), props.getMaxFileSize());
            assertEquals(DataSize.ofMegabytes(3), props.getMaxRequestSize());
            assertEquals(shadowingLimit, props.getMaxFileSize().toBytes());
        });
    }

    @Test
    @DisplayName("application.yml binds RATE_LIMIT_TRUSTED_PROXIES default with IPv6 loopback cleanly")
    void testRateLimitTrustedProxiesYamlBinding() throws IOException {
        List<PropertySource<?>> sources = yamlLoader.load("application", new ClassPathResource("application.yml"));
        assertEquals(
                "${RATE_LIMIT_TRUSTED_PROXIES:127.0.0.1/32,::1/128,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16}",
                findProperty(sources, "app.rate-limit.trusted-proxies"));

        ApplicationContextRunner runner = new ApplicationContextRunner()
                .withUserConfiguration(RateLimitPropertiesBindingConfig.class)
                .withInitializer(ctx -> sources.forEach(src -> ctx.getEnvironment().getPropertySources().addLast(src)));

        runner.run(ctx -> {
            RateLimitProperties props = ctx.getBean(RateLimitProperties.class);
            assertEquals(ClientIpResolver.DEFAULT_TRUSTED_PROXIES, props.getTrustedProxies());
        });

        runner.withPropertyValues("RATE_LIMIT_TRUSTED_PROXIES=127.0.0.1/32,::1/128")
                .run(ctx -> {
                    RateLimitProperties props = ctx.getBean(RateLimitProperties.class);
                    assertEquals(List.of("127.0.0.1/32", "::1/128"), props.getTrustedProxies());
                });
    }

    @Test
    @DisplayName("AuthDemoDataInitializer loads only in dev profile when explicitly enabled")
    void testAuthDemoDataInitializerProfileAndPropertyGuard() {
        ApplicationContextRunner runner = new ApplicationContextRunner()
                .withBean(UserRepository.class, () -> mock(UserRepository.class))
                .withBean(PasswordEncoder.class, () -> mock(PasswordEncoder.class))
                .withUserConfiguration(AuthDemoDataInitializer.class);

        runner.run(ctx -> assertFalse(ctx.containsBean("authDemoDataInitializer")));

        runner.withPropertyValues("spring.profiles.active=prod")
                .run(ctx -> assertFalse(ctx.containsBean("authDemoDataInitializer")));

        runner.withPropertyValues("spring.profiles.active=test")
                .run(ctx -> assertFalse(ctx.containsBean("authDemoDataInitializer")));

        runner.withPropertyValues("spring.profiles.active=dev", "app.auth.demo-users.enabled=false")
                .run(ctx -> assertFalse(ctx.containsBean("authDemoDataInitializer")));

        runner.withPropertyValues("spring.profiles.active=dev", "app.auth.demo-users.enabled=true")
                .run(ctx -> assertNotNull(ctx.getBean(AuthDemoDataInitializer.class)));
    }

    private Object findProperty(List<PropertySource<?>> sources, String key) {
        for (PropertySource<?> source : sources) {
            if (source.containsProperty(key)) {
                return source.getProperty(key);
            }
        }
        return null;
    }

    @SuppressWarnings("unchecked")
    private Map<String, Object> asStringMap(Object value) {
        assertTrue(value instanceof Map<?, ?>, "Expected YAML mapping");
        return (Map<String, Object>) value;
    }

    private void assertServiceHealthy(Map<String, Object> dependsOn, String serviceName) {
        Map<String, Object> dependency = asStringMap(dependsOn.get(serviceName));
        assertEquals("service_healthy", dependency.get("condition"),
                serviceName + " dependency must wait for service_healthy");
    }

    @EnableConfigurationProperties(RateLimitProperties.class)
    static class RateLimitPropertiesBindingConfig {
    }

    @EnableConfigurationProperties(MultipartProperties.class)
    static class MultipartPropertiesBindingConfig {
    }
}

