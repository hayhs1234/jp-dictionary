package com.jpdictionary.shadowing;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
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
import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.shadowing.entity.ShadowingVideo;
import com.jpdictionary.shadowing.entity.UserShadowingHistory;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.enums.ViTranslationStatus;
import com.jpdictionary.shadowing.provider.TranscriptFetchException;
import com.jpdictionary.shadowing.provider.TranscriptProvider;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import com.jpdictionary.shadowing.provider.TranscriptProvider.TranscriptResult;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.feedback.repository.FeedbackRepository;
import com.jpdictionary.notification.repository.NotificationRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.shadowing.repository.VideoSegmentCountProjection;
import com.jpdictionary.shadowing.repository.VisibleHistoryRow;
import com.jpdictionary.shadowing.service.ShadowingAnalysisService;
import com.jpdictionary.shadowing.service.impl.ShadowingTranslationHelper;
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
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

import java.nio.charset.StandardCharsets;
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
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest(properties = {
        "app.search-index.sync-on-startup=false"
})
@AutoConfigureMockMvc
@ActiveProfiles("test")
class ShadowingSecurityIntegrationTest {

    private static final String SAMPLE_SRT = """
            1
            00:00:00,000 --> 00:00:02,500
            おはようございます。

            2
            00:00:02,600 --> 00:00:05,000
            今日はいい天気ですね。
            """;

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

    @MockitoBean
    private TranscriptProvider transcriptProvider;

    @MockitoBean
    private ShadowingTranslationHelper shadowingTranslationHelper;

    @MockitoBean
    private ShadowingAnalysisService shadowingAnalysisService;

    private User learner;
    private User admin;
    private ShadowingVideo publicVideo;
    private ShadowingSegment firstSegment;
    private UserShadowingHistory learnerHistory;

