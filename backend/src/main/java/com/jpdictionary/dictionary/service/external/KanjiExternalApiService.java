package com.jpdictionary.dictionary.service.external;

import com.github.benmanes.caffeine.cache.Cache;
import com.github.benmanes.caffeine.cache.Caffeine;
import com.jpdictionary.common.exception.RateLimitExceededException;
import com.jpdictionary.config.RateLimitProperties;
import com.jpdictionary.config.RateLimitService;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestClient;

import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ConcurrentHashMap;

@Service
@Slf4j
public class KanjiExternalApiService {

    private static final int MAX_READINGS_LENGTH = 255;
    private static final int DEFAULT_CONNECT_TIMEOUT_MS = 2_000;
    private static final int DEFAULT_READ_TIMEOUT_MS = 2_500;
    private static final long DEFAULT_NEGATIVE_CACHE_MINUTES = 5L;

    private final KanjiEntryRepository kanjiEntryRepository;
    private final RestClient restClient;
    private final Cache<String, Boolean> negativeCache;
    private final ConcurrentHashMap<String, CompletableFuture<Optional<KanjiEntry>>> inFlightLookups =
            new ConcurrentHashMap<>();
    private RateLimitService rateLimitService;
    private RateLimitProperties rateLimitProperties;

    public KanjiExternalApiService(KanjiEntryRepository kanjiEntryRepository, String baseUrl) {
        this(
                kanjiEntryRepository,
                baseUrl,
                DEFAULT_CONNECT_TIMEOUT_MS,
                DEFAULT_READ_TIMEOUT_MS,
                DEFAULT_NEGATIVE_CACHE_MINUTES
        );
    }

    @Autowired
    public KanjiExternalApiService(
            KanjiEntryRepository kanjiEntryRepository,
            @Value("${app.kanji-api.base-url:https://kanjiapi.dev/v1/kanji}") String baseUrl,
            @Value("${app.kanji-api.connect-timeout-ms:2000}") int connectTimeoutMs,
            @Value("${app.kanji-api.read-timeout-ms:2500}") int readTimeoutMs,
            @Value("${app.kanji-api.negative-cache-minutes:5}") long negativeCacheMinutes
    ) {
        this.kanjiEntryRepository = kanjiEntryRepository;

        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofMillis(Math.max(500, connectTimeoutMs)));
        factory.setReadTimeout(Duration.ofMillis(Math.max(500, readTimeoutMs)));

        this.restClient = RestClient.builder()
                .baseUrl(baseUrl)
                .requestFactory(factory)
                .build();

