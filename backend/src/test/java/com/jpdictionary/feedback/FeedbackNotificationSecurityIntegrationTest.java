package com.jpdictionary.feedback;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.PasswordResetRepository;
import com.jpdictionary.auth.repository.PendingRegistrationRepository;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.auth.security.JwtService;
import com.jpdictionary.auth.security.UserPrincipal;
import com.jpdictionary.auth.service.OtpEmailService;
import com.jpdictionary.config.RateLimitService;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionaryFormRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.dictionary.service.DictionaryService;
import com.jpdictionary.feedback.entity.Feedback;
import com.jpdictionary.feedback.enums.FeedbackCategory;
import com.jpdictionary.feedback.enums.FeedbackStatus;
import com.jpdictionary.feedback.repository.FeedbackRepository;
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
import com.jpdictionary.notification.entity.Notification;
import com.jpdictionary.notification.enums.NotificationReferenceType;
import com.jpdictionary.notification.enums.NotificationType;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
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
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false",
        "app.rate-limit.enabled=true",
        "app.rate-limit.store=memory",
        "app.rate-limit.feedback-submit.limit=5",
        "app.rate-limit.feedback-submit.window-seconds=900"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class FeedbackNotificationSecurityIntegrationTest {

    @Autowired
    private MockMvc mockMvc;

    @Autowired
    private ObjectMapper objectMapper;

    @Autowired
    private JwtService jwtService;

    @Autowired
    private RateLimitService rateLimitService;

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

    private User alice;
    private User admin;
    private String aliceToken;
    private String adminToken;

    @BeforeEach
    void setUp() {
        alice = User.builder()
                .id(10L)
                .username("alice")
                .email("alice@example.com")
                .passwordHash("hashed")
                .displayName("Alice Nguyen")
                .role(Role.USER)
                .active(true)
                .build();
        admin = User.builder()
                .id(1L)
                .username("admin")
                .email("admin@example.com")
                .passwordHash("hashed")
                .displayName("System Admin")
                .role(Role.ADMIN)
                .active(true)
                .build();

        aliceToken = jwtService.generateAccessToken(UserPrincipal.from(alice));
        adminToken = jwtService.generateAccessToken(UserPrincipal.from(admin));

        rateLimitService.reset("feedback_submit", "user:alice");
        rateLimitService.reset("feedback_submit", "user:admin");

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("alice", "alice"))
                .thenReturn(Optional.of(alice));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("admin", "admin"))
                .thenReturn(Optional.of(admin));
        when(userRepository.findById(10L)).thenReturn(Optional.of(alice));
        when(userRepository.findById(1L)).thenReturn(Optional.of(admin));
        when(userRepository.findByRoleAndActiveTrue(Role.ADMIN)).thenReturn(List.of(admin));
    }

    @Test
    @DisplayName("Unauthenticated requests to feedback and notification endpoints return 401")
    void unauthenticatedRequests_return401() throws Exception {
        mockMvc.perform(post("/feedbacks")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/feedbacks/me")).andExpect(status().isUnauthorized());
        mockMvc.perform(get("/notifications")).andExpect(status().isUnauthorized());
        mockMvc.perform(get("/notifications/unread-count")).andExpect(status().isUnauthorized());
        mockMvc.perform(get("/admin/feedbacks")).andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("USER role cannot access admin feedback endpoints")
    void userRole_cannotAccessAdminFeedbackEndpoints() throws Exception {
        mockMvc.perform(get("/admin/feedbacks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isForbidden());

        mockMvc.perform(patch("/admin/feedbacks/1")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("status", "RESOLVED"))))
                .andExpect(status().isForbidden());

        mockMvc.perform(delete("/admin/feedbacks/1")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isForbidden());
    }

    @Test
    @DisplayName("USER can validate, create, list and read own feedback without seeing admin identity")
    void userFeedbackFlow_succeedsAndMasksAdminIdentity() throws Exception {
        mockMvc.perform(post("/feedbacks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "category", "BUG",
                                "title", "   ",
                                "content", "Chi tiết"
                        ))))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.title").exists());

        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> {
            Feedback saved = inv.getArgument(0);
            saved.setId(42L);
            saved.setCreatedAt(LocalDateTime.of(2027, 1, 2, 9, 0));
            return saved;
        });

        mockMvc.perform(post("/feedbacks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "category", "DATA_ERROR",
                                "title", "Sai cách đọc kanji",
                                "content", "Từ 日 bị sai âm đọc",
                                "pageUrl", "/search?q=日"
                        ))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.id").value(42))
                .andExpect(jsonPath("$.data.status").value("PENDING"))
                .andExpect(jsonPath("$.data.repliedBy").doesNotExist());

        verify(notificationRepository).saveAll(anyList());

        Feedback replied = Feedback.builder()
                .id(42L)
                .userId(10L)
                .category(FeedbackCategory.DATA_ERROR)
                .title("Sai cách đọc kanji")
                .content("Từ 日 bị sai âm đọc")
                .status(FeedbackStatus.RESOLVED)
                .adminReply("Đã sửa lại cách đọc.")
                .repliedBy(1L)
                .repliedAt(LocalDateTime.of(2027, 1, 2, 10, 0))
                .build();
        when(feedbackRepository.findByIdAndUserId(42L, 10L)).thenReturn(Optional.of(replied));

        mockMvc.perform(get("/feedbacks/me/42")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.repliedByLabel").value("Quản trị viên"))
                .andExpect(jsonPath("$.data.repliedBy").doesNotExist());
    }

    @Test
    @DisplayName("ADMIN can filter, reply to, and delete feedback with notifications")
    void adminFeedbackFlow_succeeds() throws Exception {
        Feedback pending = Feedback.builder()
                .id(7L)
                .userId(10L)
                .category(FeedbackCategory.BUG)
                .title("Lỗi mobile")
                .content("Menu bị tràn")
                .status(FeedbackStatus.PENDING)
                .build();
        when(feedbackRepository.findForAdmin(eq(FeedbackStatus.PENDING), eq(FeedbackCategory.BUG), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(pending)));
        when(userRepository.findAllById(any())).thenReturn(List.of(alice));
        when(feedbackRepository.countByStatus(FeedbackStatus.PENDING)).thenReturn(1L);

        mockMvc.perform(get("/admin/feedbacks")
                        .param("status", "PENDING")
                        .param("category", "BUG")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.pendingCount").value(1))
                .andExpect(jsonPath("$.data.items[0].username").value("alice"));

        when(feedbackRepository.findById(7L)).thenReturn(Optional.of(pending));
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(patch("/admin/feedbacks/7")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "adminReply", "Đã khắc phục trên bản mới."
                        ))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.status").value("RESOLVED"))
                .andExpect(jsonPath("$.data.adminReply").value("Đã khắc phục trên bản mới."));

        verify(notificationRepository).save(any(Notification.class));

        mockMvc.perform(delete("/admin/feedbacks/7")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                .andExpect(status().isOk());

        verify(notificationRepository).deleteByReference(NotificationReferenceType.FEEDBACK, 7L);
        verify(feedbackRepository).delete(pending);
    }

    @Test
    @DisplayName("USER notification endpoints return unread count, list, and mark read")
    void notificationEndpoints_succeed() throws Exception {
        Notification item = Notification.builder()
                .id(15L)
                .recipientId(10L)
                .type(NotificationType.FEEDBACK_REPLIED)
                .title("Quản trị viên đã phản hồi")
                .message("Lỗi mobile")
                .referenceType(NotificationReferenceType.FEEDBACK)
                .referenceId(7L)
                .targetUrl("/feedback?selected=7")
                .read(false)
                .build();

        when(notificationRepository.findByRecipientIdOrderByCreatedAtDescIdDesc(eq(10L), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(item)));
        when(notificationRepository.countByRecipientIdAndReadFalse(10L)).thenReturn(1L);
        when(notificationRepository.findByIdAndRecipientId(15L, 10L)).thenReturn(Optional.of(item));
        when(notificationRepository.save(any(Notification.class))).thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(get("/notifications/unread-count")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.unreadCount").value(1));

        mockMvc.perform(get("/notifications")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items[0].targetUrl").value("/feedback?selected=7"));

        mockMvc.perform(patch("/notifications/15/read")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.read").value(true));

        mockMvc.perform(patch("/notifications/read-all")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.unreadCount").value(0));
    }

    @Test
    @DisplayName("POST /feedbacks enforces 5 requests per 15 minutes rate limit")
    void createFeedback_enforcesRateLimit() throws Exception {
        when(feedbackRepository.save(any(Feedback.class))).thenAnswer(inv -> {
            Feedback f = inv.getArgument(0);
            f.setId(100L);
            return f;
        });

        String payload = objectMapper.writeValueAsString(Map.of(
                "category", "OTHER",
                "title", "Góp ý",
                "content", "Nội dung test"
        ));

        for (int i = 0; i < 5; i++) {
            mockMvc.perform(post("/feedbacks")
                            .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken)
                            .contentType(MediaType.APPLICATION_JSON)
                            .content(payload))
                    .andExpect(status().isCreated());
        }

        mockMvc.perform(post("/feedbacks")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + aliceToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(payload))
                .andExpect(status().isTooManyRequests())
                .andExpect(header().exists("Retry-After"));
    }
}
