package com.jpdictionary.translation.provider;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.translation.config.TranslationProperties;
import com.jpdictionary.translation.nlp.SentenceSplitter;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.client.RestClient;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

@Component
@Slf4j
public class GoogleTranslationProvider implements TranslationProvider {

    private static final Set<String> SUPPORTED_LANGS = Set.of("ja", "vi");
    private static final Set<Character> SENTENCE_TERMINATORS = Set.of('。', '！', '？', '.', '!', '?');
    private static final String BROWSER_USER_AGENT =
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36";
    private static final Pattern QUERY_KEY_PATTERN = Pattern.compile("([?&]key=)[^&\\s]+");

    private final TranslationProperties properties;
    private final SentenceSplitter sentenceSplitter;
    private final ObjectMapper objectMapper;
    private final RestClient freeRestClient;
    private final RestClient cloudRestClient;

    @Autowired
    public GoogleTranslationProvider(
            TranslationProperties properties,
            SentenceSplitter sentenceSplitter,
            ObjectMapper objectMapper
    ) {
        this(
                properties,
                sentenceSplitter,
                objectMapper,
                buildRestClient(properties.getGoogle().getFreeBaseUrl(), properties),
                buildRestClient(properties.getGoogle().getCloudBaseUrl(), properties)
        );
    }

    GoogleTranslationProvider(
            TranslationProperties properties,
            SentenceSplitter sentenceSplitter,
            ObjectMapper objectMapper,
            RestClient freeRestClient,
            RestClient cloudRestClient
    ) {
        this.properties = properties;
        this.sentenceSplitter = sentenceSplitter;
        this.objectMapper = objectMapper;
        this.freeRestClient = freeRestClient;
        this.cloudRestClient = cloudRestClient;
    }

