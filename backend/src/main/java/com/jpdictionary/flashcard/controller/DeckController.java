package com.jpdictionary.flashcard.controller;

import com.jpdictionary.common.response.ApiResponse;
import com.jpdictionary.flashcard.dto.AddFlashcardRequest;
import com.jpdictionary.flashcard.dto.AddKanjiFlashcardRequest;
import com.jpdictionary.flashcard.dto.CreateDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;
import com.jpdictionary.flashcard.dto.ReviewCardRequest;
import com.jpdictionary.flashcard.dto.ReviewOverviewDto;
import com.jpdictionary.flashcard.dto.ReviewResultDto;
import com.jpdictionary.flashcard.dto.ReviewSessionDto;
import com.jpdictionary.flashcard.dto.UpdateDeckVisibilityRequest;
import com.jpdictionary.flashcard.service.DeckService;
import com.jpdictionary.flashcard.service.FlashcardReviewService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/decks")
@RequiredArgsConstructor
@PreAuthorize("hasAnyRole('USER', 'ADMIN')")
public class DeckController {

    private final DeckService deckService;
    private final FlashcardReviewService flashcardReviewService;

    @GetMapping
    public ResponseEntity<ApiResponse<List<DeckSummaryDto>>> getMyDecks(
            Authentication authentication,
            @RequestParam(name = "entryId", required = false) Long entryId,
            @RequestParam(name = "kanjiEntryId", required = false) Long kanjiEntryId
    ) {
        List<DeckSummaryDto> decks = deckService.getMyDecks(authentication.getName(), entryId, kanjiEntryId);
        return ResponseEntity.ok(ApiResponse.success(decks));
    }

    @PostMapping
    public ResponseEntity<ApiResponse<DeckSummaryDto>> createDeck(
            Authentication authentication,
            @Valid @RequestBody CreateDeckRequest request
    ) {
        DeckSummaryDto created = deckService.createDeck(authentication.getName(), request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Tạo bộ thẻ thành công", created));
    }

    @PatchMapping("/{deckId}/visibility")
    public ResponseEntity<ApiResponse<DeckSummaryDto>> updateDeckVisibility(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @Valid @RequestBody UpdateDeckVisibilityRequest request
    ) {
        DeckSummaryDto updated = deckService.updateDeckVisibility(
                authentication.getName(),
                deckId,
                Boolean.TRUE.equals(request.getIsPublic())
        );
        String msg = updated.isPublic()
                ? "Đã chuyển bộ thẻ sang chế độ công khai"
                : "Đã chuyển bộ thẻ sang chế độ riêng tư";
        return ResponseEntity.ok(ApiResponse.success(msg, updated));
    }

    @DeleteMapping("/{deckId}")
    public ResponseEntity<ApiResponse<Void>> deleteDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId
    ) {
        deckService.deleteDeck(authentication.getName(), deckId);
        return ResponseEntity.ok(ApiResponse.success("Đã xóa bộ thẻ", null));
    }

    @GetMapping("/{deckId}/flashcards")
    public ResponseEntity<ApiResponse<List<FlashcardDto>>> getDeckFlashcards(
            Authentication authentication,
            @PathVariable("deckId") Long deckId
    ) {
        List<FlashcardDto> flashcards = deckService.getDeckFlashcards(authentication.getName(), deckId);
        return ResponseEntity.ok(ApiResponse.success(flashcards));
    }

    @PostMapping("/{deckId}/flashcards")
    public ResponseEntity<ApiResponse<FlashcardDto>> addWordToDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @Valid @RequestBody AddFlashcardRequest request
    ) {
        FlashcardDto saved = deckService.addWordToDeck(authentication.getName(), deckId, request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đã lưu từ vựng vào bộ thẻ", saved));
    }

    @DeleteMapping("/{deckId}/flashcards/entries/{entryId}")
    public ResponseEntity<ApiResponse<Void>> removeWordFromDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @PathVariable("entryId") Long entryId
    ) {
        deckService.removeWordFromDeck(authentication.getName(), deckId, entryId);
        return ResponseEntity.ok(ApiResponse.success("Đã gỡ từ vựng khỏi bộ thẻ", null));
    }

    @PostMapping("/{deckId}/flashcards/kanji")
    public ResponseEntity<ApiResponse<FlashcardDto>> addKanjiToDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @Valid @RequestBody AddKanjiFlashcardRequest request
    ) {
        FlashcardDto saved = deckService.addKanjiToDeck(authentication.getName(), deckId, request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(ApiResponse.success("Đã lưu chữ Hán vào bộ thẻ", saved));
    }

    @GetMapping("/review-overview")
    public ResponseEntity<ApiResponse<ReviewOverviewDto>> getReviewOverview(Authentication authentication) {
        ReviewOverviewDto overview = flashcardReviewService.getReviewOverview(authentication.getName());
        return ResponseEntity.ok(ApiResponse.success(overview));
    }

    @GetMapping("/{deckId}/review-session")
    public ResponseEntity<ApiResponse<ReviewSessionDto>> getReviewSession(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @RequestParam(name = "includeNew", defaultValue = "true") boolean includeNew,
            @RequestParam(name = "dueLimit", defaultValue = "50") int dueLimit,
            @RequestParam(name = "newLimit", defaultValue = "20") int newLimit
    ) {
        ReviewSessionDto session = flashcardReviewService.getReviewSession(
                authentication.getName(),
                deckId,
                includeNew,
                dueLimit,
                newLimit
        );
        return ResponseEntity.ok(ApiResponse.success(session));
    }

    @PostMapping("/{deckId}/flashcards/{flashcardId}/review")
    public ResponseEntity<ApiResponse<ReviewResultDto>> submitFlashcardReview(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @PathVariable("flashcardId") Long flashcardId,
            @Valid @RequestBody ReviewCardRequest request
    ) {
        ReviewResultDto result = flashcardReviewService.submitReview(
                authentication.getName(),
                deckId,
                flashcardId,
                request
        );
        return ResponseEntity.ok(ApiResponse.success("Đã ghi nhận kết quả ôn tập", result));
    }

    @DeleteMapping("/{deckId}/flashcards/kanji/{kanjiEntryId}")
    public ResponseEntity<ApiResponse<Void>> removeKanjiFromDeck(
            Authentication authentication,
            @PathVariable("deckId") Long deckId,
            @PathVariable("kanjiEntryId") Long kanjiEntryId
    ) {
        deckService.removeKanjiFromDeck(authentication.getName(), deckId, kanjiEntryId);
        return ResponseEntity.ok(ApiResponse.success("Đã gỡ chữ Hán khỏi bộ thẻ", null));
    }
}

