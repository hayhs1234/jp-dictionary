package com.jpdictionary.config;

import com.jpdictionary.auth.config.AuthDemoDataInitializer;
import com.jpdictionary.auth.repository.UserRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.boot.env.YamlPropertySourceLoader;
import org.springframework.boot.test.context.runner.ApplicationContextRunner;
import org.springframework.core.env.PropertySource;
import org.springframework.core.io.ClassPathResource;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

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
}

