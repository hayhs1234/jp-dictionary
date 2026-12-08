package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.FlashcardDto;
import com.jpdictionary.flashcard.dto.ReviewCardItemDto;
import com.jpdictionary.flashcard.dto.ReviewCardRequest;
import com.jpdictionary.flashcard.dto.ReviewOverviewDto;
import com.jpdictionary.flashcard.dto.ReviewResultDto;
import com.jpdictionary.flashcard.dto.ReviewSessionDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.entity.ReviewLog;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import com.jpdictionary.flashcard.service.FlashcardReviewService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class FlashcardReviewServiceImpl implements FlashcardReviewService {

    private static final int MAX_SESSION_LIMIT = 100;

    private final DeckRepository deckRepository;
    private final FlashcardRepository flashcardRepository;
    private final ReviewLogRepository reviewLogRepository;
    private final UserRepository userRepository;
    private final DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @Override
    @Transactional(readOnly = true)
    public ReviewOverviewDto getReviewOverview(String userIdentifier) {
        User user = resolveUser(userIdentifier);
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime startOfDay = LocalDate.now().atStartOfDay();

        long totalCards = flashcardRepository.countCardsByUserId(user.getId()).stream()
                .mapToLong(FlashcardRepository.DeckCardCountProjection::getCardCount)
                .sum();

        List<FlashcardRepository.DeckSrsCountProjection> srsRows =
                flashcardRepository.countSrsStatsByUserId(user.getId(), now);
        long dueCount = 0L;
        long newCount = 0L;
        for (FlashcardRepository.DeckSrsCountProjection row : srsRows) {
            if (row.getDueCount() != null) {
                dueCount += row.getDueCount();
            }
            if (row.getNewCount() != null) {
                newCount += row.getNewCount();
            }
        }
        long reviewedTodayCount = reviewLogRepository.countReviewedSinceByUserId(user.getId(), startOfDay);

        return ReviewOverviewDto.builder()
                .totalCards(totalCards)
                .dueCount(dueCount)
                .newCount(newCount)
                .reviewedTodayCount(reviewedTodayCount)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public ReviewSessionDto getReviewSession(
            String userIdentifier,
            Long deckId,
            boolean includeNew,
            int dueLimit,
            int newLimit
    ) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime startOfDay = LocalDate.now().atStartOfDay();

        int safeDueLimit = Math.min(Math.max(1, dueLimit), MAX_SESSION_LIMIT);
        int safeNewLimit = Math.min(Math.max(0, newLimit), MAX_SESSION_LIMIT);

        List<Flashcard> sessionCards = loadSessionCards(deck.getId(), now, includeNew, safeDueLimit, safeNewLimit);
        Map<Long, DictionarySearchIndex> indexMap = FlashcardDtoMapper.loadSearchIndexMap(
                dictionarySearchIndexRepository,
                sessionCards
        );

        List<ReviewCardItemDto> cardItems = sessionCards.stream()
                .map(card -> ReviewCardItemDto.builder()
                        .flashcard(FlashcardDtoMapper.toFlashcardDto(
                                card,
                                card.getDictionaryEntry() != null
                                        ? indexMap.get(card.getDictionaryEntry().getId())
                                        : null
                        ))
                        .intervalPreviews(SrsScheduler.previewIntervalLabels(card, now))
                        .build())
                .toList();

        return ReviewSessionDto.builder()
                .deckId(deck.getId())
                .deckName(deck.getName())
                .totalCards(flashcardRepository.countByDeckId(deck.getId()))
                .dueCount(flashcardRepository.countDueCardsByDeckId(deck.getId(), now))
                .newCount(flashcardRepository.countNewCardsByDeckId(deck.getId()))
                .reviewedTodayCount(reviewLogRepository.countReviewedSinceByDeckId(deck.getId(), startOfDay))
                .cards(cardItems)
                .build();
    }

    @Override
    @Transactional
    public ReviewResultDto submitReview(
            String userIdentifier,
            Long deckId,
            Long flashcardId,
            ReviewCardRequest request
    ) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        Flashcard card = flashcardRepository.findByIdAndDeckId(flashcardId, deck.getId())
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Không tìm thấy thẻ ghi nhớ với id: " + flashcardId
                ));

        LocalDateTime now = LocalDateTime.now();
        SrsScheduler.ScheduleOutcome outcome = SrsScheduler.calculateNextSchedule(card, request.getRating(), now);
        SrsScheduler.applySchedule(card, outcome);
        Flashcard savedCard = flashcardRepository.save(card);

        ReviewLog logEntry = ReviewLog.builder()
                .flashcard(savedCard)
                .reviewedAt(now)
                .rating(request.getRating())
                .previousIntervalDays(outcome.previousIntervalDays())
                .nextIntervalDays(outcome.nextIntervalDays())
                .responseTimeMs(request.getResponseTimeMs())
                .build();
        reviewLogRepository.save(logEntry);

        DictionarySearchIndex searchIndex = savedCard.getDictionaryEntry() != null
                ? dictionarySearchIndexRepository.findById(savedCard.getDictionaryEntry().getId()).orElse(null)
                : null;
        FlashcardDto cardDto = FlashcardDtoMapper.toFlashcardDto(savedCard, searchIndex);

        return ReviewResultDto.builder()
                .flashcard(cardDto)
                .rating(request.getRating())
                .previousIntervalDays(outcome.previousIntervalDays())
                .nextIntervalDays(outcome.nextIntervalDays())
                .nextReviewAt(outcome.nextReviewAt())
                .intervalPreviews(SrsScheduler.previewIntervalLabels(savedCard, now))
                .build();
    }

    private List<Flashcard> loadSessionCards(
            Long deckId,
            LocalDateTime now,
            boolean includeNew,
            int dueLimit,
            int newLimit
    ) {
        List<Flashcard> dueCards = flashcardRepository.findDueCardsByDeckId(
                deckId,
                now,
                PageRequest.of(0, dueLimit)
        );
        List<Flashcard> combined = new ArrayList<>(dueCards);
        if (!includeNew || newLimit <= 0) {
            return combined;
        }

        List<Flashcard> newCards = flashcardRepository.findNewCardsByDeckId(
                deckId,
                PageRequest.of(0, newLimit)
        );
        Set<Long> seenIds = new HashSet<>();
        for (Flashcard due : dueCards) {
            seenIds.add(due.getId());
        }
        for (Flashcard newCard : newCards) {
            if (seenIds.add(newCard.getId())) {
                combined.add(newCard);
            }
        }
        return combined;
    }

    private User resolveUser(String identifier) {
        String cleanIdentifier = identifier == null ? "" : identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(cleanIdentifier, cleanIdentifier)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Không tìm thấy tài khoản người dùng: " + cleanIdentifier
                ));
    }

    private Deck resolveOwnedDeck(Long userId, Long deckId) {
        Deck deck = deckRepository.findById(deckId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bộ thẻ với id: " + deckId));
        if (!deck.getUser().getId().equals(userId)) {
            throw new AccessDeniedException("Bạn không có quyền truy cập bộ thẻ này");
        }
        return deck;
    }
}

