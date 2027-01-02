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
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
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
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.isNull;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class PublicDeckSecurityIntegrationTest {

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

    private User author;
    private User learner;
    private Deck publicDeck;
    private Flashcard card;
    private DictionarySearchIndex wordIndex;

    @BeforeEach
    void setUp() {
        author = User.builder()
                .id(1L)
                .username("komorebi_author")
                .email("author@komorebi.jp")
                .passwordHash(passwordEncoder.encode("Author@123"))
                .displayName("Minh Anh")
                .role(Role.USER)
                .active(true)
                .build();

        learner = User.builder()
                .id(2L)
                .username("komorebi_learner")
                .email("learner@komorebi.jp")
                .passwordHash(passwordEncoder.encode("Learner@123"))
                .displayName("Ngọc Lan")
                .role(Role.USER)
                .active(true)
                .build();

        publicDeck = Deck.builder()
                .id(10L)
                .user(author)
                .name("Từ vựng N2")
                .description("Thiên nhiên")
                .isPublic(true)
                .cloneCount(4)
                .build();

        DictionaryEntry entry = DictionaryEntry.builder().id(28L).jlptLevel((byte) 2).build();
        card = Flashcard.builder()
                .id(77L)
                .deck(publicDeck)
                .dictionaryEntry(entry)
                .intervalDays(5)
                .easeFactor(new BigDecimal("2.50"))
                .repetitions(2)
                .build();

        wordIndex = DictionarySearchIndex.builder()
                .entryId(28L)
                .jlptLevel((byte) 2)
                .primaryForm("木漏れ日")
                .primaryReading("こもれび")
                .primaryRomaji("komorebi")
                .primaryMeaning("ánh nắng lọt qua kẽ lá")
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_author", "komorebi_author"))
                .thenReturn(Optional.of(author));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_learner", "komorebi_learner"))
                .thenReturn(Optional.of(learner));
    }

    @Test
    @DisplayName("GET /public-decks and /public-decks/{id} are accessible without authentication")
    void publicDecksAreReadableWithoutJwt() throws Exception {
        when(deckRepository.findPublicDecks(isNull(), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(publicDeck)));
        when(flashcardRepository.countCardsByDeckIds(List.of(10L)))
                .thenReturn(List.of(projection(10L, 1L)));

        mockMvc.perform(get("/public-decks"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.items[0].id").value(10))
                .andExpect(jsonPath("$.data.items[0].authorDisplayName").value("Minh Anh"))
                .andExpect(jsonPath("$.data.items[0].isOwner").value(false));

        KanjiEntry sakura = KanjiEntry.builder()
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
        Flashcard kanjiCard = Flashcard.builder()
                .id(78L)
                .deck(publicDeck)
                .cardType(FlashcardType.KANJI)
                .kanjiEntry(sakura)
                .build();

        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(card, kanjiCard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(wordIndex));

        mockMvc.perform(get("/public-decks/10"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.deck.name").value("Từ vựng N2"))
                .andExpect(jsonPath("$.data.flashcards[0].cardType").value("WORD"))
                .andExpect(jsonPath("$.data.flashcards[0].kanji").value("木漏れ日"))
                .andExpect(jsonPath("$.data.flashcards[1].cardType").value("KANJI"))
                .andExpect(jsonPath("$.data.flashcards[1].kanjiEntryId").value(45))
                .andExpect(jsonPath("$.data.flashcards[1].kanji").value("桜"));

        when(deckRepository.findPublicDeckWithAuthorById(99L)).thenReturn(Optional.empty());
        mockMvc.perform(get("/public-decks/99"))
                .andExpect(status().isNotFound());
    }

    @Test
    @DisplayName("Clone requires authentication and returns 201 private personal deck")
    void cloneRequiresAuthAndCreatesPrivateDeck() throws Exception {
        mockMvc.perform(post("/public-decks/10/clone"))
                .andExpect(status().isUnauthorized())
                .andExpect(jsonPath("$.success").value(false));

        String learnerToken = loginAndExtractToken("komorebi_learner", "Learner@123");

        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(deckRepository.existsByUserIdAndSourceDeckId(2L, 10L)).thenReturn(false);
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(card));
        when(deckRepository.existsByUserIdAndNameIgnoreCase(2L, "Từ vựng N2")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(88L);
            return saved;
        });

        mockMvc.perform(post("/public-decks/10/clone")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.id").value(88))
                .andExpect(jsonPath("$.data.isPublic").value(false))
                .andExpect(jsonPath("$.data.sourceDeckId").value(10));

        verify(flashcardRepository).saveAll(anyList());
        verify(deckRepository).incrementCloneCount(10L);
    }

    @Test
    @DisplayName("Visibility endpoint enforces owner check and non-empty rule")
    void visibilityEndpointValidatesOwnerAndCards() throws Exception {
        String authorToken = loginAndExtractToken("komorebi_author", "Author@123");
        String learnerToken = loginAndExtractToken("komorebi_learner", "Learner@123");

        Deck privateDeck = Deck.builder().id(12L).user(author).name("Riêng tư").isPublic(false).build();
        when(deckRepository.findById(12L)).thenReturn(Optional.of(privateDeck));
        when(flashcardRepository.countByDeckId(12L)).thenReturn(0L);

        mockMvc.perform(patch("/decks/12/visibility")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + authorToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"isPublic\":true}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));

        when(flashcardRepository.countByDeckId(12L)).thenReturn(3L);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(patch("/decks/12/visibility")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + authorToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"isPublic\":true}"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.isPublic").value(true));

        mockMvc.perform(patch("/decks/12/visibility")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"isPublic\":false}"))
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

    private FlashcardRepository.DeckCardCountProjection projection(Long deckId, long count) {
        return new FlashcardRepository.DeckCardCountProjection() {
            @Override
            public Long getDeckId() {
                return deckId;
            }

            @Override
            public long getCardCount() {
                return count;
            }
        };
    }
}

