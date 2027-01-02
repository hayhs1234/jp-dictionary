package com.jpdictionary.jlpt;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import com.jpdictionary.jlpt.entity.UserJlptItemProgress;
import com.jpdictionary.jlpt.enums.JlptProgressStatus;
import com.jpdictionary.jlpt.enums.JlptSkillType;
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

import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class JlptRoadmapSecurityIntegrationTest {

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

    private User learner;
    private JlptTopic vocabTopic;
    private DictionaryEntry wordEntry;

    @BeforeEach
    void setUp() {
        learner = User.builder()
                .id(1L)
                .username("komorebi_user")
                .email("user@komorebi.jp")
                .passwordHash(passwordEncoder.encode("User@123"))
                .displayName("Minh Anh")
                .role(Role.USER)
                .active(true)
                .build();

        vocabTopic = JlptTopic.builder()
                .id(1L)
                .code("N5_VOCAB_01")
                .jlptLevel("N5")
                .skillType(JlptSkillType.VOCAB)
                .title("Chào hỏi & Giao tiếp cơ bản")
                .description("Từ vựng giao tiếp hằng ngày")
                .displayOrder(1)
                .estimatedMinutes(15)
                .published(true)
                .build();

        wordEntry = DictionaryEntry.builder().id(1001L).jlptLevel((byte) 5).build();
        wordEntry.setForms(List.of(
                DictionaryForm.builder().entry(wordEntry).writtenForm("はい").isPrimary(true).displayOrder(1).build()
        ));
        wordEntry.setReadings(List.of(
                DictionaryReading.builder()
                        .entry(wordEntry).reading("はい").romaji("hai").isPrimary(true).displayOrder(1).build()
        ));
        DictionarySense sense = DictionarySense.builder().entry(wordEntry).senseOrder(1).partOfSpeech("exp").build();
        sense.setGlosses(List.of(
                SenseGloss.builder().sense(sense).languageCode("vi").meaning("vâng, dạ").displayOrder(1).build()
        ));
        wordEntry.setSenses(List.of(sense));

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(learner));
    }

    @Test
    @DisplayName("Public JLPT endpoints should allow anonymous reads and quiz submission")
    void publicJlptEndpointsShouldPermitGuests() throws Exception {
        when(jlptTopicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc())
                .thenReturn(List.of(vocabTopic));
        when(jlptTopicRepository.findByIdAndPublishedTrue(1L))
                .thenReturn(Optional.of(vocabTopic));
        when(jlptTopicVocabItemRepository.findAllWithEntryByTopicId(1L))
                .thenReturn(List.of(
                        JlptTopicVocabItem.builder()
                                .id(10L)
                                .topic(vocabTopic)
                                .dictionaryEntry(wordEntry)
                                .coreMeaningVi("vâng, dạ")
                                .displayOrder(1)
                                .build()
                ));

        mockMvc.perform(get("/jlpt/roadmap"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data[0].level").value("N5"));

        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "answers", List.of(Map.of(
                                        "questionKey", "V-1001",
                                        "selectedAnswer", "vâng, dạ"
                                ))
                        ))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.score").value(1))
                .andExpect(jsonPath("$.data.passed").value(true))
                .andExpect(jsonPath("$.data.persisted").value(false));
    }

    @Test
    @DisplayName("Protected JLPT progress and flashcard sync endpoints should reject anonymous users")
    void protectedJlptEndpointsShouldRequireAuthentication() throws Exception {
        mockMvc.perform(put("/jlpt/progress/items")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "itemType", "VOCAB",
                                "itemId", 1001,
                                "status", "LEARNED"
                        ))))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/jlpt/topics/1/flashcard-deck")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("Authenticated learner should update progress and sync topic to flashcard deck")
    void authenticatedLearnerCanUpdateProgressAndSyncDeck() throws Exception {
        String token = loginAndGetToken("user@komorebi.jp", "User@123");

        when(jlptTopicVocabItemRepository.existsByDictionaryEntryId(1001L)).thenReturn(true);
        when(userJlptItemProgressRepository.findByUserIdAndItemTypeAndItemId(1L, JlptSkillType.VOCAB, 1001L))
                .thenReturn(Optional.empty());
        when(userJlptItemProgressRepository.save(any(UserJlptItemProgress.class)))
                .thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(put("/jlpt/progress/items")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "itemType", "VOCAB",
                                "itemId", 1001,
                                "status", JlptProgressStatus.LEARNED.name()
                        ))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.learned").value(true));

        when(jlptTopicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(jlptTopicVocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder()
                        .id(10L)
                        .topic(vocabTopic)
                        .dictionaryEntry(wordEntry)
                        .displayOrder(1)
                        .build()
        ));
        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "JLPT N5 • Chào hỏi & Giao tiếp cơ bản"))
                .thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(55L);
            return saved;
        });
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(55L)).thenReturn(List.of());

        mockMvc.perform(post("/jlpt/topics/1/flashcard-deck")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.deckId").value(55))
                .andExpect(jsonPath("$.data.addedCount").value(1));

        JlptTopic kanjiTopic = JlptTopic.builder()
                .id(11L)
                .code("N5_KANJI_01")
                .jlptLevel("N5")
                .skillType(JlptSkillType.KANJI)
                .title("Thời gian & Lịch")
                .published(true)
                .build();
        KanjiEntry kanjiSun = KanjiEntry.builder()
                .id(2L)
                .characterText("日")
                .strokeCount(4)
                .jlptLevel("N5")
                .hanViet("NHẬT")
                .meaning("Mặt trời")
                .build();
        when(jlptTopicRepository.findByIdAndPublishedTrue(11L)).thenReturn(Optional.of(kanjiTopic));
        when(jlptTopicKanjiItemRepository.findAllWithKanjiByTopicId(11L)).thenReturn(List.of(
                JlptTopicKanjiItem.builder().id(20L).topic(kanjiTopic).kanjiEntry(kanjiSun).displayOrder(1).build()
        ));
        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "JLPT N5 • Thời gian & Lịch")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(56L);
            return saved;
        });
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(56L)).thenReturn(List.of());

        mockMvc.perform(post("/jlpt/topics/11/flashcard-deck")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.deckId").value(56))
                .andExpect(jsonPath("$.data.addedCount").value(1));
    }

    @Test
    @DisplayName("Should reject oversized quiz payloads and invalid or nonexistent JLPT itemId values")
    void shouldRejectOversizedQuizPayloadAndInvalidProgressItem() throws Exception {
        List<Map<String, String>> oversizedAnswers = java.util.stream.IntStream.rangeClosed(1, 51)
                .mapToObj(idx -> Map.of("questionKey", "V-" + idx, "selectedAnswer", "test"))
                .toList();
        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("answers", oversizedAnswers))))
                .andExpect(status().isBadRequest());

        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "answers", List.of(Map.of(
                                        "questionKey", "Q".repeat(101),
                                        "selectedAnswer", "ok"
                                ))
                        ))))
                .andExpect(status().isBadRequest());

        mockMvc.perform(post("/jlpt/topics/1/quiz/submit")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "answers", List.of(Map.of(
                                        "questionKey", "V-1",
                                        "selectedAnswer", "A".repeat(501)
                                ))
                        ))))
                .andExpect(status().isBadRequest());

        String token = loginAndGetToken("user@komorebi.jp", "User@123");

        mockMvc.perform(put("/jlpt/progress/items")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "itemType", "VOCAB",
                                "itemId", 0,
                                "status", "LEARNED"
                        ))))
                .andExpect(status().isBadRequest());

        when(jlptTopicVocabItemRepository.existsByDictionaryEntryId(999999L)).thenReturn(false);
        mockMvc.perform(put("/jlpt/progress/items")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "itemType", "VOCAB",
                                "itemId", 999999L,
                                "status", "LEARNED"
                        ))))
                .andExpect(status().isNotFound());
    }

    private String loginAndGetToken(String identifier, String password) throws Exception {
        MvcResult result = mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "identifier", identifier,
                                "password", password
                        ))))
                .andExpect(status().isOk())
                .andReturn();
        return objectMapper.readTree(result.getResponse().getContentAsString())
                .path("data")
                .path("accessToken")
                .asText();
    }
}

