package com.jpdictionary.shadowing.parser;

import com.jpdictionary.common.exception.BadRequestException;

import java.net.URI;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

public final class YouTubeUrlParser {

    private static final Pattern VIDEO_ID_PATTERN = Pattern.compile("^[A-Za-z0-9_-]{11}$");
    private static final Set<String> YOUTUBE_HOSTS = Set.of(
            "youtube.com",
            "www.youtube.com",
            "m.youtube.com",
            "music.youtube.com",
            "youtube-nocookie.com",
            "www.youtube-nocookie.com"
    );

    private YouTubeUrlParser() {
    }

    public static String extractVideoId(String rawInput) {
        if (rawInput == null || rawInput.isBlank()) {
            throw new BadRequestException("Vui lòng nhập đường dẫn YouTube hợp lệ.");
        }
        String trimmed = rawInput.trim();
        if (VIDEO_ID_PATTERN.matcher(trimmed).matches()) {
            return trimmed;
        }
        URI uri = parseUri(trimmed);
        String host = normalizeHost(uri.getHost());
        String videoId = extractFromHost(host, uri);
        if (videoId == null || !VIDEO_ID_PATTERN.matcher(videoId).matches()) {
            throw new BadRequestException(
                    "Đường dẫn YouTube không hợp lệ. Hỗ trợ watch?v=, youtu.be/, shorts/, embed/.");
        }
        return videoId;
    }

    private static URI parseUri(String trimmed) {
        String candidate = trimmed.contains("://") ? trimmed : "https://" + trimmed;
        try {
            return URI.create(candidate);
        } catch (IllegalArgumentException ex) {
            throw new BadRequestException("Đường dẫn YouTube không hợp lệ.");
        }
    }

    private static String normalizeHost(String host) {
        return host == null ? "" : host.toLowerCase(Locale.ROOT);
    }

    private static String extractFromHost(String host, URI uri) {
        String path = uri.getPath() == null ? "" : uri.getPath();
        if ("youtu.be".equals(host) || "www.youtu.be".equals(host)) {
            return firstPathSegment(path);
        }
        if (!YOUTUBE_HOSTS.contains(host)) {
            return null;
        }
        if ("/watch".equals(path)) {
            return queryParam(uri.getRawQuery(), "v");
        }
        return extractFromSpecialPath(path);
    }

    private static String extractFromSpecialPath(String path) {
        String[] prefixes = {"/embed/", "/shorts/", "/live/", "/v/"};
        for (String prefix : prefixes) {
            if (path.startsWith(prefix)) {
                return firstPathSegment(path.substring(prefix.length()));
            }
        }
        return null;
    }

    private static String firstPathSegment(String path) {
        String cleaned = path.startsWith("/") ? path.substring(1) : path;
        int slashIdx = cleaned.indexOf('/');
        return slashIdx >= 0 ? cleaned.substring(0, slashIdx) : cleaned;
    }

    private static String queryParam(String rawQuery, String key) {
        if (rawQuery == null || rawQuery.isBlank()) {
            return null;
        }
        for (String pair : rawQuery.split("&")) {
            int eq = pair.indexOf('=');
            if (eq > 0 && key.equals(pair.substring(0, eq))) {
                return URLDecoder.decode(pair.substring(eq + 1), StandardCharsets.UTF_8);
            }
        }
        return null;
    }
}

