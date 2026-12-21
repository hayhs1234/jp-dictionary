package com.jpdictionary.shadowing.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.dto.AdminUpdateShadowingVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.shadowing.entity.ShadowingVideo;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.enums.ViTranslationStatus;
import com.jpdictionary.shadowing.provider.TranscriptProvider;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import com.jpdictionary.shadowing.provider.TranscriptProvider.TranscriptResult;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.shadowing.service.ShadowingAnalysisService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import org.springframework.mock.web.MockMultipartFile;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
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
}

