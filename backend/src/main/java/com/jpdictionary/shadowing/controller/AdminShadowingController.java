package com.jpdictionary.shadowing.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.shadowing.dto.AdminUpdateShadowingVideoRequest;
import com.jpdictionary.shadowing.dto.ShadowingVideoDetailDto;
import com.jpdictionary.shadowing.dto.ShadowingVideoPageDto;
import com.jpdictionary.shadowing.service.ShadowingService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/admin/shadowing/videos")
@RequiredArgsConstructor
public class AdminShadowingController {

    private final ShadowingService shadowingService;

    @GetMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<ShadowingVideoPageDto>> listVideos(
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "20") int size
    ) {
        return ResponseEntity.ok(ApiResponse.success(shadowingService.listAdminVideos(page, size)));
    }

    @PatchMapping("/{videoId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<ShadowingVideoDetailDto>> updateVideo(
            @PathVariable("videoId") Long videoId,
            @Valid @RequestBody AdminUpdateShadowingVideoRequest request
    ) {
        return ResponseEntity.ok(ApiResponse.success(
                "Đã cập nhật bài giảng video.", shadowingService.updateAdminVideo(videoId, request)));
    }

    @DeleteMapping("/{videoId}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<ApiResponse<Void>> deleteVideo(@PathVariable("videoId") Long videoId) {
        shadowingService.deleteAdminVideo(videoId);
        return ResponseEntity.ok(ApiResponse.success("Đã xóa bài giảng video.", null));
    }
}