        this.negativeCache = Caffeine.newBuilder()
                .expireAfterWrite(Duration.ofMinutes(Math.max(1, negativeCacheMinutes)))
                .maximumSize(5_000)
                .build();
    }

    @Autowired(required = false)
    public void setRateLimitService(RateLimitService rateLimitService) {
        this.rateLimitService = rateLimitService;
    }

    @Autowired(required = false)
    public void setRateLimitProperties(RateLimitProperties rateLimitProperties) {
        this.rateLimitProperties = rateLimitProperties;
    }

    /**
     * Fetch kanji details from external API (e.g. kanjiapi.dev) and cache into local DB.
     * Uses single-flight deduplication and short negative caching to prevent blocking bursts.
     *
     * @param character Single kanji character
     * @return Optional containing the cached KanjiEntry if found, empty otherwise
     */
    public Optional<KanjiEntry> fetchAndCacheKanji(String character) {
        if (character == null || character.trim().isEmpty()) {
            return Optional.empty();
        }

        String ch = character.trim().substring(0, 1);

        Optional<KanjiEntry> existing = kanjiEntryRepository.findByCharacterText(ch);
        if (existing.isPresent()) {
            return existing;
        }

        if (negativeCache.getIfPresent(ch) != null) {
            return Optional.empty();
        }

        return fetchWithSingleFlight(ch);
    }

    private Optional<KanjiEntry> fetchWithSingleFlight(String ch) {
        CompletableFuture<Optional<KanjiEntry>> newLookup = new CompletableFuture<>();
        CompletableFuture<Optional<KanjiEntry>> existingLookup = inFlightLookups.putIfAbsent(ch, newLookup);
        if (existingLookup != null) {
            return existingLookup.join();
        }

        try {
            Optional<KanjiEntry> result = fetchAndPersist(ch);
            newLookup.complete(result);
            return result;
        } catch (RateLimitExceededException ex) {
            newLookup.complete(Optional.empty());
            throw ex;
        } catch (RuntimeException ex) {
            newLookup.complete(Optional.empty());
            log.warn("Unexpected error resolving external kanji '{}': {}", ch, ex.getMessage());
            return Optional.empty();
        } finally {
            inFlightLookups.remove(ch, newLookup);
        }
    }

    private Optional<KanjiEntry> fetchAndPersist(String ch) {
        Optional<KanjiEntry> existing = kanjiEntryRepository.findByCharacterText(ch);
        if (existing.isPresent()) {
            return existing;
        }
        return fetchExternalKanji(ch);
    }

    private Optional<KanjiEntry> fetchExternalKanji(String ch) {
        enforceExternalLookupRateLimit();
        try {
            ExternalKanjiApiResponse res = restClient.get()
                    .uri("/{char}", ch)
                    .retrieve()
                    .body(ExternalKanjiApiResponse.class);

            if (res == null || res.getKanji() == null) {
                negativeCache.put(ch, Boolean.TRUE);
                return Optional.empty();
            }

            KanjiEntry newEntry = buildKanjiEntry(ch, res);
            KanjiEntry saved = saveSafely(ch, newEntry);
            log.info("Hybrid Model: Successfully fetched & cached external kanji '{}' into database", ch);
            return Optional.ofNullable(saved);

        } catch (RateLimitExceededException e) {
            throw e;
        } catch (HttpClientErrorException.NotFound e) {
            negativeCache.put(ch, Boolean.TRUE);
            log.debug("External kanji API returned 404 for character '{}'", ch);
            return Optional.empty();
        } catch (Exception e) {
            negativeCache.put(ch, Boolean.TRUE);
            log.warn("Failed to fetch external kanji for '{}': {}", ch, e.getMessage());
            return Optional.empty();
        }
    }

    private void enforceExternalLookupRateLimit() {
        if (rateLimitService == null || rateLimitProperties == null) {
            return;
        }
        RateLimitService.RateLimitDecision decision = rateLimitService.consume(
                "kanji_external", "global", rateLimitProperties.getKanjiExternal());
        if (!decision.allowed()) {
            throw new RateLimitExceededException(
                    "Hệ thống tra cứu chữ Hán mở rộng đang quá tải. Vui lòng thử lại sau "
                            + decision.retryAfterSeconds() + " giây.");
        }
    }

    private KanjiEntry saveSafely(String ch, KanjiEntry newEntry) {
        try {
            return kanjiEntryRepository.save(newEntry);
        } catch (DataIntegrityViolationException ex) {
            return kanjiEntryRepository.findByCharacterText(ch).orElse(null);
        }
    }

    private KanjiEntry buildKanjiEntry(String ch, ExternalKanjiApiResponse res) {
        String onReadings = truncate(formatReadings(res.getOnReadings(), "-"), MAX_READINGS_LENGTH);
        String kunReadings = truncate(formatReadings(res.getKunReadings(), "-"), MAX_READINGS_LENGTH);
        String meanings = formatReadings(res.getMeanings(), "Chữ Hán tiếng Nhật");
        String jlptStr = res.getJlpt() != null ? "N" + res.getJlpt() : "Ngoài JLPT";
        int strokeCount = res.getStrokeCount() != null ? res.getStrokeCount() : 0;

        return KanjiEntry.builder()
                .characterText(ch)
                .strokeCount(strokeCount)
                .jlptLevel(jlptStr)
                .hanViet("")
                .onReadings(onReadings)
                .kunReadings(kunReadings)
                .meaning(meanings)
                .radicals("")
                .build();
    }

    private String truncate(String value, int maxLength) {
        if (value == null || value.length() <= maxLength) {
            return value;
        }
        return value.substring(0, maxLength);
    }

    private String formatReadings(List<String> list, String defaultVal) {
        if (list != null && !list.isEmpty()) {
            return String.join(", ", list);
        }
        return defaultVal;
    }
}

