package com.jpdictionary.config;

import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.translation.service.TranslationService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false",
        "app.rate-limit.enabled=true",
        "app.rate-limit.store=memory",
        "app.rate-limit.trust-forwarded-headers=true",
        "app.rate-limit.login-ip.limit=2",
        "app.rate-limit.login-ip.window-seconds=60"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class RateLimitTrustedProxyIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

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
    }

    @Test
    @DisplayName("Trusted proxy prefers X-Real-IP over rotating spoofed X-Forwarded-For and isolates clients")
    void trustedProxyPrefersRealIpAndIsolatesClients() throws Exception {
        for (int i = 1; i <= 2; i++) {
            mockMvc.perform(post("/auth/login")
                            .with(req -> {
                                req.setRemoteAddr("172.18.0.5");
                                return req;
                            })
                            .header("X-Real-IP", "203.0.113.10")
                            .header("X-Forwarded-For", "1.2.3." + i + ", 203.0.113.10")
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(loginBody("realip_user_" + i)))
                    .andExpect(status().isUnauthorized());
        }

        mockMvc.perform(post("/auth/login")
                        .with(req -> {
                            req.setRemoteAddr("172.18.0.5");
                            return req;
                        })
                        .header("X-Real-IP", "203.0.113.10")
                        .header("X-Forwarded-For", "1.2.3.3, 203.0.113.10")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginBody("realip_user_3")))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(post("/auth/login")
                        .with(req -> {
                            req.setRemoteAddr("172.18.0.5");
                            return req;
                        })
                        .header("X-Real-IP", "203.0.113.11")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginBody("realip_other_user")))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("Trusted proxy uses rightmost X-Forwarded-For when X-Real-IP is absent")
    void trustedProxyUsesRightmostForwardedFor() throws Exception {
        for (int i = 1; i <= 2; i++) {
            mockMvc.perform(post("/auth/login")
                            .with(req -> {
                                req.setRemoteAddr("172.18.0.5");
                                return req;
                            })
                            .header("X-Forwarded-For", "1.2.3." + i + ", 203.0.113.20")
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(loginBody("xff_user_" + i)))
                    .andExpect(status().isUnauthorized());
        }

        mockMvc.perform(post("/auth/login")
                        .with(req -> {
                            req.setRemoteAddr("172.18.0.5");
                            return req;
                        })
                        .header("X-Forwarded-For", "1.2.3.3, 203.0.113.20")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginBody("xff_user_3")))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    @DisplayName("Untrusted remoteAddr cannot spoof X-Real-IP or X-Forwarded-For")
    void untrustedRemoteAddrIgnoresForwardedHeaders() throws Exception {
        for (int i = 1; i <= 2; i++) {
            mockMvc.perform(post("/auth/login")
                            .with(req -> {
                                req.setRemoteAddr("198.51.100.9");
                                return req;
                            })
                            .header("X-Real-IP", "203.0.113.5" + i)
                            .header("X-Forwarded-For", "192.0.2." + i)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(loginBody("untrusted_user_" + i)))
                    .andExpect(status().isUnauthorized());
        }

        mockMvc.perform(post("/auth/login")
                        .with(req -> {
                            req.setRemoteAddr("198.51.100.9");
                            return req;
                        })
                        .header("X-Real-IP", "203.0.113.53")
                        .header("X-Forwarded-For", "192.0.2.3")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginBody("untrusted_user_3")))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    @DisplayName("Rotating IPv6 addresses within same /64 share one rate limit bucket")
    void ipv6SameSlash64SharesRateLimitBucket() throws Exception {
        for (int i = 1; i <= 2; i++) {
            mockMvc.perform(post("/auth/login")
                            .with(req -> {
                                req.setRemoteAddr("172.18.0.5");
                                return req;
                            })
                            .header("X-Real-IP", "2001:db8:1:2::" + i)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(loginBody("ipv6_user_" + i)))
                    .andExpect(status().isUnauthorized());
        }

        mockMvc.perform(post("/auth/login")
                        .with(req -> {
                            req.setRemoteAddr("172.18.0.5");
                            return req;
                        })
                        .header("X-Real-IP", "2001:db8:1:2::3")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(loginBody("ipv6_user_3")))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"))
                .andExpect(jsonPath("$.success").value(false));
    }

    private String loginBody(String identifier) {
        return "{\"identifier\":\"" + identifier + "\",\"password\":\"WrongPass1\"}";
    }
}

