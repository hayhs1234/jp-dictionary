package com.jpdictionary.jlpt.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.jlpt.dto.JlptItemProgressDto;
import com.jpdictionary.jlpt.dto.JlptLevelDetailDto;
import com.jpdictionary.jlpt.dto.JlptLevelOverviewDto;
import com.jpdictionary.jlpt.dto.JlptQuizResultDto;
import com.jpdictionary.jlpt.dto.JlptTopicDetailDto;
import com.jpdictionary.jlpt.dto.JlptTopicQuizDto;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardRequest;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardResponse;
import com.jpdictionary.jlpt.dto.SubmitJlptQuizRequest;
import com.jpdictionary.jlpt.dto.UpdateItemProgressRequest;
import com.jpdictionary.jlpt.service.JlptRoadmapService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/jlpt")
@RequiredArgsConstructor
public class JlptRoadmapController {

    private final JlptRoadmapService jlptRoadmapService;

    @GetMapping("/roadmap")
    public ResponseEntity<ApiResponse<List<JlptLevelOverviewDto>>> getRoadmapOverview(
            Authentication authentication
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        return ResponseEntity.ok(ApiResponse.success(jlptRoadmapService.getRoadmapOverview(identifier)));
    }

    @GetMapping("/levels/{level}")
    public ResponseEntity<ApiResponse<JlptLevelDetailDto>> getLevelDetail(
            @PathVariable("level") String level,
            Authentication authentication
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        return ResponseEntity.ok(ApiResponse.success(jlptRoadmapService.getLevelDetail(level, identifier)));
    }

    @GetMapping("/topics/{topicId}")
    public ResponseEntity<ApiResponse<JlptTopicDetailDto>> getTopicDetail(
            @PathVariable("topicId") Long topicId,
            Authentication authentication
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        return ResponseEntity.ok(ApiResponse.success(jlptRoadmapService.getTopicDetail(topicId, identifier)));
    }

    @GetMapping("/topics/{topicId}/quiz")
    public ResponseEntity<ApiResponse<JlptTopicQuizDto>> getTopicQuiz(@PathVariable("topicId") Long topicId) {
        return ResponseEntity.ok(ApiResponse.success(jlptRoadmapService.getTopicQuiz(topicId)));
    }

    @PostMapping("/topics/{topicId}/quiz/submit")
    public ResponseEntity<ApiResponse<JlptQuizResultDto>> submitTopicQuiz(
            @PathVariable("topicId") Long topicId,
            @Valid @RequestBody SubmitJlptQuizRequest request,
            Authentication authentication
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        return ResponseEntity.ok(ApiResponse.success(
                "Đã chấm bài kiểm tra chủ đề",
                jlptRoadmapService.submitTopicQuiz(topicId, request, identifier)
        ));
    }

    @PutMapping("/progress/items")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<JlptItemProgressDto>> updateItemProgress(
            Authentication authentication,
            @Valid @RequestBody UpdateItemProgressRequest request
    ) {
        return ResponseEntity.ok(ApiResponse.success(
                "Đã cập nhật tiến độ học tập",
                jlptRoadmapService.updateItemProgress(authentication.getName(), request)
        ));
    }

    @PostMapping("/topics/{topicId}/flashcard-deck")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<SaveTopicToFlashcardResponse>> saveTopicToFlashcardDeck(
            Authentication authentication,
            @PathVariable("topicId") Long topicId,
            @Valid @RequestBody(required = false) SaveTopicToFlashcardRequest request
    ) {
        SaveTopicToFlashcardResponse result = jlptRoadmapService.saveTopicToFlashcardDeck(
                authentication.getName(),
                topicId,
                request
        );
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đã đồng bộ từ vựng chủ đề vào bộ thẻ Flashcard", result));
    }
}

