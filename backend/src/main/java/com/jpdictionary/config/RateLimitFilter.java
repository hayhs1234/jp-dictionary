package com.jpdictionary.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.common.response.ApiResponse;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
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
@RequiredArgsConstructor
public class RateLimitFilter extends OncePerRequestFilter {

    private static final String KANJI_DETAIL_PREFIX = "/dictionary/kanji/";

    private final RateLimitService rateLimitService;
    private final RateLimitProperties properties;
    private final ObjectMapper objectMapper;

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
        if (HttpMethod.GET.matches(method)
                && path.startsWith(KANJI_DETAIL_PREFIX)
                && path.length() > KANJI_DETAIL_PREFIX.length()) {
            return new RuleMatch("kanji_detail", resolvePrincipalOrIpKey(request), properties.getKanjiDetail());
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
        return null;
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
        if (properties.isTrustForwardedHeaders()) {
            String forwarded = request.getHeader("X-Forwarded-For");
            if (forwarded != null && !forwarded.isBlank()) {
                int commaIdx = forwarded.indexOf(',');
                String first = (commaIdx > 0 ? forwarded.substring(0, commaIdx) : forwarded).trim();
                if (!first.isEmpty()) {
                    return first;
                }
            }
            String realIp = request.getHeader("X-Real-IP");
            if (realIp != null && !realIp.isBlank()) {
                return realIp.trim();
            }
        }
        String remoteAddr = request.getRemoteAddr();
        return remoteAddr != null && !remoteAddr.isBlank() ? remoteAddr : "unknown";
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

