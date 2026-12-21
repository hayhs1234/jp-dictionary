package com.jpdictionary.shadowing.provider;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.parser.AutoCaptionMerger;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

import javax.xml.XMLConstants;
import javax.xml.parsers.DocumentBuilderFactory;
import java.io.StringReader;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

@Component
@Slf4j
public class YouTubeTranscriptProvider implements TranscriptProvider {

    private static final String WATCH_URL_TEMPLATE = "https://www.youtube.com/watch?v=%s&hl=ja";
    private static final String PLAYER_API_URL = "https://www.youtube.com/youtubei/v1/player";
    private static final String ANDROID_CLIENT_VERSION = "20.10.38";
    private static final String THUMBNAIL_TEMPLATE = "https://i.ytimg.com/vi/%s/hqdefault.jpg";
    private static final String PLAYER_RESPONSE_MARKER = "ytInitialPlayerResponse";
    private static final String USER_AGENT =
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                    + "(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36";

    private final ObjectMapper objectMapper;
    private final ShadowingProperties properties;
    private final HttpClient httpClient;

    public YouTubeTranscriptProvider(ObjectMapper objectMapper, ShadowingProperties properties) {
        this.objectMapper = objectMapper;
        this.properties = properties;
        this.httpClient = HttpClient.newBuilder()
                .connectTimeout(Duration.ofMillis(properties.getConnectTimeoutMs()))
                .followRedirects(HttpClient.Redirect.NORMAL)
                .build();
    }

    @Override
    public String getName() {
        return "youtube";
    }

    @Override
    public TranscriptResult fetch(String youtubeVideoId) {
        try {
            JsonNode playerResponse = fetchPlayerResponseViaApi(youtubeVideoId);
            return parseFromPlayerResponse(youtubeVideoId, playerResponse, this::httpGet);
        } catch (TranscriptFetchException ex) {
            if (!"YOUTUBE_FETCH_FAILED".equals(ex.getErrorCode())) {
                throw ex;
            }
            log.debug("YouTube player API fallback to watch page for {}: {}", youtubeVideoId, ex.getMessage());
        }
        String watchHtml = httpGet(String.format(WATCH_URL_TEMPLATE, youtubeVideoId));
        return parseFromWatchHtml(youtubeVideoId, watchHtml, this::httpGet);
    }

    TranscriptResult parseFromWatchHtml(String youtubeVideoId, String watchHtml, UrlFetcher urlFetcher) {
        JsonNode playerResponse = extractPlayerResponseJson(watchHtml);
        return parseFromPlayerResponse(youtubeVideoId, playerResponse, urlFetcher);
    }

    TranscriptResult parseFromPlayerResponse(
            String youtubeVideoId, JsonNode playerResponse, UrlFetcher urlFetcher) {
        validatePlayability(playerResponse);

        JsonNode details = playerResponse.path("videoDetails");
        int durationSeconds = details.path("lengthSeconds").asInt(0);
        boolean isLive = details.path("isLiveContent").asBoolean(false);
        validateVideoConstraints(durationSeconds, isLive);

        String title = nonBlankOrDefault(details.path("title").asText(""), "YouTube " + youtubeVideoId);
        String channelName = nonBlankOrNull(details.path("author").asText(""));
        String thumbnailUrl = String.format(THUMBNAIL_TEMPLATE, youtubeVideoId);

        JsonNode captionTracks = playerResponse.path("captions")
                .path("playerCaptionsTracklistRenderer")
                .path("captionTracks");

        SelectedTrack jaTrack = selectJapaneseTrack(captionTracks);
        if (jaTrack == null) {
            throw new TranscriptFetchException(
                    "NO_SUBTITLES_AVAILABLE",
                    "Video này chưa có phụ đề tiếng Nhật trên YouTube. Bạn có thể tải file .srt hoặc .vtt lên.",
                    422
            );
        }

        List<CaptionCue> rawJaCues = fetchAndParseXmlTrack(jaTrack.baseUrl(), urlFetcher);
        List<CaptionCue> finalJaCues = processJapaneseCues(rawJaCues, jaTrack.source());
        if (finalJaCues.isEmpty()) {
            throw new TranscriptFetchException(
                    "NO_SUBTITLES_AVAILABLE",
                    "Phụ đề tiếng Nhật trên YouTube rỗng. Bạn có thể tải file .srt hoặc .vtt lên.",
                    422
            );
        }

        List<CaptionCue> viCues = fetchOptionalVietnameseTrack(captionTracks, urlFetcher);
        return new TranscriptResult(
                youtubeVideoId, title, channelName, thumbnailUrl,
                durationSeconds, jaTrack.source(), finalJaCues, viCues
        );
    }