    @BeforeEach
    void setUp() {
        learner = User.builder()
                .id(1L)
                .username("shadow_learner")
                .email("learner@komorebi.jp")
                .passwordHash(passwordEncoder.encode("User@123"))
                .displayName("Minh Anh")
                .role(Role.USER)
                .active(true)
                .build();

        admin = User.builder()
                .id(2L)
                .username("shadow_admin")
                .email("admin@komorebi.jp")
                .passwordHash(passwordEncoder.encode("Admin@123"))
                .displayName("Quản trị viên")
                .role(Role.ADMIN)
                .active(true)
                .build();

        publicVideo = ShadowingVideo.builder()
                .id(10L)
                .youtubeVideoId("dQw4w9WgXcQ")
                .title("Hội thoại N4 hằng ngày")
                .channelName("Komorebi JP")
                .thumbnailUrl("https://i.ytimg.com/vi/dQw4w9WgXcQ/hqdefault.jpg")
                .durationSeconds(120)
                .jlptLevel("N4")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .featured(true)
                .hidden(false)
                .createdAt(LocalDateTime.of(2026, 1, 10, 8, 0))
                .build();

        firstSegment = ShadowingSegment.builder()
                .id(101L)
                .videoId(10L)
                .seqIndex(0)
                .startMs(0)
                .endMs(2500)
                .textJa("おはようございます。")
                .textVi(null)
                .build();

        learnerHistory = UserShadowingHistory.builder()
                .id(50L)
                .userId(1L)
                .videoId(10L)
                .lastPositionMs(15000)
                .lastPracticedAt(LocalDateTime.of(2026, 2, 1, 10, 0))
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("shadow_learner", "shadow_learner"))
                .thenReturn(Optional.of(learner));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner@komorebi.jp", "learner@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("shadow_admin", "shadow_admin"))
                .thenReturn(Optional.of(admin));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("admin@komorebi.jp", "admin@komorebi.jp"))
                .thenReturn(Optional.of(admin));
    }

    @Test
    @DisplayName("Public GET shadowing endpoints allow guests, attach resume position for JWT, and hide hidden videos")
    void publicGetEndpointsSupportGuestAndAuthenticatedUsers() throws Exception {
        when(shadowingVideoRepository.searchVisibleVideos(eq(true), eq("N4"), eq("Hội thoại"), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(publicVideo)));
        when(shadowingSegmentRepository.countByVideoIdIn(List.of(10L)))
                .thenReturn(List.of(segmentCount(10L, 1L)));
        when(shadowingVideoRepository.findByIdAndHiddenFalse(10L)).thenReturn(Optional.of(publicVideo));
        when(shadowingVideoRepository.findByIdAndHiddenFalse(99L)).thenReturn(Optional.empty());
        when(shadowingSegmentRepository.findByVideoIdOrderBySeqIndexAsc(10L)).thenReturn(List.of(firstSegment));
        when(shadowingSegmentRepository.findByIdAndVideoId(101L, 10L)).thenReturn(Optional.of(firstSegment));
        when(shadowingSegmentRepository.findByIdAndVideoId(999L, 10L)).thenReturn(Optional.empty());
        when(shadowingAnalysisService.analyzeSegment(101L, "おはようございます。"))
                .thenReturn(ShadowingSegmentAnalysisDto.builder()
                        .segmentId(101L)
                        .textJa("おはようございます。")
                        .tokens(List.of())
                        .keyParticles(List.of())
                        .build());

        mockMvc.perform(get("/shadowing/videos")
                        .param("jlptLevel", "n4")
                        .param("featured", "true")
                        .param("q", "Hội thoại"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.items[0].id").value(10))
                .andExpect(jsonPath("$.data.items[0].lastPositionMs").doesNotExist());

        mockMvc.perform(get("/shadowing/videos/10"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.id").value(10))
                .andExpect(jsonPath("$.data.lastPositionMs").doesNotExist())
                .andExpect(jsonPath("$.data.segments[0].textJa").value("おはようございます。"));

        mockMvc.perform(get("/shadowing/videos/99"))
                .andExpect(status().isNotFound());

        mockMvc.perform(get("/shadowing/videos/10/segments/101/analysis"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.segmentId").value(101));

        mockMvc.perform(get("/shadowing/videos/10/segments/999/analysis"))
                .andExpect(status().isNotFound());

        String learnerToken = loginAndGetToken("shadow_learner", "User@123");
        when(userShadowingHistoryRepository.findByUserIdAndVideoId(1L, 10L))
                .thenReturn(Optional.of(learnerHistory));
        when(userShadowingHistoryRepository.findByUserIdAndVideoIdIn(1L, List.of(10L)))
                .thenReturn(List.of(learnerHistory));

        mockMvc.perform(get("/shadowing/videos")
                        .param("jlptLevel", "n4")
                        .param("featured", "true")
                        .param("q", "Hội thoại")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items[0].id").value(10))
                .andExpect(jsonPath("$.data.items[0].lastPositionMs").value(15000));

        mockMvc.perform(get("/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.lastPositionMs").value(15000));
    }

    @Test
    @DisplayName("Protected shadowing and admin endpoints reject anonymous, malformed, and revoked JWTs with 401")
    void protectedEndpointsRequireValidNonRevokedJwt() throws Exception {
        mockMvc.perform(post("/shadowing/videos/import")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"youtubeUrl\":\"https://youtu.be/dQw4w9WgXcQ\"}"))
                .andExpect(status().isUnauthorized());

        MockMultipartFile subtitleFile = new MockMultipartFile(
                "file", "sample.srt", "text/plain", SAMPLE_SRT.getBytes(StandardCharsets.UTF_8));
        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(subtitleFile)
                        .param("youtubeUrl", "https://youtu.be/dQw4w9WgXcQ"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(post("/shadowing/videos/10/translate"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/shadowing/history"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(put("/shadowing/history/10")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"lastPositionMs\":5000}"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/admin/shadowing/videos"))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(patch("/admin/shadowing/videos/10")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"featured\":true}"))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(delete("/admin/shadowing/videos/10"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/shadowing/history")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer invalid.jwt.token"))
                .andExpect(status().isUnauthorized());

        String learnerToken = loginAndGetToken("shadow_learner", "User@123");
        mockMvc.perform(post("/auth/logout")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isOk());

        mockMvc.perform(get("/shadowing/history")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isUnauthorized());
    }

    @Test
    @DisplayName("Authenticated user YouTube import returns 201 for new video, 200 for cache, and maps errorCode")
    void importFromYouTubeHandlesCreatedCacheAndTranscriptFetchException() throws Exception {
        String learnerToken = loginAndGetToken("shadow_learner", "User@123");

        when(shadowingVideoRepository.findByYoutubeVideoId("dQw4w9WgXcQ")).thenReturn(Optional.of(publicVideo));
        when(userShadowingHistoryRepository.findByUserIdAndVideoId(1L, 10L))
                .thenReturn(Optional.of(learnerHistory));
        when(userShadowingHistoryRepository.save(any(UserShadowingHistory.class)))
                .thenAnswer(inv -> inv.getArgument(0));
        when(shadowingSegmentRepository.findByVideoIdOrderBySeqIndexAsc(10L)).thenReturn(List.of(firstSegment));

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                Map.of("youtubeUrl", "https://youtu.be/dQw4w9WgXcQ"))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.fromCache").value(true))
                .andExpect(jsonPath("$.data.lastPositionMs").value(15000));

        when(shadowingVideoRepository.findByYoutubeVideoId("abcDEF12345")).thenReturn(Optional.empty());
        when(transcriptProvider.fetch("abcDEF12345")).thenReturn(new TranscriptResult(
                "abcDEF12345",
                "Video mới",
                "Kênh Nhật",
                "https://i.ytimg.com/vi/abcDEF12345/hqdefault.jpg",
                90,
                TranscriptSource.YOUTUBE_MANUAL,
                List.of(new CaptionCue(0, 2000, "こんにちは。")),
                List.of()
        ));
        when(shadowingVideoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> {
            ShadowingVideo saved = inv.getArgument(0);
            saved.setId(25L);
            return saved;
        });
        when(shadowingSegmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));
        when(userShadowingHistoryRepository.findByUserIdAndVideoId(1L, 25L)).thenReturn(Optional.empty());

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                Map.of("youtubeUrl", "https://www.youtube.com/watch?v=abcDEF12345"))))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.id").value(25))
                .andExpect(jsonPath("$.data.fromCache").value(false));

        when(shadowingVideoRepository.findByYoutubeVideoId("noSub123456")).thenReturn(Optional.empty());
        when(transcriptProvider.fetch("noSub123456")).thenThrow(new TranscriptFetchException(
                "NO_SUBTITLES_AVAILABLE", "Video chưa có phụ đề tiếng Nhật.", 422));

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(
                                Map.of("youtubeUrl", "https://youtu.be/noSub123456"))))
                .andExpect(status().isUnprocessableEntity())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.data.errorCode").value("NO_SUBTITLES_AVAILABLE"));
    }

    @Test
    @DisplayName("Multipart subtitle upload returns 201 for valid SRT and 400 for empty, wrong extension, or oversized")
    void importFromSubtitleFileHandlesValidAndInvalidUploads() throws Exception {
        String learnerToken = loginAndGetToken("shadow_learner", "User@123");

        when(shadowingVideoRepository.findByYoutubeVideoId("sub12345678")).thenReturn(Optional.empty());
        when(shadowingVideoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> {
            ShadowingVideo saved = inv.getArgument(0);
            saved.setId(30L);
            return saved;
        });
        when(shadowingSegmentRepository.findByVideoIdOrderBySeqIndexAsc(30L)).thenReturn(List.of());
        when(shadowingSegmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));
        when(userShadowingHistoryRepository.findByUserIdAndVideoId(1L, 30L)).thenReturn(Optional.empty());
        when(userShadowingHistoryRepository.save(any(UserShadowingHistory.class)))
                .thenAnswer(inv -> inv.getArgument(0));

        MockMultipartFile validSrt = new MockMultipartFile(
                "file", "lesson.srt", "text/plain", SAMPLE_SRT.getBytes(StandardCharsets.UTF_8));
        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(validSrt)
                        .param("youtubeUrl", "https://youtu.be/sub12345678")
                        .param("title", "Bài tải phụ đề")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.id").value(30))
                .andExpect(jsonPath("$.data.title").value("Bài tải phụ đề"));

        MockMultipartFile emptyFile = new MockMultipartFile("file", "empty.srt", "text/plain", new byte[0]);
        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(emptyFile)
                        .param("youtubeUrl", "https://youtu.be/sub12345678")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isBadRequest());

        MockMultipartFile wrongExt = new MockMultipartFile(
                "file", "notes.txt", "text/plain", SAMPLE_SRT.getBytes(StandardCharsets.UTF_8));
        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(wrongExt)
                        .param("youtubeUrl", "https://youtu.be/sub12345678")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isBadRequest());

        MockMultipartFile oversized = new MockMultipartFile(
                "file", "huge.srt", "text/plain", new byte[2_100_000]);
        mockMvc.perform(multipart("/shadowing/videos/import-file")
                        .file(oversized)
                        .param("youtubeUrl", "https://youtu.be/sub12345678")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isBadRequest());
    }

    @Test
    @DisplayName("Authenticated learner can translate video, list history, and update history position")
    void authenticatedLearnerCanTranslateAndManageHistory() throws Exception {
        String learnerToken = loginAndGetToken("shadow_learner", "User@123");

        when(shadowingVideoRepository.findByIdAndHiddenFalse(10L)).thenReturn(Optional.of(publicVideo));
        when(shadowingSegmentRepository.findByVideoIdOrderBySeqIndexAsc(10L)).thenReturn(List.of(firstSegment));
        when(shadowingTranslationHelper.translateMissingSegments(anyList())).thenAnswer(inv -> {
            List<ShadowingSegment> segs = inv.getArgument(0);
            segs.get(0).setTextVi("Chào buổi sáng.");
            return 1;
        });
        when(shadowingSegmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));
        when(shadowingVideoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(post("/shadowing/videos/10/translate")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.translatedCount").value(1))
                .andExpect(jsonPath("$.data.viTranslationStatus").value("MACHINE_TRANSLATED"));

        when(userShadowingHistoryRepository.findVisibleHistoryByUserId(eq(1L), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(new VisibleHistoryRow(learnerHistory, publicVideo))));
        when(shadowingSegmentRepository.countByVideoIdIn(List.of(10L)))
                .thenReturn(List.of(segmentCount(10L, 1L)));

        mockMvc.perform(get("/shadowing/history")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items[0].id").value(10))
                .andExpect(jsonPath("$.data.items[0].lastPositionMs").value(15000));

        when(userShadowingHistoryRepository.findByUserIdAndVideoId(1L, 10L))
                .thenReturn(Optional.of(learnerHistory));
        when(userShadowingHistoryRepository.save(any(UserShadowingHistory.class)))
                .thenAnswer(inv -> inv.getArgument(0));

        mockMvc.perform(put("/shadowing/history/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("lastPositionMs", 22000))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        verify(userShadowingHistoryRepository).save(any(UserShadowingHistory.class));
    }

    @Test
    @DisplayName("Admin shadowing endpoints return 403 for USER role and 200/404 for ADMIN role")
    void adminEndpointsEnforceAdminRole() throws Exception {
        String learnerToken = loginAndGetToken("shadow_learner", "User@123");
        String adminToken = loginAndGetToken("shadow_admin", "Admin@123");

        mockMvc.perform(get("/admin/shadowing/videos")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isForbidden());
        mockMvc.perform(patch("/admin/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"featured\":false}"))
                .andExpect(status().isForbidden());
        mockMvc.perform(delete("/admin/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken))
                .andExpect(status().isForbidden());

        when(shadowingVideoRepository.findAllByOrderByFeaturedDescCreatedAtDesc(any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(publicVideo)));
        when(shadowingSegmentRepository.countByVideoIdIn(List.of(10L)))
                .thenReturn(List.of(segmentCount(10L, 1L)));
        when(shadowingVideoRepository.findById(10L)).thenReturn(Optional.of(publicVideo));
        when(shadowingVideoRepository.findById(999L)).thenReturn(Optional.empty());
        when(shadowingVideoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> inv.getArgument(0));
        when(shadowingSegmentRepository.findByVideoIdOrderBySeqIndexAsc(10L)).thenReturn(List.of(firstSegment));

        mockMvc.perform(get("/admin/shadowing/videos")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.items[0].id").value(10));

        mockMvc.perform(patch("/admin/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "title", "Tiêu đề đã sửa",
                                "jlptLevel", "N3",
                                "featured", false,
                                "hidden", true))))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.title").value("Tiêu đề đã sửa"))
                .andExpect(jsonPath("$.data.jlptLevel").value("N3"))
                .andExpect(jsonPath("$.data.hidden").value(true));

        mockMvc.perform(delete("/admin/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true));

        verify(shadowingAnalysisService).evictSegment(101L);
        verify(shadowingVideoRepository).delete(publicVideo);

        mockMvc.perform(delete("/admin/shadowing/videos/999")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken))
                .andExpect(status().isNotFound());
    }

    @Test
    @DisplayName("Bean validation rejects invalid import, history, and admin update payloads with 400")
    void validationRejectsInvalidShadowingPayloads() throws Exception {
        String learnerToken = loginAndGetToken("shadow_learner", "User@123");
        String adminToken = loginAndGetToken("shadow_admin", "Admin@123");

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"youtubeUrl\":\"   \"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.youtubeUrl").exists());

        mockMvc.perform(post("/shadowing/videos/import")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("youtubeUrl", "a".repeat(501)))))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.youtubeUrl").exists());

        mockMvc.perform(put("/shadowing/history/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.lastPositionMs").exists());

        mockMvc.perform(put("/shadowing/history/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + learnerToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"lastPositionMs\":-5}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.lastPositionMs").exists());

        mockMvc.perform(patch("/admin/shadowing/videos/10")
                        .header(HttpHeaders.AUTHORIZATION, "Bearer " + adminToken)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of("title", "T".repeat(256)))))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.data.title").exists());
    }

    private VideoSegmentCountProjection segmentCount(Long videoId, long count) {
        return new VideoSegmentCountProjection() {
            @Override
            public Long getVideoId() {
                return videoId;
            }

            @Override
            public long getSegmentCount() {
                return count;
            }
        };
    }

    private String loginAndGetToken(String identifier, String password) throws Exception {
        MvcResult result = mockMvc.perform(post("/auth/login")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(Map.of(
                                "identifier", identifier,
                                "password", password))))
                .andExpect(status().isOk())
                .andReturn();
        return objectMapper.readTree(result.getResponse().getContentAsString())
                .path("data")
                .path("accessToken")
                .asText();
    }
}
