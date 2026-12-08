package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.DuplicateResourceException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.CloneDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicDeckDetailDto;
import com.jpdictionary.flashcard.dto.PublicDeckPageDto;
import com.jpdictionary.flashcard.dto.PublicDeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicFlashcardDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.service.PublicDeckService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class PublicDeckServiceImpl implements PublicDeckService {

    private static final int MAX_PAGE_SIZE = 50;
    private static final int MAX_DECK_NAME_LENGTH = 150;
    private static final BigDecimal DEFAULT_EASE_FACTOR = new BigDecimal("2.50");

    private final DeckRepository deckRepository;
    private final FlashcardRepository flashcardRepository;
    private final UserRepository userRepository;
    private final DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @Override
    @Transactional(readOnly = true)
    public PublicDeckPageDto getPublicDecks(
            String optionalUserIdentifier,
            String query,
            String sort,
            int page,
            int size
    ) {
        int safePage = Math.max(0, page);
        int safeSize = Math.min(Math.max(1, size), MAX_PAGE_SIZE);
        String keyword = escapeLikeKeyword(query);
        Long currentUserId = resolveOptionalUserId(optionalUserIdentifier);

        Page<Deck> deckPage = fetchPublicDeckPage(keyword, sort, safePage, safeSize);
        List<Deck> decks = deckPage.getContent();
        if (decks.isEmpty()) {
            return PublicDeckPageDto.builder()
                    .items(Collections.emptyList())
                    .page(deckPage.getNumber())
                    .size(deckPage.getSize())
                    .totalItems(deckPage.getTotalElements())
                    .totalPages(deckPage.getTotalPages())
                    .build();
        }

        List<Long> deckIds = decks.stream().map(Deck::getId).toList();
        Map<Long, Long> cardCountMap = FlashcardDtoMapper.toCardCountMap(
                flashcardRepository.countCardsByDeckIds(deckIds)
        );
        Map<Long, Long> clonedDeckMap = loadClonedDeckMap(currentUserId, deckIds);

        List<PublicDeckSummaryDto> items = decks.stream()
                .map(deck -> FlashcardDtoMapper.toPublicDeckSummaryDto(
                        deck,
                        cardCountMap.getOrDefault(deck.getId(), 0L),
                        currentUserId,
                        clonedDeckMap.get(deck.getId())
                ))
                .toList();

        return PublicDeckPageDto.builder()
                .items(items)
                .page(deckPage.getNumber())
                .size(deckPage.getSize())
                .totalItems(deckPage.getTotalElements())
                .totalPages(deckPage.getTotalPages())
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public PublicDeckDetailDto getPublicDeckDetail(String optionalUserIdentifier, Long deckId) {
        Deck deck = deckRepository.findPublicDeckWithAuthorById(deckId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy bộ thẻ công khai với id: " + deckId));

        List<Flashcard> flashcards = flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(deck.getId());
        if (flashcards.isEmpty()) {
            throw new ResourceNotFoundException("Không tìm thấy bộ thẻ công khai với id: " + deckId);
        }

        Long currentUserId = resolveOptionalUserId(optionalUserIdentifier);
        Long clonedDeckId = resolveClonedDeckId(currentUserId, deck.getId());

        Map<Long, DictionarySearchIndex> indexMap = FlashcardDtoMapper.loadSearchIndexMap(
                dictionarySearchIndexRepository,
                flashcards
        );
        List<PublicFlashcardDto> cardDtos = flashcards.stream()
                .map(card -> FlashcardDtoMapper.toPublicFlashcardDto(
                        card,
                        card.getDictionaryEntry() != null
                                ? indexMap.get(card.getDictionaryEntry().getId())
                                : null
                ))
                .toList();

        PublicDeckSummaryDto summary = FlashcardDtoMapper.toPublicDeckSummaryDto(
                deck,
                cardDtos.size(),
                currentUserId,
                clonedDeckId
        );

        return PublicDeckDetailDto.builder()
                .deck(summary)
                .flashcards(cardDtos)
                .build();
    }

    @Override
    @Transactional
    public DeckSummaryDto clonePublicDeck(String userIdentifier, Long sourceDeckId, CloneDeckRequest request) {
        User currentUser = resolveRequiredUser(userIdentifier);
        Deck sourceDeck = deckRepository.findPublicDeckWithAuthorById(sourceDeckId)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Không tìm thấy bộ thẻ công khai với id: " + sourceDeckId
                ));

        if (sourceDeck.getUser().getId().equals(currentUser.getId())) {
            throw new BadRequestException("Đây là bộ thẻ của chính bạn, không cần sao lưu");
        }
        if (deckRepository.existsByUserIdAndSourceDeckId(currentUser.getId(), sourceDeck.getId())) {
            throw new DuplicateResourceException("Bạn đã sao lưu bộ thẻ này về bộ sưu tập cá nhân rồi");
        }

        List<Flashcard> sourceCards = flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(sourceDeck.getId());
        if (sourceCards.isEmpty()) {
            throw new BadRequestException("Bộ thẻ này chưa có từ vựng nào để sao lưu");
        }

        String targetName = resolveTargetCloneName(currentUser.getId(), sourceDeck.getName(), request);
        Deck clonedDeck = Deck.builder()
                .user(currentUser)
                .name(targetName)
                .description(sourceDeck.getDescription())
                .isPublic(false)
                .sourceDeck(sourceDeck)
                .cloneCount(0)
                .build();
        Deck savedDeck = deckRepository.save(clonedDeck);

        List<Flashcard> clonedCards = sourceCards.stream()
                .map(sourceCard -> cloneCardForDeck(savedDeck, sourceCard))
                .toList();
        flashcardRepository.saveAll(clonedCards);
        deckRepository.incrementCloneCount(sourceDeck.getId());

        return FlashcardDtoMapper.toDeckSummaryDto(savedDeck, clonedCards.size(), false, false);
    }

    private Flashcard cloneCardForDeck(Deck savedDeck, Flashcard sourceCard) {
        FlashcardType type = sourceCard.getCardType() != null
                ? sourceCard.getCardType()
                : (sourceCard.getKanjiEntry() != null && sourceCard.getDictionaryEntry() == null
                        ? FlashcardType.KANJI
                        : FlashcardType.WORD);
        return Flashcard.builder()
                .deck(savedDeck)
                .cardType(type)
                .dictionaryEntry(sourceCard.getDictionaryEntry())
                .kanjiEntry(sourceCard.getKanjiEntry())
                .intervalDays(0)
                .easeFactor(DEFAULT_EASE_FACTOR)
                .repetitions(0)
                .nextReviewAt(null)
                .build();
    }

    private Page<Deck> fetchPublicDeckPage(String keyword, String sort, int page, int size) {
        if ("cards".equalsIgnoreCase(sort)) {
            return deckRepository.findPublicDecksOrderByCardCount(keyword, PageRequest.of(page, size));
        }
        Sort sortSpec = "newest".equalsIgnoreCase(sort)
                ? Sort.by(Sort.Order.desc("updatedAt"), Sort.Order.desc("id"))
                : Sort.by(Sort.Order.desc("cloneCount"), Sort.Order.desc("updatedAt"), Sort.Order.desc("id"));
        Pageable pageable = PageRequest.of(page, size, sortSpec);
        return deckRepository.findPublicDecks(keyword, pageable);
    }

    private Long resolveOptionalUserId(String identifier) {
        if (identifier == null || identifier.isBlank()) {
            return null;
        }
        String clean = identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(clean, clean)
                .map(User::getId)
                .orElse(null);
    }

    private User resolveRequiredUser(String identifier) {
        String clean = identifier == null ? "" : identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(clean, clean)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy tài khoản người dùng: " + clean));
    }

    private Map<Long, Long> loadClonedDeckMap(Long currentUserId, List<Long> sourceDeckIds) {
        if (currentUserId == null || sourceDeckIds.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, Long> result = new HashMap<>();
        for (Deck cloned : deckRepository.findAllByUserIdAndSourceDeckIdIn(currentUserId, sourceDeckIds)) {
            if (cloned.getSourceDeck() != null) {
                result.put(cloned.getSourceDeck().getId(), cloned.getId());
            }
        }
        return result;
    }

    private Long resolveClonedDeckId(Long currentUserId, Long sourceDeckId) {
        if (currentUserId == null) {
            return null;
        }
        return deckRepository.findByUserIdAndSourceDeckId(currentUserId, sourceDeckId)
                .map(Deck::getId)
                .orElse(null);
    }

    private String resolveTargetCloneName(Long userId, String sourceName, CloneDeckRequest request) {
        String requestedName = request != null && request.getName() != null ? request.getName().trim() : "";
        if (!requestedName.isEmpty()) {
            if (deckRepository.existsByUserIdAndNameIgnoreCase(userId, requestedName)) {
                throw new DuplicateResourceException("Bạn đã có bộ thẻ tên \"" + requestedName + "\"");
            }
            return requestedName;
        }
        return buildUniqueCopyName(userId, sourceName);
    }

    private String buildUniqueCopyName(Long userId, String baseName) {
        if (!deckRepository.existsByUserIdAndNameIgnoreCase(userId, baseName)) {
            return baseName;
        }
        for (int index = 1; index <= 100; index++) {
            String suffix = index == 1 ? " (Bản sao)" : " (Bản sao " + index + ")";
            String candidate = truncateWithSuffix(baseName, suffix);
            if (!deckRepository.existsByUserIdAndNameIgnoreCase(userId, candidate)) {
                return candidate;
            }
        }
        return truncateWithSuffix(baseName, " (" + System.currentTimeMillis() + ")");
    }

    private String truncateWithSuffix(String baseName, String suffix) {
        int maxBaseLen = Math.max(1, MAX_DECK_NAME_LENGTH - suffix.length());
        String trimmedBase = baseName.length() > maxBaseLen ? baseName.substring(0, maxBaseLen) : baseName;
        return trimmedBase + suffix;
    }

    private String escapeLikeKeyword(String query) {
        if (query == null) {
            return null;
        }
        String trimmed = query.trim();
        if (trimmed.isEmpty()) {
            return null;
        }
        return trimmed
                .replace("!", "!!")
                .replace("%", "!%")
                .replace("_", "!_");
    }
}

