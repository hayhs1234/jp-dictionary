package com.jpdictionary.shadowing.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.dto.AdminUpdateShadowingVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.shadowing.dto.ShadowingSegmentDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoPageDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoSummaryDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.shadowing.entity.ShadowingVideo;
import com.jpdictionary.shadowing.entity.UserShadowingHistory;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.enums.ViTranslationStatus;
import com.jpdictionary.shadowing.parser.SubtitleFileParser;
import com.jpdictionary.shadowing.parser.YouTubeUrlParser;
import com.jpdictionary.shadowing.provider.TranscriptProvider;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import com.jpdictionary.shadowing.provider.TranscriptProvider.TranscriptResult;
import com.jpdictionary.shadowing.repository.ShadowingSegmentRepository;
import com.jpdictionary.shadowing.repository.ShadowingVideoRepository;
import com.jpdictionary.shadowing.repository.UserShadowingHistoryRepository;
import com.jpdictionary.shadowing.repository.VideoSegmentCountProjection;
import com.jpdictionary.shadowing.repository.VisibleHistoryRow;
import com.jpdictionary.shadowing.service.ShadowingAnalysisService;
import com.jpdictionary.shadowing.service.ShadowingService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ShadowingServiceImpl implements ShadowingService {

    private static final Set<String> VALID_JLPT_LEVELS = Set.of("N5", "N4", "N3", "N2", "N1");
    private static final String THUMBNAIL_TEMPLATE = "https://i.ytimg.com/vi/%s/hqdefault.jpg";
    private static final int RESUME_COMPLETE_REMAINING_MS = 5_000;
    private static final int RESUME_MIN_DURATION_FOR_REMAINING_MS = 10_000;
    private static final double RESUME_COMPLETE_RATIO = 0.95;

    private final ShadowingVideoRepository videoRepository;
    private final ShadowingSegmentRepository segmentRepository;
    private final UserShadowingHistoryRepository historyRepository;
    private final UserRepository userRepository;
    private final TranscriptProvider transcriptProvider;
    private final ShadowingTranslationHelper translationHelper;
    private final ShadowingAnalysisService analysisService;
    private final ShadowingProperties properties;

    @Override
    @Transactional(readOnly = true)
    public ShadowingVideoPageDto listVisibleVideos(
            String jlptLevel, Boolean featured, String query, int page, int size, String userIdentifier) {
        String normalizedLevel = normalizeJlptFilter(jlptLevel);
        String normalizedQuery = query == null || query.isBlank() ? null : query.trim();
        Pageable pageable = PageRequest.of(Math.max(0, page), clampPageSize(size));
        Page<ShadowingVideo> videoPage = videoRepository.searchVisibleVideos(
                featured, normalizedLevel, normalizedQuery, pageable);
        List<ShadowingVideo> videos = videoPage.getContent();
        List<Long> videoIds = videos.stream().map(ShadowingVideo::getId).toList();
        Long userId = resolveOptionalUserId(userIdentifier);
        Map<Long, Long> segmentCounts = loadSegmentCounts(videoIds);
        Map<Long, UserShadowingHistory> historyByVideoId = loadHistoryMap(userId, videoIds);
        List<ShadowingVideoSummaryDto> items = videos.stream()
                .map(video -> toSummaryDto(
                        video,
                        historyByVideoId.get(video.getId()),
                        segmentCounts.getOrDefault(video.getId(), 0L)))
                .toList();
        return ShadowingVideoPageDto.builder()
                .items(items)
                .page(videoPage.getNumber())
                .size(videoPage.getSize())
                .totalItems(videoPage.getTotalElements())
                .totalPages(videoPage.getTotalPages())
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public ShadowingVideoDetailDto getVideoDetail(Long videoId, String userIdentifier) {
        ShadowingVideo video = videoRepository.findByIdAndHiddenFalse(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        List<ShadowingSegment> segments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
        Long userId = resolveOptionalUserId(userIdentifier);
        UserShadowingHistory history = findHistory(userId, video.getId());
        Integer lastPos = history != null
                ? normalizeResumePosition(history.getLastPositionMs(), video.getDurationSeconds())
                : null;
        return toDetailDto(video, segments, true, lastPos);
    }

    @Override
    @Transactional(readOnly = true)
    public ShadowingSegmentAnalysisDto analyzeSegment(Long videoId, Long segmentId) {
        videoRepository.findByIdAndHiddenFalse(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        ShadowingSegment segment = segmentRepository.findByIdAndVideoId(segmentId, videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy câu hội thoại."));
        return analysisService.analyzeSegment(segment.getId(), segment.getTextJa());
    }

    @Override
    @Transactional
    public ShadowingVideoDetailDto importFromYouTube(String youtubeUrl, String userIdentifier) {
        String youtubeVideoId = YouTubeUrlParser.extractVideoId(youtubeUrl);
        Long userId = resolveRequiredUserId(userIdentifier);

        Optional<ShadowingVideo> existing = videoRepository.findByYoutubeVideoId(youtubeVideoId);
        if (existing.isPresent()) {
            ShadowingVideo video = existing.get();
            int preservedPos = touchHistoryPreservingPosition(userId, video.getId(), video.getDurationSeconds());
            List<ShadowingSegment> segments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
            return toDetailDto(video, segments, true, preservedPos);
        }

        TranscriptResult fetched = transcriptProvider.fetch(youtubeVideoId);
        boolean hasVi = fetched.vietnameseCues() != null && !fetched.vietnameseCues().isEmpty();
        ShadowingVideo video = ShadowingVideo.builder()
                .youtubeVideoId(fetched.youtubeVideoId())
                .title(truncate(fetched.title(), 255))
                .channelName(truncateNullable(fetched.channelName(), 150))
                .thumbnailUrl(fetched.thumbnailUrl())
                .durationSeconds(fetched.durationSeconds())
                .transcriptSource(fetched.transcriptSource())
                .viTranslationStatus(hasVi ? ViTranslationStatus.YOUTUBE_SUB : ViTranslationStatus.NONE)
                .featured(false)
                .hidden(false)
                .createdBy(userId)
                .build();
        video = videoRepository.save(video);

        List<ShadowingSegment> segments = buildSegments(video.getId(), fetched.japaneseCues(),
                fetched.vietnameseCues());
        segments = segmentRepository.saveAll(segments);
        upsertHistory(userId, video.getId(), 0);
        return toDetailDto(video, segments, false, 0);
    }

    @Override
    @Transactional
    public ShadowingVideoDetailDto importFromSubtitleFile(
            String youtubeUrl, String title, MultipartFile file, String userIdentifier) {
        String youtubeVideoId = YouTubeUrlParser.extractVideoId(youtubeUrl);
        Long userId = resolveRequiredUserId(userIdentifier);
        String content = readSubtitleFile(file);
        List<CaptionCue> cues = SubtitleFileParser.parse(content, properties.getMaxSegments());

        int maxEndSeconds = cues.get(cues.size() - 1).endMs() / 1000;
        if (maxEndSeconds > properties.getMaxDurationSeconds()) {
            throw new BadRequestException(
                    "Phụ đề vượt quá giới hạn " + (properties.getMaxDurationSeconds() / 60) + " phút.");
        }

        ShadowingVideo video = videoRepository.findByYoutubeVideoId(youtubeVideoId)
                .orElseGet(() -> ShadowingVideo.builder()
                        .youtubeVideoId(youtubeVideoId)
                        .thumbnailUrl(String.format(THUMBNAIL_TEMPLATE, youtubeVideoId))
                        .featured(false)
                        .hidden(false)
                        .createdBy(userId)
                        .build());

        String resolvedTitle = resolveUploadedTitle(title, video.getTitle(), youtubeVideoId);
        video.setTitle(truncate(resolvedTitle, 255));
        video.setDurationSeconds(Math.max(video.getDurationSeconds(), maxEndSeconds));
        video.setTranscriptSource(TranscriptSource.USER_UPLOAD);
        video.setViTranslationStatus(ViTranslationStatus.NONE);
        video.setHidden(false);
        video = videoRepository.save(video);

        List<ShadowingSegment> oldSegments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
        oldSegments.forEach(seg -> analysisService.evictSegment(seg.getId()));
        segmentRepository.deleteByVideoId(video.getId());
        segmentRepository.flush();

        List<ShadowingSegment> newSegments = segmentRepository.saveAll(
                buildSegments(video.getId(), cues, List.of()));
        upsertHistory(userId, video.getId(), 0);
        return toDetailDto(video, newSegments, false, 0);
    }

    @Override
    @Transactional
    public TranslateVideoResponseDto translateVideo(Long videoId) {
        ShadowingVideo video = videoRepository.findByIdAndHiddenFalse(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        List<ShadowingSegment> segments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
        int translatedCount = translationHelper.translateMissingSegments(segments);
        if (translatedCount > 0) {
            segmentRepository.saveAll(segments);
            if (video.getViTranslationStatus() == ViTranslationStatus.NONE) {
                video.setViTranslationStatus(ViTranslationStatus.MACHINE_TRANSLATED);
                videoRepository.save(video);
            }
        }
        return TranslateVideoResponseDto.builder()
                .videoId(video.getId())
                .viTranslationStatus(video.getViTranslationStatus().name())
                .translatedCount(translatedCount)
                .segments(segments.stream().map(this::toSegmentDto).toList())
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public ShadowingVideoPageDto listUserHistory(String userIdentifier, int page, int size) {
        Long userId = resolveRequiredUserId(userIdentifier);
        Pageable pageable = PageRequest.of(Math.max(0, page), clampPageSize(size));
        Page<VisibleHistoryRow> historyPage =
                historyRepository.findVisibleHistoryByUserId(userId, pageable);
        List<VisibleHistoryRow> rows = historyPage.getContent();
        List<Long> videoIds = rows.stream().map(row -> row.video().getId()).toList();
        Map<Long, Long> segmentCounts = loadSegmentCounts(videoIds);
        List<ShadowingVideoSummaryDto> items = rows.stream()
                .map(row -> toSummaryDto(
                        row.video(),
                        row.history(),
                        segmentCounts.getOrDefault(row.video().getId(), 0L)))
                .toList();
        return ShadowingVideoPageDto.builder()
                .items(items)
                .page(historyPage.getNumber())
                .size(historyPage.getSize())
                .totalItems(historyPage.getTotalElements())
                .totalPages(historyPage.getTotalPages())
                .build();
    }

    @Override
    @Transactional
    public void updateHistoryPosition(Long videoId, int lastPositionMs, String userIdentifier) {
        Long userId = resolveRequiredUserId(userIdentifier);
        ShadowingVideo video = videoRepository.findByIdAndHiddenFalse(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        upsertHistory(userId, videoId, normalizeResumePosition(lastPositionMs, video.getDurationSeconds()));
    }

    @Override
    @Transactional(readOnly = true)
    public ShadowingVideoPageDto listAdminVideos(int page, int size) {
        Pageable pageable = PageRequest.of(Math.max(0, page), clampPageSize(size));
        Page<ShadowingVideo> videoPage = videoRepository.findAllByOrderByFeaturedDescCreatedAtDesc(pageable);
        List<ShadowingVideo> videos = videoPage.getContent();
        List<Long> videoIds = videos.stream().map(ShadowingVideo::getId).toList();
        Map<Long, Long> segmentCounts = loadSegmentCounts(videoIds);
        List<ShadowingVideoSummaryDto> items = videos.stream()
                .map(video -> toSummaryDto(video, null, segmentCounts.getOrDefault(video.getId(), 0L)))
                .toList();
        return ShadowingVideoPageDto.builder()
                .items(items)
                .page(videoPage.getNumber())
                .size(videoPage.getSize())
                .totalItems(videoPage.getTotalElements())
                .totalPages(videoPage.getTotalPages())
                .build();
    }

    @Override
    @Transactional
    public ShadowingVideoDetailDto updateAdminVideo(Long videoId, AdminUpdateShadowingVideoRequest request) {
        ShadowingVideo video = videoRepository.findById(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        applyAdminUpdates(video, request);
        video = videoRepository.save(video);
        List<ShadowingSegment> segments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
        return toDetailDto(video, segments, true, null);
    }

    @Override
    @Transactional
    public void deleteAdminVideo(Long videoId) {
        ShadowingVideo video = videoRepository.findById(videoId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bài giảng video."));
        List<ShadowingSegment> segments = segmentRepository.findByVideoIdOrderBySeqIndexAsc(video.getId());
        segments.forEach(seg -> analysisService.evictSegment(seg.getId()));
        videoRepository.delete(video);
    }

    private void applyAdminUpdates(ShadowingVideo video, AdminUpdateShadowingVideoRequest request) {
        if (request.getTitle() != null && !request.getTitle().isBlank()) {
            video.setTitle(truncate(request.getTitle().trim(), 255));
        }
        if (request.getJlptLevel() != null) {
            String trimmed = request.getJlptLevel().trim();
            video.setJlptLevel(trimmed.isEmpty() ? null : normalizeJlptFilter(trimmed));
        }
        if (request.getFeatured() != null) {
            video.setFeatured(request.getFeatured());
        }
        if (request.getHidden() != null) {
            video.setHidden(request.getHidden());
        }
    }

    private List<ShadowingSegment> buildSegments(
            Long videoId, List<CaptionCue> jaCues, List<CaptionCue> viCues) {
        List<ShadowingSegment> segments = new ArrayList<>(jaCues.size());
        for (int i = 0; i < jaCues.size(); i++) {
            CaptionCue ja = jaCues.get(i);
            String viText = findOverlappingViText(ja, viCues);
            segments.add(ShadowingSegment.builder()
                    .videoId(videoId)
                    .seqIndex(i)
                    .startMs(ja.startMs())
                    .endMs(ja.endMs())
                    .textJa(ja.text())
                    .textVi(viText)
                    .build());
        }
        return segments;
    }

    private String findOverlappingViText(CaptionCue jaCue, List<CaptionCue> viCues) {
        if (viCues == null || viCues.isEmpty()) {
            return null;
        }
        StringBuilder sb = new StringBuilder();
        for (CaptionCue vi : viCues) {
            int overlapStart = Math.max(jaCue.startMs(), vi.startMs());
            int overlapEnd = Math.min(jaCue.endMs(), vi.endMs());
            if (overlapEnd - overlapStart >= 250) {
                if (!sb.isEmpty()) {
                    sb.append(' ');
                }
                sb.append(vi.text().trim());
            }
        }
        return sb.isEmpty() ? null : sb.toString();
    }

    private String readSubtitleFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            throw new BadRequestException("Vui lòng chọn file phụ đề .srt hoặc .vtt.");
        }
        if (file.getSize() > properties.getMaxUploadBytes()) {
            throw new BadRequestException(
                    "File phụ đề vượt quá giới hạn " + formatUploadLimit(properties.getMaxUploadBytes()) + ".");
        }
        String name = file.getOriginalFilename() == null
                ? ""
                : file.getOriginalFilename().toLowerCase(Locale.ROOT);
        if (!name.endsWith(".srt") && !name.endsWith(".vtt")) {
            throw new BadRequestException("Chỉ hỗ trợ file phụ đề định dạng .srt hoặc .vtt.");
        }
        try {
            return new String(file.getBytes(), StandardCharsets.UTF_8);
        } catch (IOException ex) {
            throw new BadRequestException("Không đọc được nội dung file phụ đề.");
        }
    }

    private String formatUploadLimit(long maxBytes) {
        long bytesPerMb = 1_048_576L;
        if (maxBytes >= bytesPerMb && maxBytes % bytesPerMb == 0) {
            return (maxBytes / bytesPerMb) + " MB";
        }
        if (maxBytes >= bytesPerMb) {
            return String.format(Locale.ROOT, "%.1f MB", maxBytes / (double) bytesPerMb);
        }
        return maxBytes + " bytes";
    }

    private String resolveUploadedTitle(String requestTitle, String existingTitle, String youtubeVideoId) {
        if (requestTitle != null && !requestTitle.isBlank()) {
            return requestTitle.trim();
        }
        if (existingTitle != null && !existingTitle.isBlank()) {
            return existingTitle.trim();
        }
        return "YouTube " + youtubeVideoId;
    }

    private void upsertHistory(Long userId, Long videoId, int lastPositionMs) {
        UserShadowingHistory history = historyRepository.findByUserIdAndVideoId(userId, videoId)
                .orElseGet(() -> UserShadowingHistory.builder()
                        .userId(userId)
                        .videoId(videoId)
                        .build());
        history.setLastPositionMs(lastPositionMs);
        history.setLastPracticedAt(LocalDateTime.now());
        historyRepository.save(history);
    }

    private int touchHistoryPreservingPosition(Long userId, Long videoId, int durationSeconds) {
        UserShadowingHistory history = historyRepository.findByUserIdAndVideoId(userId, videoId)
                .orElseGet(() -> UserShadowingHistory.builder()
                        .userId(userId)
                        .videoId(videoId)
                        .lastPositionMs(0)
                        .build());
        int preserved = normalizeResumePosition(history.getLastPositionMs(), durationSeconds);
        history.setLastPositionMs(preserved);
        history.setLastPracticedAt(LocalDateTime.now());
        historyRepository.save(history);
        return preserved;
    }

    private int normalizeResumePosition(int rawPositionMs, int durationSeconds) {
        int clamped = Math.max(0, rawPositionMs);
        return isNearVideoEnd(clamped, durationSeconds) ? 0 : clamped;
    }

    private boolean isNearVideoEnd(int positionMs, int durationSeconds) {
        if (durationSeconds <= 0) {
            return false;
        }
        long durationMs = durationSeconds * 1000L;
        return positionMs >= durationMs * RESUME_COMPLETE_RATIO
                || (durationMs > RESUME_MIN_DURATION_FOR_REMAINING_MS
                && durationMs - positionMs <= RESUME_COMPLETE_REMAINING_MS);
    }

    private Map<Long, Long> loadSegmentCounts(List<Long> videoIds) {
        if (videoIds.isEmpty()) {
            return Map.of();
        }
        return segmentRepository.countByVideoIdIn(videoIds).stream()
                .collect(Collectors.toMap(
                        VideoSegmentCountProjection::getVideoId,
                        VideoSegmentCountProjection::getSegmentCount,
                        Long::sum));
    }

    private Map<Long, UserShadowingHistory> loadHistoryMap(Long userId, List<Long> videoIds) {
        if (userId == null || videoIds.isEmpty()) {
            return Map.of();
        }
        return historyRepository.findByUserIdAndVideoIdIn(userId, videoIds).stream()
                .collect(Collectors.toMap(
                        UserShadowingHistory::getVideoId,
                        history -> history,
                        (first, second) -> first));
    }

    private UserShadowingHistory findHistory(Long userId, Long videoId) {
        if (userId == null) {
            return null;
        }
        return historyRepository.findByUserIdAndVideoId(userId, videoId).orElse(null);
    }

    private Long resolveOptionalUserId(String identifier) {
        if (identifier == null || identifier.isBlank()) {
            return null;
        }
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(identifier, identifier)
                .map(User::getId)
                .orElse(null);
    }

    private Long resolveRequiredUserId(String identifier) {
        if (identifier == null || identifier.isBlank()) {
            throw new BadRequestException("Vui lòng đăng nhập để thực hiện thao tác này.");
        }
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(identifier, identifier)
                .map(User::getId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy thông tin người dùng."));
    }

    private String normalizeJlptFilter(String raw) {
        if (raw == null || raw.isBlank()) {
            return null;
        }
        String normalized = raw.trim().toUpperCase(Locale.ROOT);
        if (!VALID_JLPT_LEVELS.contains(normalized)) {
            throw new BadRequestException("Cấp độ JLPT không hợp lệ (N5–N1).");
        }
        return normalized;
    }

    private int clampPageSize(int size) {
        return Math.min(Math.max(1, size), 50);
    }

    private ShadowingVideoSummaryDto toSummaryDto(
            ShadowingVideo video, UserShadowingHistory history, long segmentCount) {
        return ShadowingVideoSummaryDto.builder()
                .id(video.getId())
                .youtubeVideoId(video.getYoutubeVideoId())
                .title(video.getTitle())
                .channelName(video.getChannelName())
                .thumbnailUrl(video.getThumbnailUrl())
                .durationSeconds(video.getDurationSeconds())
                .jlptLevel(video.getJlptLevel())
                .transcriptSource(video.getTranscriptSource().name())
                .viTranslationStatus(video.getViTranslationStatus().name())
                .featured(video.isFeatured())
                .hidden(video.isHidden())
                .segmentCount(segmentCount)
                .lastPositionMs(history != null ? history.getLastPositionMs() : null)
                .lastPracticedAt(history != null ? history.getLastPracticedAt() : null)
                .createdAt(video.getCreatedAt())
                .build();
    }

    private ShadowingVideoDetailDto toDetailDto(
            ShadowingVideo video, List<ShadowingSegment> segments, boolean fromCache, Integer lastPositionMs) {
        return ShadowingVideoDetailDto.builder()
                .id(video.getId())
                .youtubeVideoId(video.getYoutubeVideoId())
                .title(video.getTitle())
                .channelName(video.getChannelName())
                .thumbnailUrl(video.getThumbnailUrl())
                .durationSeconds(video.getDurationSeconds())
                .jlptLevel(video.getJlptLevel())
                .transcriptSource(video.getTranscriptSource().name())
                .viTranslationStatus(video.getViTranslationStatus().name())
                .featured(video.isFeatured())
                .hidden(video.isHidden())
                .fromCache(fromCache)
                .lastPositionMs(lastPositionMs)
                .segments(segments.stream().map(this::toSegmentDto).toList())
                .build();
    }

    private ShadowingSegmentDto toSegmentDto(ShadowingSegment segment) {
        return ShadowingSegmentDto.builder()
                .id(segment.getId())
                .seqIndex(segment.getSeqIndex())
                .startMs(segment.getStartMs())
                .endMs(segment.getEndMs())
                .textJa(segment.getTextJa())
                .textVi(segment.getTextVi())
                .build();
    }

    private String truncate(String value, int maxLen) {
        return value.length() <= maxLen ? value : value.substring(0, maxLen);
    }

    private String truncateNullable(String value, int maxLen) {
        if (value == null || value.isBlank()) {
            return null;
        }
        String trimmed = value.trim();
        return truncate(trimmed, maxLen);
    }
}

