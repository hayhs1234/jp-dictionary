package com.jpdictionary.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.common.response.ApiResponse;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.lang.NonNull;
import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

@Component
public class RateLimitFilter extends OncePerRequestFilter {

    private static final String KANJI_DETAIL_PREFIX = "/dictionary/kanji/";
    private static final String JLPT_TOPICS_PREFIX = "/jlpt/topics/";
    private static final String JLPT_QUIZ_SUFFIX = "/quiz";
    private static final String JLPT_QUIZ_SUBMIT_SUFFIX = "/quiz/submit";

    private final RateLimitService rateLimitService;
    private final RateLimitProperties properties;
    private final ObjectMapper objectMapper;
    private final ClientIpResolver clientIpResolver;

    public RateLimitFilter(
            RateLimitService rateLimitService,
            RateLimitProperties properties,
            ObjectMapper objectMapper
    ) {
        this.rateLimitService = rateLimitService;
        this.properties = properties;
        this.objectMapper = objectMapper;
        this.clientIpResolver = new ClientIpResolver(
                properties.isTrustForwardedHeaders(),
                properties.getTrustedProxies());
    }

    @Override
    protected void doFilterInternal(
            @NonNull HttpServletRequest request,
            @NonNull HttpServletResponse response,
            @NonNull FilterChain filterChain
    ) throws ServletException, IOException {
        if (!properties.isEnabled()) {
            filterChain.doFilter(request, response);
            return;
        }

        RuleMatch match = resolveRule(request);
        if (match == null) {
            filterChain.doFilter(request, response);
            return;
        }

        RateLimitService.RateLimitDecision decision =
                rateLimitService.consume(match.bucket(), match.key(), match.policy());
        if (decision.limit() > 0L) {
            response.setHeader("X-RateLimit-Limit", String.valueOf(decision.limit()));
            response.setHeader("X-RateLimit-Remaining", String.valueOf(decision.remaining()));
        }

        if (!decision.allowed()) {
            writeTooManyRequests(response, decision.retryAfterSeconds());
            return;
        }

        filterChain.doFilter(request, response);
    }

    private RuleMatch resolveRule(HttpServletRequest request) {
        String method = request.getMethod();
        String path = resolveServletPath(request);

        if (HttpMethod.POST.matches(method)) {
            return resolvePostRule(request, path);
        }
        if (HttpMethod.GET.matches(method)) {
            return resolveGetRule(request, path);
        }
        return null;
    }

    private RuleMatch resolveGetRule(HttpServletRequest request, String path) {
        if (path.startsWith(KANJI_DETAIL_PREFIX)
                && path.length() > KANJI_DETAIL_PREFIX.length()) {
            return new RuleMatch("kanji_detail", resolvePrincipalOrIpKey(request), properties.getKanjiDetail());
        }
        if (isJlptTopicSubpath(path, JLPT_QUIZ_SUFFIX)) {
            return new RuleMatch("jlpt_quiz", resolvePrincipalOrIpKey(request), properties.getJlptQuiz());
        }
        return null;
    }

    private RuleMatch resolvePostRule(HttpServletRequest request, String path) {
        if ("/auth/login".equals(path)) {
            return new RuleMatch("login_ip", "ip:" + resolveClientIp(request), properties.getLoginIp());
        }
        if ("/auth/register".equals(path) || "/auth/register/resend-otp".equals(path)) {
            return new RuleMatch("register_ip", "ip:" + resolveClientIp(request), properties.getRegisterIp());
        }
        if ("/auth/register/verify-otp".equals(path)) {
            return new RuleMatch("verify_otp_ip", "ip:" + resolveClientIp(request), properties.getVerifyOtpIp());
        }
        if ("/auth/forgot-password".equals(path) || "/auth/forgot-password/resend-otp".equals(path)) {
            return new RuleMatch(
                    "forgot_password_ip", "ip:" + resolveClientIp(request), properties.getForgotPasswordIp());
        }
        if ("/auth/forgot-password/verify-otp".equals(path) || "/auth/forgot-password/reset".equals(path)) {
            return new RuleMatch(
                    "reset_password_ip", "ip:" + resolveClientIp(request), properties.getResetPasswordIp());
        }
        return resolveContentPostRule(request, path);
    }

    private RuleMatch resolveContentPostRule(HttpServletRequest request, String path) {
        if ("/translate".equals(path)) {
            return new RuleMatch("translate", resolvePrincipalOrIpKey(request), properties.getTranslate());
        }
        if ("/shadowing/videos/import".equals(path) || "/shadowing/videos/import-file".equals(path)) {
            return new RuleMatch("shadowing_import", resolvePrincipalOrIpKey(request),
                    properties.getShadowingImport());
        }
        if (path.startsWith("/shadowing/videos/") && path.endsWith("/translate")) {
            return new RuleMatch("shadowing_translate", resolvePrincipalOrIpKey(request),
                    properties.getShadowingTranslate());
        }
        if (isJlptTopicSubpath(path, JLPT_QUIZ_SUBMIT_SUFFIX)) {
            return new RuleMatch("jlpt_quiz_submit", resolvePrincipalOrIpKey(request),
                    properties.getJlptQuizSubmit());
        }
        if ("/feedbacks".equals(path)) {
            return new RuleMatch("feedback_submit", resolvePrincipalOrIpKey(request),
                    properties.getFeedbackSubmit());
        }
        return null;
    }

    private boolean isJlptTopicSubpath(String path, String suffix) {
        if (!path.startsWith(JLPT_TOPICS_PREFIX) || !path.endsWith(suffix)) {
            return false;
        }
        int idEnd = path.length() - suffix.length();
        if (idEnd <= JLPT_TOPICS_PREFIX.length()) {
            return false;
        }
        String topicIdSegment = path.substring(JLPT_TOPICS_PREFIX.length(), idEnd);
        return topicIdSegment.indexOf('/') < 0;
    }

    private String resolveServletPath(HttpServletRequest request) {
        String servletPath = request.getServletPath();
        if (servletPath != null && !servletPath.isEmpty()) {
            return servletPath;
        }
        String uri = request.getRequestURI();
        return uri != null ? uri : "";
    }

    private String resolvePrincipalOrIpKey(HttpServletRequest request) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null
                && auth.isAuthenticated()
                && !(auth instanceof AnonymousAuthenticationToken)
                && auth.getName() != null
                && !auth.getName().isBlank()) {
            return "user:" + auth.getName().trim().toLowerCase(Locale.ROOT);
        }
        return "ip:" + resolveClientIp(request);
    }

    private String resolveClientIp(HttpServletRequest request) {
        return clientIpResolver.resolveClientIp(request);
    }

    private void writeTooManyRequests(HttpServletResponse response, long retryAfterSeconds) throws IOException {
        response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
        response.setHeader("Retry-After", String.valueOf(retryAfterSeconds));
        response.setContentType(MediaType.APPLICATION_JSON_VALUE);
        response.setCharacterEncoding(StandardCharsets.UTF_8.name());
        ApiResponse<Void> body = ApiResponse.error(
                "Bạn thao tác quá nhanh. Vui lòng thử lại sau " + retryAfterSeconds + " giây.");
        objectMapper.writeValue(response.getWriter(), body);
    }

    private record RuleMatch(String bucket, String key, RateLimitProperties.Policy policy) {
    }
}

