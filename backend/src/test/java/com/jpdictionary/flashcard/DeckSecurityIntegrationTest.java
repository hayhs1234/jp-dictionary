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
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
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
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class DeckSecurityIntegrationTest {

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
    private DictionaryEntry wordEntry;
    private DictionarySearchIndex wordIndex;
    private KanjiEntry kanjiEntry;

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
                .description("Lưu từ tra cứu")
                .build();

        wordEntry = DictionaryEntry.builder()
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

        kanjiEntry = KanjiEntry.builder()
                .id(45L)
                .characterText("桜")
                .strokeCount(10)
                .jlptLevel("N3")
                .hanViet("ANH (Hoa anh đào)")
                .onReadings("オウ")
                .kunReadings("さくら")
                .meaning("Hoa anh đào")
                .radicals("木")
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(primaryUser));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("second_user", "second_user"))
                .thenReturn(Optional.of(otherUser));
    }

    @Test
    @DisplayName("Unauthenticated users receive 401 on all personal deck and flashcard endpoints")
    void unauthenticatedRequestsAreRejected() throws Exception {
        mockMvc.perform(get("/decks"))
                .andExpect(status().isUnauthorized())
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(post("/decks")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"Từ vựng N5\"}"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/decks/10/flashcards")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"dictionaryEntryId\":28}"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/decks/10/flashcards"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(delete("/decks/10/flashcards/entries/28"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/decks/10/flashcards/kanji")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"kanjiEntryId\":45}"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(delete("/decks/10/flashcards/kanji/45"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(delete("/decks/10"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("Authenticated user can create deck, list decks, and save or remove flashcards")
    void authenticatedDeckAndFlashcardLifecycleWorks() throws Exception {
        String token = loginAndExtractToken("komorebi_user", "User@123");

        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "Từ vựng N2")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenReturn(primaryDeck);

        mockMvc.perform(post("/decks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                Map.of("name", "Từ vựng N2", "description", "Lưu từ tra cứu"))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.id").value(10))
                .andExpect(jsonPath("$.data.name").value("Từ vựng N2"));

        when(deckRepository.findAllByUserIdOrderByUpdatedAtDescIdDesc(1L)).thenReturn(List.of(primaryDeck));
        when(flashcardRepository.countCardsByUserId(1L)).thenReturn(List.of());
        when(flashcardRepository.findDeckIdsContainingEntry(1L, 28L)).thenReturn(List.of(10L));

        mockMvc.perform(get("/decks")
                        .param("entryId", "28")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data[0].id").value(10))
                .andExpect(jsonPath("$.data[0].containsWord").value(true));

        when(deckRepository.findById(10L)).thenReturn(Optional.of(primaryDeck));
        when(dictionaryEntryRepository.findById(28L)).thenReturn(Optional.of(wordEntry));
        when(flashcardRepository.existsByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(false);
        Flashcard savedCard = Flashcard.builder()
                .id(55L)
                .deck(primaryDeck)
                .dictionaryEntry(wordEntry)
                .intervalDays(0)
                .easeFactor(new BigDecimal("2.50"))
                .repetitions(0)
                .build();
        when(flashcardRepository.save(any(Flashcard.class))).thenReturn(savedCard);
        when(dictionarySearchIndexRepository.findById(28L)).thenReturn(Optional.of(wordIndex));

        mockMvc.perform(post("/decks/10/flashcards")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("dictionaryEntryId", 28L))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.id").value(55))
                .andExpect(jsonPath("$.data.kanji").value("木漏れ日"));

        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(savedCard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(wordIndex));

        mockMvc.perform(get("/decks/10/flashcards")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data[0].dictionaryEntryId").value(28))
                .andExpect(jsonPath("$.data[0].primaryMeaning").value("ánh nắng lọt qua kẽ lá"));

        when(flashcardRepository.findByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(Optional.of(savedCard));
        mockMvc.perform(delete("/decks/10/flashcards/entries/28")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
        verify(flashcardRepository).delete(savedCard);

        when(flashcardRepository.findDeckIdsContainingKanji(1L, 45L)).thenReturn(List.of(10L));
        mockMvc.perform(get("/decks")
                        .param("kanjiEntryId", "45")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data[0].containsKanji").value(true));

        when(kanjiEntryRepository.findById(45L)).thenReturn(Optional.of(kanjiEntry));
        when(flashcardRepository.existsByDeckIdAndKanjiEntryId(10L, 45L)).thenReturn(false);
        Flashcard savedKanjiCard = Flashcard.builder()
                .id(56L)
                .deck(primaryDeck)
                .cardType(FlashcardType.KANJI)
                .kanjiEntry(kanjiEntry)
                .intervalDays(0)
                .easeFactor(new BigDecimal("2.50"))
                .repetitions(0)
                .build();
        when(flashcardRepository.save(any(Flashcard.class))).thenReturn(savedKanjiCard);

        mockMvc.perform(post("/decks/10/flashcards/kanji")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("kanjiEntryId", 45L))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.cardType").value("KANJI"))
                .andExpect(jsonPath("$.data.kanjiEntryId").value(45))
                .andExpect(jsonPath("$.data.kanji").value("桜"))
                .andExpect(jsonPath("$.data.hanViet").value("ANH (Hoa anh đào)"));

        when(flashcardRepository.findByDeckIdAndKanjiEntryId(10L, 45L)).thenReturn(Optional.of(savedKanjiCard));
        mockMvc.perform(delete("/decks/10/flashcards/kanji/45")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));
        verify(flashcardRepository).delete(savedKanjiCard);
    }

    @Test
    @DisplayName("Validation errors return 400 and accessing another user's deck returns 403")
    void validationAndCrossUserOwnershipAreEnforced() throws Exception {
        String primaryToken = loginAndExtractToken("komorebi_user", "User@123");
        String otherToken = loginAndExtractToken("second_user", "Second@123");

        mockMvc.perform(post("/decks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + primaryToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"   \"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data.name").isNotEmpty());

        mockMvc.perform(post("/decks/10/flashcards")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + primaryToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.dictionaryEntryId").isNotEmpty());

        mockMvc.perform(post("/decks/10/flashcards/kanji")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + primaryToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.kanjiEntryId").isNotEmpty());

        when(deckRepository.findById(10L)).thenReturn(Optional.of(primaryDeck));
        mockMvc.perform(post("/decks/10/flashcards")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + otherToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"dictionaryEntryId\":28}"))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(post("/decks/10/flashcards/kanji")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + otherToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"kanjiEntryId\":45}"))
                .andExpect(status().isForbidden())
                .andExpect(jsonPath("$.success").value(false));

        mockMvc.perform(get("/decks/10/flashcards")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + otherToken))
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

