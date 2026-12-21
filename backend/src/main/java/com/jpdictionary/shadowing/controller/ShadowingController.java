package com.jpdictionary.shadowing.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.shadowing.dto.ImportYouTubeVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingSegmentAnalysisDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoPageDto;
import com.jpdictionary.shadowing.dto.TranslateVideoResponseDto;
import com.jpdictionary.shadowing.dto.UpdateShadowingHistoryRequest;
import com.jpdictionary.shadowing.service.ShadowingService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/shadowing")
@RequiredArgsConstructor
public class ShadowingController {

    private final ShadowingService shadowingService;

    @GetMapping("/videos")
    public ResponseEntity<ApiResponse<ShadowingVideoPageDto>> listVideos(
            @RequestParam(name = "jlptLevel", required = false) String jlptLevel,
            @RequestParam(name = "featured", required = false) Boolean featured,
            @RequestParam(name = "q", required = false) String query,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "12") int size,
            Authentication authentication
    ) {
        String identifier = extractIdentifier(authentication);
        return ResponseEntity.ok(ApiResponse.success(
                shadowingService.listVisibleVideos(jlptLevel, featured, query, page, size, identifier)));
    }

    @GetMapping("/videos/{videoId}")
    public ResponseEntity<ApiResponse<ShadowingVideoDetailDto>> getVideoDetail(
            @PathVariable("videoId") Long videoId,
            Authentication authentication
    ) {
        String identifier = extractIdentifier(authentication);
        return ResponseEntity.ok(ApiResponse.success(
                shadowingService.getVideoDetail(videoId, identifier)));
    }

    @GetMapping("/videos/{videoId}/segments/{segmentId}/analysis")
    public ResponseEntity<ApiResponse<ShadowingSegmentAnalysisDto>> analyzeSegment(
            @PathVariable("videoId") Long videoId,
            @PathVariable("segmentId") Long segmentId
    ) {
        return ResponseEntity.ok(ApiResponse.success(
                shadowingService.analyzeSegment(videoId, segmentId)));
    }

    @PostMapping("/videos/import")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<ShadowingVideoDetailDto>> importFromYouTube(
            @Valid @RequestBody ImportYouTubeVideoRequest request,
            Authentication authentication
    ) {
        ShadowingVideoDetailDto detail = shadowingService.importFromYouTube(
                request.getYoutubeUrl(), authentication.getName());
        HttpStatus status = detail.isFromCache() ? HttpStatus.OK : HttpStatus.CREATED;
        return ResponseEntity.status(status).body(ApiResponse.success(detail));
    }

    @PostMapping(value = "/videos/import-file", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<ShadowingVideoDetailDto>> importFromSubtitleFile(
            @RequestParam("youtubeUrl") String youtubeUrl,
            @RequestParam(value = "title", required = false) String title,
            @RequestParam("file") MultipartFile file,
            Authentication authentication
    ) {
        ShadowingVideoDetailDto detail = shadowingService.importFromSubtitleFile(
                youtubeUrl, title, file, authentication.getName());
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đã tải phụ đề thành công.", detail));
    }

    @PostMapping("/videos/{videoId}/translate")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<TranslateVideoResponseDto>> translateVideo(
            @PathVariable("videoId") Long videoId
    ) {
        return ResponseEntity.ok(ApiResponse.success(shadowingService.translateVideo(videoId)));
    }

    @GetMapping("/history")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<ShadowingVideoPageDto>> listHistory(
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "12") int size,
            Authentication authentication
    ) {
        return ResponseEntity.ok(ApiResponse.success(
                shadowingService.listUserHistory(authentication.getName(), page, size)));
    }

    @PutMapping("/history/{videoId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<Void>> updateHistory(
            @PathVariable("videoId") Long videoId,
            @Valid @RequestBody UpdateShadowingHistoryRequest request,
            Authentication authentication
    ) {
        shadowingService.updateHistoryPosition(
                videoId, request.getLastPositionMs(), authentication.getName());
        return ResponseEntity.ok(ApiResponse.success("Đã lưu tiến độ học.", null));
    }

    private String extractIdentifier(Authentication authentication) {
        return authentication != null ? authentication.getName() : null;
    }
}

