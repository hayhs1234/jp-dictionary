package com.jpdictionary.config;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.security.JwtService;
import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.dictionary.dto.KanjiBreakdownDto;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.dto.JlptQuizResultDto;
import com.jpdictionary.jlpt.dto.JlptTopicQuizDto;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import com.jpdictionary.jlpt.service.JlptRoadmapService;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.shadowing.service.ShadowingService;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
import com.jpdictionary.translation.service.TranslationService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.nullable;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false",
        "app.rate-limit.enabled=true",
        "app.rate-limit.store=memory",
        "app.rate-limit.trust-forwarded-headers=false",
        "app.rate-limit.login-ip.limit=2",
        "app.rate-limit.login-ip.window-seconds=60",
        "app.rate-limit.register-ip.limit=2",
        "app.rate-limit.register-ip.window-seconds=60",
        "app.rate-limit.forgot-password-ip.limit=2",
        "app.rate-limit.forgot-password-ip.window-seconds=60",
        "app.rate-limit.reset-password-ip.limit=2",
        "app.rate-limit.reset-password-ip.window-seconds=60",
        "app.rate-limit.translate.limit=2",
        "app.rate-limit.translate.window-seconds=60",
        "app.rate-limit.shadowing-import.limit=2",
        "app.rate-limit.shadowing-import.window-seconds=60",
        "app.rate-limit.shadowing-translate.limit=2",
        "app.rate-limit.shadowing-translate.window-seconds=60",
        "app.rate-limit.kanji-detail.limit=2",
        "app.rate-limit.kanji-detail.window-seconds=60",
        "app.rate-limit.jlpt-quiz.limit=2",
        "app.rate-limit.jlpt-quiz.window-seconds=60",
        "app.rate-limit.jlpt-quiz-submit.limit=2",
        "app.rate-limit.jlpt-quiz-submit.window-seconds=60"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class RateLimitSecurityIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private JwtService jwtService;

    @MockitoBean
    private UserRepository userRepository;

    @MockitoBean
    private PendingRegistrationRepository pendingRegistrationRepository;

    @MockitoBean
    private PasswordResetRepository passwordResetRepository;

    @MockitoBean
    private OtpEmailService otpEmailService;

    @MockitoBean
    private DictionaryService dictionaryService;

    @MockitoBean
    private TranslationService translationService;

    @MockitoBean
    private ShadowingService shadowingService;

    @MockitoBean
    private JlptRoadmapService jlptRoadmapService;

    @MockitoBean
    private DictionaryEntryRepository dictionaryEntryRepository;

    @MockitoBean
    private DictionaryFormRepository dictionaryFormRepository;

    @MockitoBean
    private DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @MockitoBean
    private KanjiEntryRepository kanjiEntryRepository;

    @MockitoBean
    private DeckRepository deckRepository;

    @MockitoBean
    private FlashcardRepository flashcardRepository;

    @MockitoBean
    private ReviewLogRepository reviewLogRepository;

    @MockitoBean
    private JlptTopicRepository jlptTopicRepository;

    @MockitoBean
    private JlptTopicVocabItemRepository jlptTopicVocabItemRepository;

    @MockitoBean
    private JlptTopicKanjiItemRepository jlptTopicKanjiItemRepository;

    @MockitoBean
    private JlptGrammarPointRepository jlptGrammarPointRepository;

    @MockitoBean
    private JlptQuizQuestionRepository jlptQuizQuestionRepository;

    @MockitoBean
    private UserJlptItemProgressRepository userJlptItemProgressRepository;

    @MockitoBean
    private UserJlptTopicQuizResultRepository userJlptTopicQuizResultRepository;

    @MockitoBean
    private ShadowingVideoRepository shadowingVideoRepository;

    @MockitoBean
    private ShadowingSegmentRepository shadowingSegmentRepository;

    @MockitoBean
    private UserShadowingHistoryRepository userShadowingHistoryRepository;

    @MockitoBean
    private FeedbackRepository feedbackRepository;

    @MockitoBean
    private NotificationRepository notificationRepository;

    @BeforeEach
    void setUpMocks() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(any(), any()))
                .thenReturn(Optional.empty());
        when(userRepository.existsByEmailIgnoreCase(any())).thenReturn(true);
        when(translationService.translate(any(TranslateRequestDto.class)))
                .thenReturn(TranslateResponseDto.builder()
                        .sourceLang("ja")
                        .targetLang("vi")
                        .provider("google-free")
                        .translatedText("Xin chào")
                        .sentences(List.of())
                        .keyParticles(List.of())
                        .build());
        when(dictionaryService.getKanjiDetail("苺"))
                .thenReturn(KanjiBreakdownDto.builder().character("苺").build());
        when(shadowingService.importFromYouTube(anyString(), anyString()))
                .thenReturn(ShadowingVideoDetailDto.builder().id(1L).fromCache(true).build());
        when(shadowingService.importFromSubtitleFile(anyString(), nullable(String.class), any(), anyString()))
                .thenReturn(ShadowingVideoDetailDto.builder().id(2L).fromCache(false).build());
        when(shadowingService.translateVideo(anyLong()))
                .thenReturn(TranslateVideoResponseDto.builder()
                        .videoId(1L)
                        .viTranslationStatus("MACHINE_TRANSLATED")
                        .translatedCount(1)
                        .segments(List.of())
                        .build());
        when(jlptRoadmapService.getRoadmapOverview(nullable(String.class))).thenReturn(List.of());
        when(jlptRoadmapService.getTopicQuiz(1L))
                .thenReturn(JlptTopicQuizDto.builder()
                        .topicId(1L)
                        .jlptLevel("N5")
                        .skillType("VOCAB")
                        .questions(List.of())
                        .build());
        when(jlptRoadmapService.submitTopicQuiz(anyLong(), any(), nullable(String.class)))
                .thenReturn(JlptQuizResultDto.builder()
                        .topicId(1L)
                        .score(1)
                        .totalQuestions(1)
                        .scorePercent(100)
                        .passed(true)
                        .persisted(false)
                        .feedback(List.of())
                        .build());
    }

    @Test
    @DisplayName("Should return 429 on /auth/login after limit and ignore spoofed X-Forwarded-For")
    void testLoginRateLimitAndAntiSpoofing() throws Exception {
        String body = "{\"identifier\":\"unknown_user\",\"password\":\"WrongPass1\"}";

        mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));

        mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));

        mockMvc.perform(post("/auth/login")
                        .header("X-Forwarded-For", "203.0.113.99")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    @DisplayName("Should return 429 on /auth/register, /translate, and /dictionary/kanji/{char}")
    void testPublicEndpointsRateLimit() throws Exception {
        String regBody = "{\"username\":\"new_u\",\"email\":\"u@gmail.com\","
                + "\"password\":\"ValidPass1\",\"displayName\":\"User\"}";
        mockMvc.perform(post("/auth/register").contentType(MediaType.APPLICATION_JSON).content(regBody))
                .andExpect(status().isConflict());
        mockMvc.perform(post("/auth/register").contentType(MediaType.APPLICATION_JSON).content(regBody))
                .andExpect(status().isConflict());
        mockMvc.perform(post("/auth/register").contentType(MediaType.APPLICATION_JSON).content(regBody))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"));

        String translateBody = "{\"text\":\"こんにちは\",\"sourceLang\":\"ja\",\"targetLang\":\"vi\"}";
        mockMvc.perform(post("/translate").contentType(MediaType.APPLICATION_JSON).content(translateBody))
                .andExpect(status().isOk());
        mockMvc.perform(post("/translate").contentType(MediaType.APPLICATION_JSON).content(translateBody))
                .andExpect(status().isOk());
        mockMvc.perform(post("/translate").contentType(MediaType.APPLICATION_JSON).content(translateBody))
                .andExpect(status().isTooManyRequests())
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(get("/dictionary/kanji/苺")).andExpect(status().isOk());
        mockMvc.perform(get("/dictionary/kanji/苺")).andExpect(status().isOk());
        mockMvc.perform(get("/dictionary/kanji/苺"))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"));
    }

    @Test
    @DisplayName("Should return 429 per-user on shadowing import/import-file and translate buckets")
    void testShadowingBucketsRateLimitPerAuthenticatedUser() throws Exception {
        User userA = User.builder()
                .id(101L)
                .username("shadow_rl_a")
                .email("shadow_a@komorebi.jp")
                .passwordHash("encoded")
                .displayName("Shadow A")
                .role(Role.USER)
                .active(true)
                .build();
        User userB = User.builder()
                .id(102L)
                .username("shadow_rl_b")
                .email("shadow_b@komorebi.jp")
                .passwordHash("encoded")
                .displayName("Shadow B")
                .role(Role.USER)
                .active(true)
                .build();
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("shadow_rl_a", "shadow_rl_a"))
                .thenReturn(Optional.of(userA));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("shadow_rl_b", "shadow_rl_b"))
                .thenReturn(Optional.of(userB));

        String tokenA = jwtService.generateAccessToken(UserPrincipal.from(userA));
        String tokenB = jwtService.generateAccessToken(UserPrincipal.from(userB));
        String importBody = "{\"youtubeUrl\":\"https://youtu.be/dQw4w9WgXcQ\"}";
        MockMultipartFile srtFile = new MockMultipartFile(
                "file", "sub.srt", "text/plain",
                "1\n00:00:00,000 --> 00:00:01,000\nこんにちは\n".getBytes(StandardCharsets.UTF_8));

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(importBody))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));

        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(srtFile)
                        .param("youtubeUrl", "https://youtu.be/dQw4w9WgXcQ")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA))
                .andExpect(status().isCreated())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(importBody))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenB)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(importBody))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "1"));

        mockMvc.perform(post("/shadowing/videos/1/translate")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "1"));
        mockMvc.perform(post("/shadowing/videos/1/translate")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));
        mockMvc.perform(post("/shadowing/videos/1/translate")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    @DisplayName("Should rate limit JLPT quiz GET and POST submit independently per user or IP")
    void testJlptQuizAndSubmitRateLimitBuckets() throws Exception {
        User userA = User.builder()
                .id(201L)
                .username("jlpt_rl_a")
                .email("jlpt_a@komorebi.jp")
                .passwordHash("encoded")
                .displayName("JLPT A")
                .role(Role.USER)
                .active(true)
                .build();
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("jlpt_rl_a", "jlpt_rl_a"))
                .thenReturn(Optional.of(userA));
        String tokenA = jwtService.generateAccessToken(UserPrincipal.from(userA));

        // Unrelated roadmap endpoint must not be rate limited
        mockMvc.perform(get("/jlpt/roadmap"))
                .andExpect(status().isOk())
                .andExpect(header().doesNotExist("X-RateLimit-Limit"));

        // Guest GET /jlpt/topics/1/quiz
        mockMvc.perform(get("/jlpt/topics/1/quiz"))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));
        mockMvc.perform(get("/jlpt/topics/1/quiz"))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));
        mockMvc.perform(get("/jlpt/topics/1/quiz"))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));

        // Authenticated user has separate bucket from guest IP
        mockMvc.perform(get("/jlpt/topics/1/quiz")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + tokenA))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "1"));

        // POST /jlpt/topics/1/quiz/submit uses independent jlpt_quiz_submit bucket
        String submitBody = "{\"answers\":[{\"questionKey\":\"V-1\",\"selectedAnswer\":\"ăn\"}]}";
        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(submitBody))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));
        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(submitBody))
                .andExpect(status().isOk())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));
        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(submitBody))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    @DisplayName("Should rate limit forgot-password and reset-password endpoints by IP")
    void testForgotAndResetPasswordRateLimitBuckets() throws Exception {
        when(userRepository.findByEmailIgnoreCase("unknown@komorebi.jp")).thenReturn(Optional.empty());

        mockMvc.perform(post("/auth/forgot-password")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\"}"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));
        mockMvc.perform(post("/auth/forgot-password/resend-otp")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\"}"))
                .andExpect(status().isNotFound())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));
        mockMvc.perform(post("/auth/forgot-password")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\"}"))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(post("/auth/forgot-password/verify-otp")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\",\"otp\":\"123456\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(header().string("X-RateLimit-Limit", "2"))
                .andExpect(header().string("X-RateLimit-Remaining", "1"));
        mockMvc.perform(post("/auth/forgot-password/reset")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\",\"resetToken\":\"tok\",\"newPassword\":\"NewPass1\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(header().string("X-RateLimit-Remaining", "0"));
        mockMvc.perform(post("/auth/forgot-password/reset")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"email\":\"unknown@komorebi.jp\",\"resetToken\":\"tok\",\"newPassword\":\"NewPass1\"}"))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }
}

