package com.jpdictionary.translation.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;
import com.jpdictionary.translation.service.TranslationService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/translate")
@RequiredArgsConstructor
public class TranslationController {

    private final TranslationService translationService;

    @PostMapping
    public ResponseEntity<ApiResponse<TranslateResponseDto>> translate(
            @Valid @RequestBody TranslateRequestDto request
    ) {
        TranslateResponseDto result = translationService.translate(request);
        return ResponseEntity.ok(ApiResponse.success(result));
    }

    @GetMapping("/status")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getStatus() {
        return ResponseEntity.ok(ApiResponse.success(translationService.getStatus()));
    }
}

