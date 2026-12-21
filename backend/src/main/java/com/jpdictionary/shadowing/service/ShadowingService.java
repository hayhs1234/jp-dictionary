package com.jpdictionary.shadowing.service;

import com.jpdictionary.shadowing.dto.AdminUpdateShadowingVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoPageDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import org.springframework.web.multipart.MultipartFile;

public interface ShadowingService {

    ShadowingVideoPageDto listVisibleVideos(
            String jlptLevel, Boolean featured, String query, int page, int size, String userIdentifier);

    ShadowingVideoDetailDto getVideoDetail(Long videoId, String userIdentifier);

    ShadowingSegmentAnalysisDto analyzeSegment(Long videoId, Long segmentId);

    ShadowingVideoDetailDto importFromYouTube(String youtubeUrl, String userIdentifier);

    ShadowingVideoDetailDto importFromSubtitleFile(
            String youtubeUrl, String title, MultipartFile file, String userIdentifier);

    TranslateVideoResponseDto translateVideo(Long videoId);

    ShadowingVideoPageDto listUserHistory(String userIdentifier, int page, int size);

    void updateHistoryPosition(Long videoId, int lastPositionMs, String userIdentifier);

    ShadowingVideoPageDto listAdminVideos(int page, int size);

    ShadowingVideoDetailDto updateAdminVideo(Long videoId, AdminUpdateShadowingVideoRequest request);

    void deleteAdminVideo(Long videoId);
}