    private static RestClient buildRestClient(String baseUrl, TranslationProperties properties) {
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofMillis(properties.getConnectTimeoutMs()));
        factory.setReadTimeout(Duration.ofMillis(properties.getReadTimeoutMs()));
        return RestClient.builder()
                .baseUrl(baseUrl)
                .requestFactory(factory)
                .build();
    }

    @Override
    public String getName() {
        return hasCloudApiKey() ? "google-cloud" : "google-free";
    }

    @Override
    public boolean supports(String sourceLang, String targetLang) {
        return SUPPORTED_LANGS.contains(sourceLang)
                && SUPPORTED_LANGS.contains(targetLang)
                && !sourceLang.equals(targetLang);
    }

    @Override
    public ProviderTranslationResult translate(String text, String sourceLang, String targetLang, String tone) {
        if (hasCloudApiKey()) {
            return translateViaCloudV2(text, sourceLang, targetLang);
        }
        return translateViaFreeEndpoint(text, sourceLang, targetLang);
    }

    private boolean hasCloudApiKey() {
        String apiKey = properties.getGoogle().getApiKey();
        return apiKey != null && !apiKey.isBlank();
    }

    private ProviderTranslationResult translateViaFreeEndpoint(String text, String sourceLang, String targetLang) {
        try {
            MultiValueMap<String, String> formBody = new LinkedMultiValueMap<>();
            formBody.add("q", text);

            String rawResponse = freeRestClient.post()
                    .uri(uriBuilder -> uriBuilder
                            .path("/translate_a/single")
                            .queryParam("client", "gtx")
                            .queryParam("sl", sourceLang)
                            .queryParam("tl", targetLang)
                            .queryParam("dt", "t")
                            .build())
                    .contentType(MediaType.APPLICATION_FORM_URLENCODED)
                    .header("User-Agent", BROWSER_USER_AGENT)
                    .body(formBody)
                    .retrieve()
                    .body(String.class);

            return parseFreeResponse(rawResponse, text);
        } catch (TranslationProviderException ex) {
            throw ex;
        } catch (Exception ex) {
            log.warn("Google free translation request failed: {}", ex.getMessage());
            throw new TranslationProviderException(
                    "Dịch vụ dịch thuật Google Translate tạm thời không phản hồi. Vui lòng thử lại sau.", ex);
        }
    }

    ProviderTranslationResult parseFreeResponse(String rawResponse, String originalText) {
        if (rawResponse == null || rawResponse.isBlank()) {
            throw new TranslationProviderException("Không nhận được dữ liệu từ dịch vụ dịch thuật.");
        }
        try {
            JsonNode root = objectMapper.readTree(rawResponse);
            JsonNode segmentsNode = root.get(0);
            if (segmentsNode == null || !segmentsNode.isArray() || segmentsNode.isEmpty()) {
                throw new TranslationProviderException("Dữ liệu phản hồi từ Google Translate không hợp lệ.");
            }

            List<AlignedPair> rawPairs = extractRawPairs(segmentsNode);
            String fullTranslation = joinTranslatedSegments(rawPairs);
            List<AlignedPair> mergedSentences = mergeSegmentPairsToSentences(rawPairs, originalText, fullTranslation);
            return new ProviderTranslationResult(fullTranslation.trim(), mergedSentences);
        } catch (TranslationProviderException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new TranslationProviderException("Không thể xử lý kết quả dịch từ Google Translate.", ex);
        }
    }

    private List<AlignedPair> extractRawPairs(JsonNode segmentsNode) {
        List<AlignedPair> pairs = new ArrayList<>();
        for (JsonNode segment : segmentsNode) {
            if (!segment.isArray() || segment.size() < 2) {
                continue;
            }
            String translated = segment.get(0).isNull() ? "" : segment.get(0).asText("");
            String source = segment.get(1).isNull() ? "" : segment.get(1).asText("");
            if (!translated.isEmpty() || !source.isEmpty()) {
                pairs.add(new AlignedPair(source, translated));
            }
        }
        return pairs;
    }

    private String joinTranslatedSegments(List<AlignedPair> rawPairs) {
        StringBuilder full = new StringBuilder();
        for (AlignedPair pair : rawPairs) {
            full.append(pair.translatedText());
        }
        return full.toString();
    }

    private List<AlignedPair> mergeSegmentPairsToSentences(
            List<AlignedPair> rawPairs,
            String originalText,
            String fullTranslation
    ) {
        if (rawPairs.isEmpty()) {
            return List.of(new AlignedPair(originalText.trim(), fullTranslation.trim()));
        }

        List<AlignedPair> sentences = new ArrayList<>();
        StringBuilder srcBuf = new StringBuilder();
        StringBuilder tgtBuf = new StringBuilder();

        for (AlignedPair pair : rawPairs) {
            srcBuf.append(pair.sourceText());
            tgtBuf.append(pair.translatedText());
            if (endsWithSentenceBoundary(pair.sourceText())) {
                flushAlignedSentence(sentences, srcBuf, tgtBuf);
            }
        }
        flushAlignedSentence(sentences, srcBuf, tgtBuf);

        if (sentences.isEmpty()) {
            sentences.add(new AlignedPair(originalText.trim(), fullTranslation.trim()));
        }
        return sentences;
    }

    private boolean endsWithSentenceBoundary(String segment) {
        if (segment == null || segment.isEmpty()) {
            return false;
        }
        if (segment.endsWith("\n")) {
            return true;
        }
        String trimmed = segment.trim();
        if (trimmed.isEmpty()) {
            return false;
        }
        char lastChar = trimmed.charAt(trimmed.length() - 1);
        return SENTENCE_TERMINATORS.contains(lastChar);
    }

    private void flushAlignedSentence(
            List<AlignedPair> sentences,
            StringBuilder srcBuf,
            StringBuilder tgtBuf
    ) {
        String src = srcBuf.toString().trim();
        String tgt = tgtBuf.toString().trim();
        if (!src.isEmpty() || !tgt.isEmpty()) {
            sentences.add(new AlignedPair(src, tgt));
        }
        srcBuf.setLength(0);
        tgtBuf.setLength(0);
    }

    private ProviderTranslationResult translateViaCloudV2(String text, String sourceLang, String targetLang) {
        List<String> sourceSentences = sentenceSplitter.split(text);
        if (sourceSentences.isEmpty()) {
            sourceSentences = List.of(text.trim());
        }
        try {
            Map<String, Object> body = Map.of(
                    "q", sourceSentences,
                    "source", sourceLang,
                    "target", targetLang,
                    "format", "text"
            );

            String apiKey = properties.getGoogle().getApiKey().trim();
            String rawResponse = cloudRestClient.post()
                    .uri("/language/translate/v2")
                    .header("X-goog-api-key", apiKey)
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(body)
                    .retrieve()
                    .body(String.class);

            return parseCloudV2Response(rawResponse, sourceSentences);
        } catch (TranslationProviderException ex) {
            throw ex;
        } catch (Exception ex) {
            log.warn("Google Cloud Translation API request failed: {}", sanitizeErrorMessage(ex.getMessage()));
            throw new TranslationProviderException(
                    "Không thể kết nối Google Cloud Translation API. Vui lòng thử lại sau.", ex);
        }
    }

    private String sanitizeErrorMessage(String message) {
        if (message == null || message.isBlank()) {
            return "";
        }
        String sanitized = QUERY_KEY_PATTERN.matcher(message).replaceAll("$1[REDACTED]");
        String apiKey = properties.getGoogle().getApiKey();
        if (apiKey != null && !apiKey.isBlank()) {
            sanitized = sanitized.replace(apiKey.trim(), "[REDACTED]");
        }
        return sanitized;
    }

    ProviderTranslationResult parseCloudV2Response(String rawResponse, List<String> sourceSentences) {
        try {
            JsonNode root = objectMapper.readTree(rawResponse);
            JsonNode translationsNode = root.path("data").path("translations");
            if (!translationsNode.isArray() || translationsNode.isEmpty()) {
                throw new TranslationProviderException("Phản hồi Google Cloud Translation API không hợp lệ.");
            }

            List<AlignedPair> pairs = new ArrayList<>();
            StringBuilder full = new StringBuilder();
            int count = Math.min(sourceSentences.size(), translationsNode.size());
            for (int i = 0; i < count; i++) {
                String translated = translationsNode.get(i).path("translatedText").asText("").trim();
                pairs.add(new AlignedPair(sourceSentences.get(i), translated));
                if (i > 0) {
                    full.append(' ');
                }
                full.append(translated);
            }
            return new ProviderTranslationResult(full.toString().trim(), pairs);
        } catch (TranslationProviderException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new TranslationProviderException("Không thể xử lý dữ liệu từ Google Cloud Translation API.", ex);
        }
    }
}

