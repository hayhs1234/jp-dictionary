package com.jpdictionary.flashcard.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.flashcard.dto.CloneDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicDeckDetailDto;
import com.jpdictionary.flashcard.dto.PublicDeckPageDto;
import com.jpdictionary.flashcard.service.PublicDeckService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/public-decks")
@RequiredArgsConstructor
public class PublicDeckController {

    private final PublicDeckService publicDeckService;

    @GetMapping
    public ResponseEntity<ApiResponse<PublicDeckPageDto>> getPublicDecks(
            Authentication authentication,
            @RequestParam(name = "q", required = false) String query,
            @RequestParam(name = "sort", defaultValue = "popular") String sort,
            @RequestParam(name = "page", defaultValue = "0") int page,
            @RequestParam(name = "size", defaultValue = "12") int size
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        PublicDeckPageDto result = publicDeckService.getPublicDecks(identifier, query, sort, page, size);
        return ResponseEntity.ok(ApiResponse.success(result));
    }

    @GetMapping("/{deckId}")
    public ResponseEntity<ApiResponse<PublicDeckDetailDto>> getPublicDeckDetail(
            Authentication authentication,
            @PathVariable("deckId") Long deckId
    ) {
        String identifier = authentication != null ? authentication.getName() : null;
        PublicDeckDetailDto detail = publicDeckService.getPublicDeckDetail(identifier, deckId);
        return ResponseEntity.ok(ApiResponse.success(detail));
    }

    @PostMapping("/{deckId}/clone")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN')")
    public ResponseEntity<ApiResponse<DeckSummaryDto>> clonePublicDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @Valid @RequestBody(required = false) CloneDeckRequest request
    ) {
        DeckSummaryDto cloned = publicDeckService.clonePublicDeck(authentication.getName(), deckId, request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đã sao lưu bộ thẻ về tài khoản cá nhân", cloned));
    }
}

