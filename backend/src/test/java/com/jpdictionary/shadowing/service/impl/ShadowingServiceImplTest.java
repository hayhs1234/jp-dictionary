package com.jpdictionary.shadowing.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.dto.AdminUpdateShadowingVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoPageDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.shadowing.entity.ShadowingVideo;
import com.jpdictionary.shadowing.entity.UserShadowingHistory;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.enums.ViTranslationStatus;
import com.jpdictionary.shadowing.provider.TranscriptProvider;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import com.jpdictionary.shadowing.provider.TranscriptProvider.TranscriptResult;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.shadowing.repository.VideoSegmentCountProjection;
import com.jpdictionary.shadowing.repository.VisibleHistoryRow;
import com.jpdictionary.shadowing.service.ShadowingAnalysisService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.mockito.Mockito;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.mock.web.MockMultipartFile;

import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class ShadowingServiceImplTest {

    private ShadowingVideoRepository videoRepository;
    private ShadowingSegmentRepository segmentRepository;
    private UserShadowingHistoryRepository historyRepository;
    private UserRepository userRepository;
    private TranscriptProvider transcriptProvider;
    private ShadowingTranslationHelper translationHelper;
    private ShadowingAnalysisService analysisService;
    private ShadowingServiceImpl service;

    @BeforeEach
    void setUp() {
        videoRepository = Mockito.mock(ShadowingVideoRepository.class);
        segmentRepository = Mockito.mock(ShadowingSegmentRepository.class);
        historyRepository = Mockito.mock(UserShadowingHistoryRepository.class);
        userRepository = Mockito.mock(UserRepository.class);
        transcriptProvider = Mockito.mock(TranscriptProvider.class);
        translationHelper = Mockito.mock(ShadowingTranslationHelper.class);
        analysisService = Mockito.mock(ShadowingAnalysisService.class);
        ShadowingProperties props = new ShadowingProperties();
        service = new ShadowingServiceImpl(
                videoRepository, segmentRepository, historyRepository, userRepository,
                transcriptProvider, translationHelper, analysisService, props);

        User user = User.builder().id(7L).username("learner").email("learner@test.com").build();
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner", "learner"))
                .thenReturn(Optional.of(user));
        when(historyRepository.findByUserIdAndVideoId(any(), any())).thenReturn(Optional.empty());
        when(historyRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
    }

    @Test
    void returnsCachedVideoWithoutCallingTranscriptProvider() {
        ShadowingVideo cached = ShadowingVideo.builder()
                .id(1L).youtubeVideoId("dQw4w9WgXcQ").title("Cached")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        when(videoRepository.findByYoutubeVideoId("dQw4w9WgXcQ")).thenReturn(Optional.of(cached));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(1L)).thenReturn(List.of(
                ShadowingSegment.builder().id(10L).videoId(1L).seqIndex(0)
                        .startMs(0).endMs(2000).textJa("こんにちは。").build()
        ));

        ShadowingVideoDetailDto result = service.importFromYouTube(
                "https://www.youtube.com/watch?v=dQw4w9WgXcQ", "learner");

        assertThat(result.isFromCache()).isTrue();
        assertThat(result.getSegments()).hasSize(1);
        verify(transcriptProvider, never()).fetch(any());
    }

    @Test
    void importsNewVideoWithVietnameseSubAndMarksStatus() {
        when(videoRepository.findByYoutubeVideoId("abcdefghijk")).thenReturn(Optional.empty());
        when(transcriptProvider.fetch("abcdefghijk")).thenReturn(new TranscriptResult(
                "abcdefghijk", "Kaiwa N5", "Channel", "https://thumb",
                90, TranscriptSource.YOUTUBE_MANUAL,
                List.of(new CaptionCue(0, 2000, "おはよう。")),
                List.of(new CaptionCue(0, 2000, "Chào buổi sáng."))
        ));
        when(videoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> {
            ShadowingVideo v = inv.getArgument(0);
            v.setId(99L);
            return v;
        });
        when(segmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));

        ShadowingVideoDetailDto result = service.importFromYouTube("https://youtu.be/abcdefghijk", "learner");

        assertThat(result.isFromCache()).isFalse();
        assertThat(result.getViTranslationStatus()).isEqualTo("YOUTUBE_SUB");
        assertThat(result.getSegments().get(0).getTextVi()).isEqualTo("Chào buổi sáng.");
    }

    @Test
    void importsSubtitleFileAndRejectsUnsupportedExtension() {
        MockMultipartFile badFile = new MockMultipartFile(
                "file", "bad.txt", "text/plain", "hello".getBytes(StandardCharsets.UTF_8));
        assertThatThrownBy(() -> service.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Test", badFile, "learner"))
                .isInstanceOf(BadRequestException.class);

        String srt = "1\n00:00:00,000 --> 00:00:02,000\nはじめまして。\n";
        MockMultipartFile goodFile = new MockMultipartFile(
                "file", "lesson.srt", "text/plain", srt.getBytes(StandardCharsets.UTF_8));
        when(videoRepository.findByYoutubeVideoId("abcdefghijk")).thenReturn(Optional.empty());
        when(videoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> {
            ShadowingVideo v = inv.getArgument(0);
            v.setId(12L);
            return v;
        });
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(12L)).thenReturn(List.of());
        when(segmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));

        ShadowingVideoDetailDto dto = service.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Upload Test", goodFile, "learner");

        assertThat(dto.getTranscriptSource()).isEqualTo("USER_UPLOAD");
        assertThat(dto.getSegments()).hasSize(1);
    }

    @Test
    void rejectsSubtitleFileExceedingDefaultAndCustomUploadLimits() {
        byte[] overDefault = new byte[2_097_152 + 1];
        MockMultipartFile oversizedDefault = new MockMultipartFile(
                "file", "too-big.srt", "text/plain", overDefault);
        assertThatThrownBy(() -> service.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Too Big", oversizedDefault, "learner"))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("2 MB");

        ShadowingProperties customProps = new ShadowingProperties();
        customProps.setMaxUploadBytes(1_572_864L);
        ShadowingServiceImpl customService = new ShadowingServiceImpl(
                videoRepository, segmentRepository, historyRepository, userRepository,
                transcriptProvider, translationHelper, analysisService, customProps);
        MockMultipartFile oversizedCustom = new MockMultipartFile(
                "file", "too-big-custom.srt", "text/plain", new byte[1_572_865]);
        assertThatThrownBy(() -> customService.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Too Big Custom", oversizedCustom, "learner"))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("1.5 MB");
    }

    @Test
    void acceptsSubtitleFileAtExactTwoMegabyteBoundary() {
        String cueBlock = "\n\n1\n00:00:00,000 --> 00:00:02,000\nはじめまして。\n";
        byte[] cueBytes = cueBlock.getBytes(StandardCharsets.UTF_8);
        String prefix = "NOTE ";
        int padLen = 2_097_152 - prefix.length() - cueBytes.length;
        String exactSrt = prefix + "a".repeat(padLen) + cueBlock;
        byte[] payload = exactSrt.getBytes(StandardCharsets.UTF_8);
        assertThat(payload).hasSize(2_097_152);

        MockMultipartFile boundaryFile = new MockMultipartFile(
                "file", "exact-2mb.srt", "text/plain", payload);
        when(videoRepository.findByYoutubeVideoId("abcdefghijk")).thenReturn(Optional.empty());
        when(videoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> {
            ShadowingVideo v = inv.getArgument(0);
            v.setId(15L);
            return v;
        });
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(15L)).thenReturn(List.of());
        when(segmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));

        ShadowingVideoDetailDto dto = service.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Boundary Test", boundaryFile, "learner");

        assertThat(dto.getTranscriptSource()).isEqualTo("USER_UPLOAD");
        assertThat(dto.getSegments()).hasSize(1);
    }

    @Test
    void translatesVideoAndUpdatesStatusToMachineTranslated() {
        ShadowingVideo video = ShadowingVideo.builder()
                .id(5L).youtubeVideoId("abcdefghijk").title("T")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        ShadowingSegment seg = ShadowingSegment.builder()
                .id(1L).videoId(5L).seqIndex(0).startMs(0).endMs(1000).textJa("ありがとう。").build();

        when(videoRepository.findByIdAndHiddenFalse(5L)).thenReturn(Optional.of(video));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(5L)).thenReturn(List.of(seg));
        when(translationHelper.translateMissingSegments(anyList())).thenAnswer(inv -> {
            seg.setTextVi("Cảm ơn.");
            return 1;
        });

        TranslateVideoResponseDto resp = service.translateVideo(5L);

        assertThat(resp.getTranslatedCount()).isEqualTo(1);
        assertThat(resp.getViTranslationStatus()).isEqualTo("MACHINE_TRANSLATED");
        verify(videoRepository).save(video);
    }

    @Test
    void adminUpdateAppliesJlptFeaturedAndHiddenFlags() {
        ShadowingVideo video = ShadowingVideo.builder()
                .id(3L).youtubeVideoId("abcdefghijk").title("Old")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        when(videoRepository.findById(3L)).thenReturn(Optional.of(video));
        when(videoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> inv.getArgument(0));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(3L)).thenReturn(List.of());

        AdminUpdateShadowingVideoRequest req = new AdminUpdateShadowingVideoRequest("New Title", "n4", true, true);
        ShadowingVideoDetailDto dto = service.updateAdminVideo(3L, req);

        assertThat(dto.getTitle()).isEqualTo("New Title");
        assertThat(dto.getJlptLevel()).isEqualTo("N4");
        assertThat(dto.isFeatured()).isTrue();
        assertThat(dto.isHidden()).isTrue();
    }

    @Test
    void reimportingExistingVideoPreservesSavedResumePosition() {
        ShadowingVideo cached = ShadowingVideo.builder()
                .id(1L).youtubeVideoId("dQw4w9WgXcQ").title("Cached")
                .durationSeconds(120)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        UserShadowingHistory existingHistory = UserShadowingHistory.builder()
                .id(50L).userId(7L).videoId(1L).lastPositionMs(45_000)
                .build();
        when(videoRepository.findByYoutubeVideoId("dQw4w9WgXcQ")).thenReturn(Optional.of(cached));
        when(historyRepository.findByUserIdAndVideoId(7L, 1L)).thenReturn(Optional.of(existingHistory));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(1L)).thenReturn(List.of());

        ShadowingVideoDetailDto result = service.importFromYouTube(
                "https://www.youtube.com/watch?v=dQw4w9WgXcQ", "learner");

        assertThat(result.isFromCache()).isTrue();
        assertThat(result.getLastPositionMs()).isEqualTo(45_000);
        ArgumentCaptor<UserShadowingHistory> captor = ArgumentCaptor.forClass(UserShadowingHistory.class);
        verify(historyRepository).save(captor.capture());
        assertThat(captor.getValue().getLastPositionMs()).isEqualTo(45_000);
        assertThat(captor.getValue().getLastPracticedAt()).isNotNull();
    }

    @Test
    void reimportingExistingVideoWithoutHistoryCreatesHistoryAtZero() {
        ShadowingVideo cached = ShadowingVideo.builder()
                .id(2L).youtubeVideoId("dQw4w9WgXcQ").title("Cached")
                .durationSeconds(120)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        when(videoRepository.findByYoutubeVideoId("dQw4w9WgXcQ")).thenReturn(Optional.of(cached));
        when(historyRepository.findByUserIdAndVideoId(7L, 2L)).thenReturn(Optional.empty());
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(2L)).thenReturn(List.of());

        ShadowingVideoDetailDto result = service.importFromYouTube(
                "https://www.youtube.com/watch?v=dQw4w9WgXcQ", "learner");

        assertThat(result.getLastPositionMs()).isZero();
        ArgumentCaptor<UserShadowingHistory> captor = ArgumentCaptor.forClass(UserShadowingHistory.class);
        verify(historyRepository).save(captor.capture());
        assertThat(captor.getValue().getLastPositionMs()).isZero();
    }

    @Test
    void uploadingSubtitleFileForExistingVideoResetsSavedPositionToZero() {
        ShadowingVideo existing = ShadowingVideo.builder()
                .id(12L).youtubeVideoId("abcdefghijk").title("Old Title")
                .durationSeconds(120)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        UserShadowingHistory existingHistory = UserShadowingHistory.builder()
                .id(80L).userId(7L).videoId(12L).lastPositionMs(30_000)
                .build();
        String srt = "1\n00:00:00,000 --> 00:00:02,000\nはじめまして。\n";
        MockMultipartFile file = new MockMultipartFile(
                "file", "lesson.srt", "text/plain", srt.getBytes(StandardCharsets.UTF_8));
        when(videoRepository.findByYoutubeVideoId("abcdefghijk")).thenReturn(Optional.of(existing));
        when(videoRepository.save(any(ShadowingVideo.class))).thenAnswer(inv -> inv.getArgument(0));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(12L)).thenReturn(List.of());
        when(segmentRepository.saveAll(anyList())).thenAnswer(inv -> inv.getArgument(0));
        when(historyRepository.findByUserIdAndVideoId(7L, 12L)).thenReturn(Optional.of(existingHistory));

        ShadowingVideoDetailDto dto = service.importFromSubtitleFile(
                "https://youtu.be/abcdefghijk", "Upload Test", file, "learner");

        assertThat(dto.getLastPositionMs()).isZero();
        ArgumentCaptor<UserShadowingHistory> captor = ArgumentCaptor.forClass(UserShadowingHistory.class);
        verify(historyRepository).save(captor.capture());
        assertThat(captor.getValue().getLastPositionMs()).isZero();
    }

    @Test
    void updateHistoryPositionResetsToZeroWhenNearVideoEnd() {
        ShadowingVideo shortVideo = ShadowingVideo.builder()
                .id(20L).youtubeVideoId("shortvid123").title("Short")
                .durationSeconds(60)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        ShadowingVideo longVideo = ShadowingVideo.builder()
                .id(21L).youtubeVideoId("longvid1234").title("Long")
                .durationSeconds(600)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        when(videoRepository.findByIdAndHiddenFalse(20L)).thenReturn(Optional.of(shortVideo));
        when(videoRepository.findByIdAndHiddenFalse(21L)).thenReturn(Optional.of(longVideo));

        service.updateHistoryPosition(20L, 55_500, "learner"); // <= 5s left on 60s video -> reset 0
        service.updateHistoryPosition(21L, 570_000, "learner"); // 95% on 600s video -> reset 0
        service.updateHistoryPosition(20L, 25_000, "learner"); // mid-video -> keep 25_000

        ArgumentCaptor<UserShadowingHistory> captor = ArgumentCaptor.forClass(UserShadowingHistory.class);
        verify(historyRepository, Mockito.times(3)).save(captor.capture());
        List<UserShadowingHistory> saved = captor.getAllValues();
        assertThat(saved.get(0).getLastPositionMs()).isZero();
        assertThat(saved.get(1).getLastPositionMs()).isZero();
        assertThat(saved.get(2).getLastPositionMs()).isEqualTo(25_000);
    }

    @Test
    void getVideoDetailNormalizesNearEndPositionToZero() {
        ShadowingVideo video = ShadowingVideo.builder()
                .id(30L).youtubeVideoId("detailvid12").title("Detail")
                .durationSeconds(100)
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        UserShadowingHistory history = UserShadowingHistory.builder()
                .id(90L).userId(7L).videoId(30L).lastPositionMs(96_000)
                .build();
        when(videoRepository.findByIdAndHiddenFalse(30L)).thenReturn(Optional.of(video));
        when(segmentRepository.findByVideoIdOrderBySeqIndexAsc(30L)).thenReturn(List.of());
        when(historyRepository.findByUserIdAndVideoId(7L, 30L)).thenReturn(Optional.of(history));

        ShadowingVideoDetailDto dto = service.getVideoDetail(30L, "learner");

        assertThat(dto.getLastPositionMs()).isZero();
    }

    @Test
    void listUserHistoryMapsVisibleRowsAndPreservesPageMetadata() {
        LocalDateTime newer = LocalDateTime.of(2026, 12, 26, 20, 0);
        LocalDateTime older = LocalDateTime.of(2026, 12, 26, 19, 0);
        ShadowingVideo firstVideo = ShadowingVideo.builder()
                .id(101L).youtubeVideoId("vid00000101").title("First Visible")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .hidden(false)
                .build();
        ShadowingVideo secondVideo = ShadowingVideo.builder()
                .id(102L).youtubeVideoId("vid00000102").title("Second Visible")
                .transcriptSource(TranscriptSource.YOUTUBE_AUTO)
                .viTranslationStatus(ViTranslationStatus.MACHINE_TRANSLATED)
                .hidden(false)
                .build();
        UserShadowingHistory firstHistory = UserShadowingHistory.builder()
                .id(1L).userId(7L).videoId(101L).lastPositionMs(12_000).lastPracticedAt(newer)
                .build();
        UserShadowingHistory secondHistory = UserShadowingHistory.builder()
                .id(2L).userId(7L).videoId(102L).lastPositionMs(34_000).lastPracticedAt(older)
                .build();
        Pageable pageable = PageRequest.of(0, 2);
        when(historyRepository.findVisibleHistoryByUserId(eq(7L), eq(pageable)))
                .thenReturn(new PageImpl<>(
                        List.of(
                                new VisibleHistoryRow(firstHistory, firstVideo),
                                new VisibleHistoryRow(secondHistory, secondVideo)
                        ),
                        pageable,
                        5
                ));
        when(segmentRepository.countByVideoIdIn(List.of(101L, 102L))).thenReturn(List.of(
                segmentCount(101L, 8L),
                segmentCount(102L, 15L)
        ));

        ShadowingVideoPageDto result = service.listUserHistory("learner", 0, 2);

        assertThat(result.getPage()).isZero();
        assertThat(result.getSize()).isEqualTo(2);
        assertThat(result.getTotalItems()).isEqualTo(5L);
        assertThat(result.getTotalPages()).isEqualTo(3);
        assertThat(result.getItems()).hasSize(2);
        assertThat(result.getItems().get(0).getId()).isEqualTo(101L);
        assertThat(result.getItems().get(0).getTitle()).isEqualTo("First Visible");
        assertThat(result.getItems().get(0).getLastPositionMs()).isEqualTo(12_000);
        assertThat(result.getItems().get(0).getLastPracticedAt()).isEqualTo(newer);
        assertThat(result.getItems().get(0).getSegmentCount()).isEqualTo(8L);
        assertThat(result.getItems().get(1).getId()).isEqualTo(102L);
        assertThat(result.getItems().get(1).getTitle()).isEqualTo("Second Visible");
        assertThat(result.getItems().get(1).getLastPositionMs()).isEqualTo(34_000);
        assertThat(result.getItems().get(1).getLastPracticedAt()).isEqualTo(older);
        assertThat(result.getItems().get(1).getSegmentCount()).isEqualTo(15L);
        verify(segmentRepository, Mockito.times(1)).countByVideoIdIn(List.of(101L, 102L));
        verify(videoRepository, never()).findAllById(any());
    }

    @Test
    void listUserHistoryReturnsEmptyItemsWhenPageIsOutOfRangeOrEmpty() {
        Pageable pageable = PageRequest.of(3, 2);
        when(historyRepository.findVisibleHistoryByUserId(eq(7L), eq(pageable)))
                .thenReturn(new PageImpl<>(List.of(), pageable, 3));

        ShadowingVideoPageDto result = service.listUserHistory("learner", 3, 2);

        assertThat(result.getItems()).isEmpty();
        assertThat(result.getPage()).isEqualTo(3);
        assertThat(result.getSize()).isEqualTo(2);
        assertThat(result.getTotalItems()).isEqualTo(3L);
        assertThat(result.getTotalPages()).isEqualTo(2);
        verify(segmentRepository, never()).countByVideoIdIn(any());
        verify(videoRepository, never()).findAllById(any());
    }

    @Test
    void listVisibleVideosBatchesSegmentCountsAndHistoryForAuthenticatedAndGuestUsers() {
        ShadowingVideo v1 = ShadowingVideo.builder()
                .id(101L).youtubeVideoId("vid00000101").title("V1")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        ShadowingVideo v2 = ShadowingVideo.builder()
                .id(102L).youtubeVideoId("vid00000102").title("V2")
                .transcriptSource(TranscriptSource.YOUTUBE_AUTO)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        UserShadowingHistory h1 = UserShadowingHistory.builder()
                .id(1L).userId(7L).videoId(101L).lastPositionMs(12_000)
                .lastPracticedAt(LocalDateTime.of(2026, 12, 26, 20, 0))
                .build();
        when(videoRepository.searchVisibleVideos(eq(null), eq(null), eq(null), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(v1, v2), PageRequest.of(0, 12), 2));
        when(segmentRepository.countByVideoIdIn(List.of(101L, 102L)))
                .thenReturn(List.of(segmentCount(101L, 7L)));
        when(historyRepository.findByUserIdAndVideoIdIn(7L, List.of(101L, 102L)))
                .thenReturn(List.of(h1));

        ShadowingVideoPageDto authPage = service.listVisibleVideos(null, null, null, 0, 12, "learner");
        assertThat(authPage.getItems()).hasSize(2);
        assertThat(authPage.getItems().get(0).getSegmentCount()).isEqualTo(7L);
        assertThat(authPage.getItems().get(0).getLastPositionMs()).isEqualTo(12_000);
        assertThat(authPage.getItems().get(1).getSegmentCount()).isZero();
        assertThat(authPage.getItems().get(1).getLastPositionMs()).isNull();

        verify(segmentRepository, Mockito.times(1)).countByVideoIdIn(List.of(101L, 102L));
        verify(historyRepository, Mockito.times(1)).findByUserIdAndVideoIdIn(7L, List.of(101L, 102L));
        verify(historyRepository, never()).findByUserIdAndVideoId(any(), any());

        ShadowingVideoPageDto guestPage = service.listVisibleVideos(null, null, null, 0, 12, null);
        assertThat(guestPage.getItems().get(0).getLastPositionMs()).isNull();
        verify(historyRepository, Mockito.times(1)).findByUserIdAndVideoIdIn(any(), any());
    }

    @Test
    void listAdminVideosBatchesSegmentCountsAndSkipsHistoryQueries() {
        ShadowingVideo v1 = ShadowingVideo.builder()
                .id(201L).youtubeVideoId("adm00000201").title("Admin 1")
                .transcriptSource(TranscriptSource.YOUTUBE_MANUAL)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        ShadowingVideo v2 = ShadowingVideo.builder()
                .id(202L).youtubeVideoId("adm00000202").title("Admin 2")
                .transcriptSource(TranscriptSource.USER_UPLOAD)
                .viTranslationStatus(ViTranslationStatus.NONE)
                .build();
        when(videoRepository.findAllByOrderByFeaturedDescCreatedAtDesc(any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(v1, v2), PageRequest.of(0, 20), 2));
        when(segmentRepository.countByVideoIdIn(List.of(201L, 202L)))
                .thenReturn(List.of(segmentCount(201L, 11L), segmentCount(202L, 4L)));

        ShadowingVideoPageDto page = service.listAdminVideos(0, 20);
        assertThat(page.getItems()).hasSize(2);
        assertThat(page.getItems().get(0).getSegmentCount()).isEqualTo(11L);
        assertThat(page.getItems().get(1).getSegmentCount()).isEqualTo(4L);
        verify(segmentRepository, Mockito.times(1)).countByVideoIdIn(List.of(201L, 202L));
        verify(historyRepository, never()).findByUserIdAndVideoIdIn(any(), any());
    }

    @Test
    void listVisibleAndAdminVideosSkipBatchQueriesWhenPageIsEmpty() {
        when(videoRepository.searchVisibleVideos(eq(null), eq(null), eq(null), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(), PageRequest.of(0, 12), 0));
        when(videoRepository.findAllByOrderByFeaturedDescCreatedAtDesc(any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(), PageRequest.of(0, 20), 0));

        assertThat(service.listVisibleVideos(null, null, null, 0, 12, "learner").getItems()).isEmpty();
        assertThat(service.listAdminVideos(0, 20).getItems()).isEmpty();

        verify(segmentRepository, never()).countByVideoIdIn(any());
        verify(historyRepository, never()).findByUserIdAndVideoIdIn(any(), any());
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

    @Test
    void listUserHistoryClampsNegativePageAndPageSizeBounds() {
        when(historyRepository.findVisibleHistoryByUserId(eq(7L), any(Pageable.class)))
                .thenAnswer(inv -> new PageImpl<>(List.of(), inv.getArgument(1), 0));

        service.listUserHistory("learner", -2, 0);
        service.listUserHistory("learner", 1, 999);

        ArgumentCaptor<Pageable> captor = ArgumentCaptor.forClass(Pageable.class);
        verify(historyRepository, Mockito.times(2)).findVisibleHistoryByUserId(eq(7L), captor.capture());
        List<Pageable> requested = captor.getAllValues();
        assertThat(requested.get(0).getPageNumber()).isZero();
        assertThat(requested.get(0).getPageSize()).isEqualTo(1);
        assertThat(requested.get(0).getSort().isUnsorted()).isTrue();
        assertThat(requested.get(1).getPageNumber()).isEqualTo(1);
        assertThat(requested.get(1).getPageSize()).isEqualTo(50);
        assertThat(requested.get(1).getSort().isUnsorted()).isTrue();
    }
}

