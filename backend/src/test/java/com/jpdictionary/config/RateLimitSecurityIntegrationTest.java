package com.jpdictionary.config;

import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.UserRepository;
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
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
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

import java.util.List;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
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
        "app.rate-limit.translate.limit=2",
        "app.rate-limit.translate.window-seconds=60",
        "app.rate-limit.kanji-detail.limit=2",
        "app.rate-limit.kanji-detail.window-seconds=60"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class RateLimitSecurityIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private UserRepository userRepository;

    @MockitoBean
    private PendingRegistrationRepository pendingRegistrationRepository;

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
}

