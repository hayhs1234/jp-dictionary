package com.jpdictionary.flashcard;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.entity.ReviewLog;
import com.jpdictionary.flashcard.enums.FlashcardType;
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
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class FlashcardReviewSecurityIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;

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

    private User primaryUser;
    private User otherUser;
    private Deck primaryDeck;
    private Flashcard flashcard;
    private DictionarySearchIndex wordIndex;

    @BeforeEach
    void setUp() {
        primaryUser = User.builder()
                .id(1L)
                .username("komorebi_user")
                .email("user@komorebi.jp")
                .passwordHash(passwordEncoder.encode("User@123"))
                .displayName("Minh Anh")
                .role(Role.USER)
                .active(true)
                .build();

        otherUser = User.builder()
                .id(2L)
                .username("second_user")
                .email("second@komorebi.jp")
                .passwordHash(passwordEncoder.encode("Second@123"))
                .displayName("Second Learner")
                .role(Role.USER)
                .active(true)
                .build();

        primaryDeck = Deck.builder()
                .id(10L)
                .user(primaryUser)
                .name("Từ vựng N2")
                .build();

        DictionaryEntry wordEntry = DictionaryEntry.builder()
                .id(28L)
                .jlptLevel((byte) 2)
                .build();

        wordIndex = DictionarySearchIndex.builder()
                .entryId(28L)
                .jlptLevel((byte) 2)
                .primaryForm("木漏れ日")
                .primaryReading("こもれび")
                .primaryRomaji("komorebi")
                .primaryMeaning("ánh nắng lọt qua kẽ lá")
                .build();

        flashcard = Flashcard.builder()
                .id(100L)
                .deck(primaryDeck)
                .cardType(FlashcardType.WORD)
                .dictionaryEntry(wordEntry)
                .intervalDays(0)
                .repetitions(0)
                .easeFactor(new BigDecimal("2.50"))
                .nextReviewAt(null)
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(primaryUser));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("second_user", "second_user"))
                .thenReturn(Optional.of(otherUser));
    }

    @Test
    @DisplayName("Unauthenticated requests to SRS review endpoints return 401")
    void unauthenticatedReviewEndpointsReturn401() throws Exception {
        mockMvc.perform(get("/decks/review-overview"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/decks/10/review-session"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/decks/10/flashcards/100/review")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"rating\":\"GOOD\"}"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("Owner can fetch overview, review session, and submit review while non-owner gets 403")
    void authenticatedReviewFlowAndOwnershipCheck() throws Exception {
        String ownerToken = loginAndExtractToken("komorebi_user", "User@123");
        String otherToken = loginAndExtractToken("second_user", "Second@123");

        when(deckRepository.findById(10L)).thenReturn(Optional.of(primaryDeck));
        when(flashcardRepository.countCardsByUserId(1L)).thenReturn(List.of());
        when(flashcardRepository.countSrsStatsByUserId(eq(1L), any(LocalDateTime.class))).thenReturn(List.of());
        when(reviewLogRepository.countReviewedSinceByUserId(eq(1L), any(LocalDateTime.class))).thenReturn(4L);

        mockMvc.perform(get("/decks/review-overview")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + ownerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.reviewedTodayCount").value(4));

        when(flashcardRepository.findDueCardsByDeckId(eq(10L), any(LocalDateTime.class), any(Pageable.class)))
                .thenReturn(List.of());
        when(flashcardRepository.findNewCardsByDeckId(eq(10L), any(Pageable.class)))
                .thenReturn(List.of(flashcard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(wordIndex));
        when(flashcardRepository.countByDeckId(10L)).thenReturn(1L);
        when(flashcardRepository.countDueCardsByDeckId(eq(10L), any(LocalDateTime.class))).thenReturn(0L);
        when(flashcardRepository.countNewCardsByDeckId(10L)).thenReturn(1L);
        when(reviewLogRepository.countReviewedSinceByDeckId(eq(10L), any(LocalDateTime.class))).thenReturn(0L);

        mockMvc.perform(get("/decks/10/review-session")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + ownerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.deckId").value(10))
                .andExpect(jsonPath("$.data.cards[0].flashcard.kanji").value("木漏れ日"))
                .andExpect(jsonPath("$.data.cards[0].intervalPreviews.GOOD").value("1 ngày"));

        when(flashcardRepository.findByIdAndDeckId(100L, 10L)).thenReturn(Optional.of(flashcard));
        when(flashcardRepository.save(any(Flashcard.class))).thenAnswer(inv -> inv.getArgument(0));
        when(dictionarySearchIndexRepository.findById(28L)).thenReturn(Optional.of(wordIndex));

        mockMvc.perform(post("/decks/10/flashcards/100/review")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + ownerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"rating\":\"EASY\",\"responseTimeMs\":1200}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.rating").value("EASY"))
                .andExpect(jsonPath("$.data.nextIntervalDays").value(4));

        verify(reviewLogRepository).save(any(ReviewLog.class));

        mockMvc.perform(post("/decks/10/flashcards/100/review")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + ownerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"rating\":null}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(get("/decks/10/review-session")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + otherToken))
                .andExpect(status().isForbidden());

        mockMvc.perform(post("/decks/10/flashcards/100/review")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + otherToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"rating\":\"GOOD\"}"))
                .andExpect(status().isForbidden());
    }

    private String loginAndExtractToken(String identifier, String password) throws Exception {
        String body = objectMapper.writeValueAsString(
                Map.of("identifier", identifier, "password", password));
        MvcResult result = mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isOk())
                .andReturn();
        JsonNode root = objectMapper.readTree(result.getResponse().getContentAsString());
        return root.path("data").path("accessToken").asText();
    }
}

