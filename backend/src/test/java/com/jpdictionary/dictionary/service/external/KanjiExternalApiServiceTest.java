package com.jpdictionary.dictionary.service.external;

import com.jpdictionary.common.exception.RateLimitExceededException;
import com.jpdictionary.config.RateLimitProperties;
import com.jpdictionary.config.RateLimitService;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.sun.net.httpserver.HttpServer;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.io.IOException;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import java.util.Optional;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class KanjiExternalApiServiceTest {

    @Mock
    private KanjiEntryRepository kanjiEntryRepository;

    private KanjiExternalApiService apiService;

    @BeforeEach
    void setUp() {
        apiService = new KanjiExternalApiService(kanjiEntryRepository, "https://kanjiapi.dev/v1/kanji");
    }

    @Test
    @DisplayName("Should return existing kanji if already in database without calling external network")
    void testExistingKanjiReturnsFromDb() {
        KanjiEntry existing = KanjiEntry.builder()
                .id(1L)
                .characterText("木")
                .strokeCount(4)
                .jlptLevel("N5")
                .hanViet("MỘC")
                .meaning("Cây cối")
                .build();

        when(kanjiEntryRepository.findByCharacterText("木")).thenReturn(Optional.of(existing));

        Optional<KanjiEntry> result = apiService.fetchAndCacheKanji("木");
        assertTrue(result.isPresent());
        assertEquals("木", result.get().getCharacterText());
        assertEquals(4, result.get().getStrokeCount());
    }

    @Test
    @DisplayName("Should return empty optional for invalid or null input")
    void testInvalidInputReturnsEmpty() {
        Optional<KanjiEntry> res1 = apiService.fetchAndCacheKanji(null);
        assertFalse(res1.isPresent());

        Optional<KanjiEntry> res2 = apiService.fetchAndCacheKanji("   ");
        assertFalse(res2.isPresent());
    }

    @Test
    @DisplayName("Should encode kanji path once, fetch from external API, and save to DB")
    void testFetchExternalKanjiEncodesSingleTimeAndSavesToDb() throws IOException {
        AtomicReference<String> capturedRawPath = new AtomicReference<>();
        String jsonBody = """
                {
                  "kanji": "兎",
                  "stroke_count": 8,
                  "meanings": ["rabbit", "hare"],
                  "kun_readings": ["うさぎ"],
                  "on_readings": ["ト", "ツ"],
                  "jlpt": null
                }
                """;

        HttpServer server = startStubServer(200, jsonBody, capturedRawPath);
        try {
            String baseUrl = "http://localhost:" + server.getAddress().getPort() + "/v1/kanji";
            KanjiExternalApiService localService = new KanjiExternalApiService(kanjiEntryRepository, baseUrl);

            when(kanjiEntryRepository.findByCharacterText("兎")).thenReturn(Optional.empty());
            when(kanjiEntryRepository.save(any(KanjiEntry.class))).thenAnswer(inv -> inv.getArgument(0));

            Optional<KanjiEntry> result = localService.fetchAndCacheKanji("兎");

            assertEquals("/v1/kanji/%E5%85%8E", capturedRawPath.get());
            assertTrue(result.isPresent());

            ArgumentCaptor<KanjiEntry> captor = ArgumentCaptor.forClass(KanjiEntry.class);
            verify(kanjiEntryRepository, times(1)).save(captor.capture());

            KanjiEntry saved = captor.getValue();
            assertEquals("兎", saved.getCharacterText());
            assertEquals(8, saved.getStrokeCount());
            assertEquals("Ngoài JLPT", saved.getJlptLevel());
            assertEquals("", saved.getHanViet());
            assertEquals("ト, ツ", saved.getOnReadings());
            assertEquals("うさぎ", saved.getKunReadings());
            assertEquals("rabbit, hare", saved.getMeaning());
        } finally {
            server.stop(0);
        }
    }

    @Test
    @DisplayName("Should return empty optional and skip DB save when external API returns 404")
    void testFetchExternalKanjiHandlesNotFound() throws IOException {
        AtomicReference<String> capturedRawPath = new AtomicReference<>();
        AtomicInteger callCount = new AtomicInteger();
        HttpServer server = startStubServer(404, "{\"error\":\"not found\"}", capturedRawPath, callCount, 0);
        try {
            String baseUrl = "http://localhost:" + server.getAddress().getPort() + "/v1/kanji";
            KanjiExternalApiService localService = new KanjiExternalApiService(kanjiEntryRepository, baseUrl);

            when(kanjiEntryRepository.findByCharacterText("噂")).thenReturn(Optional.empty());

            Optional<KanjiEntry> result = localService.fetchAndCacheKanji("噂");
            Optional<KanjiEntry> second = localService.fetchAndCacheKanji("噂");

            assertTrue(result.isEmpty());
            assertTrue(second.isEmpty());
            assertEquals(1, callCount.get());
            verify(kanjiEntryRepository, never()).save(any());
        } finally {
            server.stop(0);
        }
    }

    @Test
    @DisplayName("Should deduplicate concurrent external lookups for the same kanji character")
    void testFetchExternalKanjiDeduplicatesConcurrentRequests() throws Exception {
        AtomicInteger callCount = new AtomicInteger();
        String jsonBody = """
                {
                  "kanji": "兎",
                  "stroke_count": 8,
                  "meanings": ["rabbit"],
                  "kun_readings": ["うさぎ"],
                  "on_readings": ["ト"],
                  "jlpt": null
                }
                """;

        HttpServer server = startStubServer(200, jsonBody, new AtomicReference<>(), callCount, 120);
        ExecutorService pool = Executors.newFixedThreadPool(2);
        try {
            String baseUrl = "http://localhost:" + server.getAddress().getPort() + "/v1/kanji";
            KanjiExternalApiService localService = new KanjiExternalApiService(kanjiEntryRepository, baseUrl);

            when(kanjiEntryRepository.findByCharacterText("兎")).thenReturn(Optional.empty());
            when(kanjiEntryRepository.save(any(KanjiEntry.class))).thenAnswer(inv -> {
                KanjiEntry e = inv.getArgument(0);
                e.setId(77L);
                return e;
            });

            CountDownLatch ready = new CountDownLatch(2);
            CountDownLatch start = new CountDownLatch(1);
            Future<Optional<KanjiEntry>> f1 = pool.submit(() -> {
                ready.countDown();
                start.await(2, TimeUnit.SECONDS);
                return localService.fetchAndCacheKanji("兎");
            });
            Future<Optional<KanjiEntry>> f2 = pool.submit(() -> {
                ready.countDown();
                start.await(2, TimeUnit.SECONDS);
                return localService.fetchAndCacheKanji("兎");
            });

            assertTrue(ready.await(2, TimeUnit.SECONDS));
            start.countDown();

            Optional<KanjiEntry> r1 = f1.get(5, TimeUnit.SECONDS);
            Optional<KanjiEntry> r2 = f2.get(5, TimeUnit.SECONDS);

            assertTrue(r1.isPresent());
            assertTrue(r2.isPresent());
            assertEquals(77L, r1.get().getId());
            assertEquals(77L, r2.get().getId());
            assertEquals(1, callCount.get());
            verify(kanjiEntryRepository, times(1)).save(any(KanjiEntry.class));
        } finally {
            pool.shutdownNow();
            server.stop(0);
        }
    }

    @Test
    @DisplayName("Should truncate onReadings and kunReadings to 255 chars to fit DB columns")
    void testFetchExternalKanjiTruncatesOverlongReadings() throws IOException {
        String longReading = "あ".repeat(300);
        String jsonBody = """
                {
                  "kanji": "噂",
                  "stroke_count": 15,
                  "meanings": ["rumor"],
                  "kun_readings": ["%s"],
                  "on_readings": ["%s"],
                  "jlpt": 1
                }
                """.formatted(longReading, longReading);

        HttpServer server = startStubServer(200, jsonBody, new AtomicReference<>());
        try {
            String baseUrl = "http://localhost:" + server.getAddress().getPort() + "/v1/kanji";
            KanjiExternalApiService localService = new KanjiExternalApiService(kanjiEntryRepository, baseUrl);

            when(kanjiEntryRepository.findByCharacterText("噂")).thenReturn(Optional.empty());
            when(kanjiEntryRepository.save(any(KanjiEntry.class))).thenAnswer(inv -> inv.getArgument(0));

            Optional<KanjiEntry> result = localService.fetchAndCacheKanji("噂");

            assertTrue(result.isPresent());
            assertTrue(result.get().getOnReadings().length() <= 255);
            assertTrue(result.get().getKunReadings().length() <= 255);
            assertEquals("N1", result.get().getJlptLevel());
        } finally {
            server.stop(0);
        }
    }

    @Test
    @DisplayName("Should enforce external API quota when kanji lookup misses local DB")
    void testExternalKanjiLookupRateLimit() {
        RateLimitService mockRateLimit = org.mockito.Mockito.mock(RateLimitService.class);
        RateLimitProperties props = new RateLimitProperties();
        apiService.setRateLimitService(mockRateLimit);
        apiService.setRateLimitProperties(props);

        when(kanjiEntryRepository.findByCharacterText("苺")).thenReturn(Optional.empty());
        when(mockRateLimit.consume("kanji_external", "global", props.getKanjiExternal()))
                .thenReturn(new RateLimitService.RateLimitDecision(false, 20L, 0L, 45L));

        assertThrows(RateLimitExceededException.class, () -> apiService.fetchAndCacheKanji("苺"));
    }

    private HttpServer startStubServer(int statusCode, String body, AtomicReference<String> capturedRawPath)
            throws IOException {
        return startStubServer(statusCode, body, capturedRawPath, new AtomicInteger(), 0);
    }

    private HttpServer startStubServer(
            int statusCode,
            String body,
            AtomicReference<String> capturedRawPath,
            AtomicInteger callCount,
            long delayMs)
            throws IOException {
        HttpServer server = HttpServer.create(new InetSocketAddress(0), 0);
        server.createContext("/v1/kanji", exchange -> {
            callCount.incrementAndGet();
            if (delayMs > 0) {
                try {
                    Thread.sleep(delayMs);
                } catch (InterruptedException ignored) {
                    Thread.currentThread().interrupt();
                }
            }
            capturedRawPath.set(exchange.getRequestURI().getRawPath());
            byte[] bytes = body.getBytes(StandardCharsets.UTF_8);
            exchange.getResponseHeaders().add("Content-Type", "application/json; charset=utf-8");
            exchange.sendResponseHeaders(statusCode, bytes.length);
            try (OutputStream os = exchange.getResponseBody()) {
                os.write(bytes);
            }
        });
        server.start();
        return server;
    }
}