    private List<CaptionCue> processJapaneseCues(List<CaptionCue> rawJaCues, TranscriptSource source) {
        List<CaptionCue> cues = source == TranscriptSource.YOUTUBE_AUTO
                ? AutoCaptionMerger.merge(
                        rawJaCues,
                        properties.getAutoMergeGapMs(),
                        properties.getAutoMergeMaxChars(),
                        properties.getAutoMergeMaxDurationMs())
                : rawJaCues;
        if (cues.size() > properties.getMaxSegments()) {
            return new ArrayList<>(cues.subList(0, properties.getMaxSegments()));
        }
        return cues;
    }

    private List<CaptionCue> fetchOptionalVietnameseTrack(JsonNode captionTracks, UrlFetcher urlFetcher) {
        String viUrl = findVietnameseTrackUrl(captionTracks);
        if (viUrl == null) {
            return List.of();
        }
        try {
            return fetchAndParseXmlTrack(viUrl, urlFetcher);
        } catch (RuntimeException ex) {
            log.debug("Optional Vietnamese subtitle fetch failed: {}", ex.getMessage());
            return List.of();
        }
    }

    private void validatePlayability(JsonNode playerResponse) {
        JsonNode statusNode = playerResponse.path("playabilityStatus");
        String status = statusNode.path("status").asText("");
        if (!status.isEmpty() && !"OK".equalsIgnoreCase(status)) {
            throw new TranscriptFetchException(
                    "YOUTUBE_UNAVAILABLE",
                    "Không thể truy cập video YouTube này (riêng tư, bị xóa hoặc hạn chế vùng).",
                    422
            );
        }
        if (statusNode.has("playableInEmbed") && !statusNode.path("playableInEmbed").asBoolean(true)) {
            throw new TranscriptFetchException(
                    "EMBED_DISABLED",
                    "Video YouTube này không cho phép nhúng trên website khác.",
                    422
            );
        }
    }

    private void validateVideoConstraints(int durationSeconds, boolean isLive) {
        if (isLive) {
            throw new TranscriptFetchException(
                    "LIVESTREAM_NOT_SUPPORTED",
                    "Không hỗ trợ video phát trực tiếp (livestream).",
                    422
            );
        }
        if (durationSeconds > properties.getMaxDurationSeconds()) {
            int maxMinutes = properties.getMaxDurationSeconds() / 60;
            throw new TranscriptFetchException(
                    "VIDEO_TOO_LONG",
                    "Video dài vượt quá giới hạn " + maxMinutes + " phút.",
                    422
            );
        }
    }

    SelectedTrack selectJapaneseTrack(JsonNode captionTracks) {
        if (!captionTracks.isArray()) {
            return null;
        }
        String manualUrl = findJapaneseTrackUrl(captionTracks, false);
        if (manualUrl != null) {
            return new SelectedTrack(manualUrl, TranscriptSource.YOUTUBE_MANUAL);
        }
        String autoUrl = findJapaneseTrackUrl(captionTracks, true);
        return autoUrl != null ? new SelectedTrack(autoUrl, TranscriptSource.YOUTUBE_AUTO) : null;
    }

    private String findJapaneseTrackUrl(JsonNode captionTracks, boolean asr) {
        for (JsonNode track : captionTracks) {
            if (!isLanguageMatch(track, "ja")) {
                continue;
            }
            boolean isAsr = "asr".equalsIgnoreCase(track.path("kind").asText(""));
            String baseUrl = track.path("baseUrl").asText("");
            if (isAsr == asr && !baseUrl.isBlank()) {
                return baseUrl;
            }
        }
        return null;
    }

    private boolean isLanguageMatch(JsonNode track, String prefix) {
        String lang = track.path("languageCode").asText("").toLowerCase(Locale.ROOT);
        return lang.equals(prefix) || lang.startsWith(prefix + "-");
    }

    private String findVietnameseTrackUrl(JsonNode captionTracks) {
        if (!captionTracks.isArray()) {
            return null;
        }
        for (JsonNode track : captionTracks) {
            if (!isLanguageMatch(track, "vi")) {
                continue;
            }
            String baseUrl = track.path("baseUrl").asText("");
            if (!baseUrl.isBlank() && !"asr".equalsIgnoreCase(track.path("kind").asText(""))) {
                return baseUrl;
            }
        }
        return null;
    }

    JsonNode extractPlayerResponseJson(String html) {
        int markerIdx = html.indexOf(PLAYER_RESPONSE_MARKER);
        if (markerIdx < 0) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Không thể đọc dữ liệu từ YouTube. Bạn có thể tải file phụ đề .srt/.vtt lên.",
                    502
            );
        }
        int jsonStart = html.indexOf('{', markerIdx);
        int jsonEnd = findMatchingBraceEnd(html, jsonStart);
        if (jsonStart < 0 || jsonEnd < 0) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Dữ liệu YouTube không hợp lệ. Bạn có thể tải file phụ đề .srt/.vtt lên.",
                    502
            );
        }
        try {
            return objectMapper.readTree(html.substring(jsonStart, jsonEnd + 1));
        } catch (Exception ex) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Lỗi phân tích dữ liệu YouTube. Bạn có thể tải file phụ đề .srt/.vtt lên.",
                    502,
                    ex
            );
        }
    }

    private int findMatchingBraceEnd(String text, int startIdx) {
        if (startIdx < 0 || startIdx >= text.length()) {
            return -1;
        }
        int depth = 0;
        boolean inString = false;
        for (int i = startIdx; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (inString) {
                i = skipStringContents(text, i);
                inString = false;
                continue;
            }
            if (ch == '"') {
                inString = true;
            } else if (ch == '{') {
                depth++;
            } else if (ch == '}' && --depth == 0) {
                return i;
            }
        }
        return -1;
    }

    private int skipStringContents(String text, int startIdx) {
        boolean escaped = false;
        for (int i = startIdx; i < text.length(); i++) {
            char ch = text.charAt(i);
            if (escaped) {
                escaped = false;
            } else if (ch == '\\') {
                escaped = true;
            } else if (ch == '"') {
                return i;
            }
        }
        return text.length() - 1;
    }

    private List<CaptionCue> fetchAndParseXmlTrack(String baseUrl, UrlFetcher urlFetcher) {
        String xml = urlFetcher.fetch(baseUrl);
        return parseTimedTextXml(xml);
    }

    List<CaptionCue> parseTimedTextXml(String xml) {
        if (xml == null || xml.isBlank()) {
            return List.of();
        }
        try {
            Document doc = buildSafeXmlFactory().newDocumentBuilder()
                    .parse(new InputSource(new StringReader(xml)));
            NodeList pNodes = doc.getElementsByTagName("p");
            if (pNodes.getLength() > 0) {
                return extractCuesFromNodes(pNodes, true);
            }
            return extractCuesFromNodes(doc.getElementsByTagName("text"), false);
        } catch (Exception ex) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Không đọc được file phụ đề từ YouTube. Bạn có thể tải file .srt/.vtt lên.",
                    502,
                    ex
            );
        }
    }

    private List<CaptionCue> extractCuesFromNodes(NodeList nodes, boolean format3) {
        List<CaptionCue> cues = new ArrayList<>(nodes.getLength());
        for (int i = 0; i < nodes.getLength(); i++) {
            Element element = (Element) nodes.item(i);
            CaptionCue cue = format3 ? toFormat3Cue(element) : toCue(element);
            if (cue != null) {
                cues.add(cue);
            }
        }
        return cues;
    }

    private CaptionCue toFormat3Cue(Element element) {
        String text = normalizeCueText(element.getTextContent());
        if (text.isEmpty()) {
            return null;
        }
        int startMs = Math.max(0, (int) Math.round(parseDoubleAttr(element.getAttribute("t"), 0.0)));
        int durationMs = (int) Math.round(parseDoubleAttr(element.getAttribute("d"), 2000.0));
        int endMs = Math.max(startMs + 400, startMs + Math.max(0, durationMs));
        return new CaptionCue(startMs, endMs, text);
    }

    private DocumentBuilderFactory buildSafeXmlFactory() throws Exception {
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        factory.setFeature(XMLConstants.FEATURE_SECURE_PROCESSING, true);
        factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
        factory.setExpandEntityReferences(false);
        return factory;
    }

    private CaptionCue toCue(Element element) {
        String text = normalizeCueText(element.getTextContent());
        if (text.isEmpty()) {
            return null;
        }
        double startSec = parseDoubleAttr(element.getAttribute("start"), 0.0);
        double durSec = parseDoubleAttr(element.getAttribute("dur"), 2.0);
        int startMs = Math.max(0, (int) Math.round(startSec * 1000.0));
        int endMs = Math.max(startMs + 400, (int) Math.round((startSec + durSec) * 1000.0));
        return new CaptionCue(startMs, endMs, text);
    }

    private String normalizeCueText(String rawText) {
        return decodeHtmlEntities(rawText)
                .replace('\n', ' ')
                .replaceAll("\\s+", " ")
                .trim();
    }

    private double parseDoubleAttr(String raw, double fallback) {
        try {
            return raw == null || raw.isBlank() ? fallback : Double.parseDouble(raw);
        } catch (NumberFormatException ex) {
            return fallback;
        }
    }

    private String decodeHtmlEntities(String input) {
        if (input == null) {
            return "";
        }
        return input
                .replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&quot;", "\"")
                .replace("&#39;", "'")
                .replace("&apos;", "'");
    }

    private JsonNode fetchPlayerResponseViaApi(String youtubeVideoId) {
        String payload = String.format(
                "{\"context\":{\"client\":{\"clientName\":\"ANDROID\",\"clientVersion\":\"%s\","
                        + "\"hl\":\"ja\"}},\"videoId\":\"%s\"}",
                ANDROID_CLIENT_VERSION, youtubeVideoId);
        try {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(PLAYER_API_URL))
                    .header("User-Agent", USER_AGENT)
                    .header("Content-Type", "application/json")
                    .timeout(Duration.ofMillis(properties.getReadTimeoutMs()))
                    .POST(HttpRequest.BodyPublishers.ofString(payload, StandardCharsets.UTF_8))
                    .build();
            HttpResponse<String> response = httpClient.send(
                    request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                throw new TranscriptFetchException(
                        "YOUTUBE_FETCH_FAILED",
                        "YouTube player API trả về mã lỗi " + response.statusCode() + ".",
                        502
                );
            }
            return objectMapper.readTree(response.body());
        } catch (TranscriptFetchException ex) {
            throw ex;
        } catch (InterruptedException ex) {
            Thread.currentThread().interrupt();
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Yêu cầu lấy dữ liệu YouTube bị gián đoạn.",
                    502,
                    ex
            );
        } catch (Exception ex) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Không kết nối được YouTube player API.",
                    502,
                    ex
            );
        }
    }

    private String httpGet(String url) {
        try {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(url))
                    .header("User-Agent", USER_AGENT)
                    .header("Accept-Language", "ja,vi;q=0.9,en;q=0.8")
                    .timeout(Duration.ofMillis(properties.getReadTimeoutMs()))
                    .GET()
                    .build();
            HttpResponse<String> response = httpClient.send(
                    request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                throw new TranscriptFetchException(
                        "YOUTUBE_FETCH_FAILED",
                        "YouTube trả về mã lỗi " + response.statusCode()
                                + ". Bạn có thể tải file phụ đề .srt/.vtt lên.",
                        502
                );
            }
            return response.body();
        } catch (TranscriptFetchException ex) {
            throw ex;
        } catch (InterruptedException ex) {
            Thread.currentThread().interrupt();
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Yêu cầu lấy phụ đề YouTube bị gián đoạn.",
                    502,
                    ex
            );
        } catch (Exception ex) {
            throw new TranscriptFetchException(
                    "YOUTUBE_FETCH_FAILED",
                    "Không kết nối được tới YouTube để lấy phụ đề. Bạn có thể tải file .srt/.vtt lên.",
                    502,
                    ex
            );
        }
    }

    private String nonBlankOrDefault(String value, String fallback) {
        return value == null || value.isBlank() ? fallback : value.trim();
    }

    private String nonBlankOrNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }

    @FunctionalInterface
    interface UrlFetcher {
        String fetch(String url);
    }

    record SelectedTrack(String baseUrl, TranscriptSource source) {
    }
}
