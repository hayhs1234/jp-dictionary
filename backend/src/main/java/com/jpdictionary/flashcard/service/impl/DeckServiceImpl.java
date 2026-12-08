package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.DuplicateResourceException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.dictionary.repository.KanjiEntryRepository;
import com.jpdictionary.flashcard.dto.AddFlashcardRequest;
import com.jpdictionary.flashcard.dto.AddKanjiFlashcardRequest;
import com.jpdictionary.flashcard.dto.CreateDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.service.DeckService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
@RequiredArgsConstructor
public class DeckServiceImpl implements DeckService {

    private static final BigDecimal DEFAULT_EASE_FACTOR = new BigDecimal("2.50");

    private final DeckRepository deckRepository;
    private final FlashcardRepository flashcardRepository;
    private final UserRepository userRepository;
    private final DictionaryEntryRepository dictionaryEntryRepository;
    private final DictionarySearchIndexRepository dictionarySearchIndexRepository;
    private final KanjiEntryRepository kanjiEntryRepository;

    @Override
    @Transactional(readOnly = true)
    public List<DeckSummaryDto> getMyDecks(String userIdentifier, Long entryId) {
        return getMyDecks(userIdentifier, entryId, null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<DeckSummaryDto> getMyDecks(String userIdentifier, Long entryId, Long kanjiEntryId) {
        User user = resolveUser(userIdentifier);
        List<Deck> decks = deckRepository.findAllByUserIdOrderByUpdatedAtDescIdDesc(user.getId());
        if (decks.isEmpty()) {
            return Collections.emptyList();
        }

        Map<Long, Long> cardCountMap = FlashcardDtoMapper.toCardCountMap(
                flashcardRepository.countCardsByUserId(user.getId())
        );
        LocalDateTime now = LocalDateTime.now();
        Map<Long, FlashcardDtoMapper.DeckSrsCounts> srsCountMap = FlashcardDtoMapper.toDeckSrsCountMap(
                flashcardRepository.countSrsStatsByUserId(user.getId(), now)
        );
        Set<Long> deckIdsWithEntry = loadMatchingDeckIds(user.getId(), entryId);
        Set<Long> deckIdsWithKanji = loadMatchingKanjiDeckIds(user.getId(), kanjiEntryId);

        return decks.stream()
                .map(deck -> {
                    FlashcardDtoMapper.DeckSrsCounts srsCounts = srsCountMap.getOrDefault(
                            deck.getId(),
                            new FlashcardDtoMapper.DeckSrsCounts(0L, 0L)
                    );
                    return FlashcardDtoMapper.toDeckSummaryDto(
                            deck,
                            cardCountMap.getOrDefault(deck.getId(), 0L),
                            srsCounts.dueCount(),
                            srsCounts.newCount(),
                            deckIdsWithEntry.contains(deck.getId()),
                            deckIdsWithKanji.contains(deck.getId())
                    );
                })
                .toList();
    }

    @Override
    @Transactional
    public DeckSummaryDto createDeck(String userIdentifier, CreateDeckRequest request) {
        User user = resolveUser(userIdentifier);
        String cleanName = request.getName().trim();
        if (deckRepository.existsByUserIdAndNameIgnoreCase(user.getId(), cleanName)) {
            throw new DuplicateResourceException("Bạn đã có bộ thẻ tên \"" + cleanName + "\"");
        }

        Deck deck = Deck.builder()
                .user(user)
                .name(cleanName)
                .description(normalizeOptionalText(request.getDescription()))
                .isPublic(false)
                .cloneCount(0)
                .build();

        Deck saved = deckRepository.save(deck);
        return FlashcardDtoMapper.toDeckSummaryDto(saved, 0L, false, false);
    }

    @Override
    @Transactional
    public DeckSummaryDto updateDeckVisibility(String userIdentifier, Long deckId, boolean isPublic) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        long cardCount = flashcardRepository.countByDeckId(deck.getId());

        if (isPublic) {
            if (deck.getSourceDeck() != null) {
                throw new BadRequestException("Không thể công khai bộ thẻ đã sao lưu từ người khác");
            }
            if (cardCount == 0) {
                throw new BadRequestException("Bộ thẻ cần có ít nhất 1 thẻ trước khi công khai");
            }
        }

        deck.setPublic(isPublic);
        Deck saved = deckRepository.save(deck);
        LocalDateTime now = LocalDateTime.now();
        long dueCount = flashcardRepository.countDueCardsByDeckId(saved.getId(), now);
        long newCount = flashcardRepository.countNewCardsByDeckId(saved.getId());
        return FlashcardDtoMapper.toDeckSummaryDto(saved, cardCount, dueCount, newCount, false, false);
    }

    @Override
    @Transactional
    public void deleteDeck(String userIdentifier, Long deckId) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        deckRepository.delete(deck);
    }

    @Override
    @Transactional(readOnly = true)
    public List<FlashcardDto> getDeckFlashcards(String userIdentifier, Long deckId) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        List<Flashcard> flashcards = flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(deck.getId());
        if (flashcards.isEmpty()) {
            return Collections.emptyList();
        }

        Map<Long, DictionarySearchIndex> indexMap = FlashcardDtoMapper.loadSearchIndexMap(
                dictionarySearchIndexRepository,
                flashcards
        );
        return flashcards.stream()
                .map(card -> FlashcardDtoMapper.toFlashcardDto(
                        card,
                        card.getDictionaryEntry() != null
                                ? indexMap.get(card.getDictionaryEntry().getId())
                                : null
                ))
                .toList();
    }

    @Override
    @Transactional
    public FlashcardDto addWordToDeck(String userIdentifier, Long deckId, AddFlashcardRequest request) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);

        Long entryId = request.getDictionaryEntryId();
        DictionaryEntry entry = dictionaryEntryRepository.findById(entryId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy từ vựng với id: " + entryId));

        if (flashcardRepository.existsByDeckIdAndDictionaryEntryId(deck.getId(), entryId)) {
            throw new DuplicateResourceException("Từ vựng này đã có trong bộ thẻ \"" + deck.getName() + "\"");
        }

        Flashcard flashcard = Flashcard.builder()
                .deck(deck)
                .cardType(FlashcardType.WORD)
                .dictionaryEntry(entry)
                .intervalDays(0)
                .easeFactor(DEFAULT_EASE_FACTOR)
                .repetitions(0)
                .nextReviewAt(null)
                .build();

        Flashcard saved = flashcardRepository.save(flashcard);
        DictionarySearchIndex searchIndex = dictionarySearchIndexRepository.findById(entryId).orElse(null);
        return FlashcardDtoMapper.toFlashcardDto(saved, searchIndex);
    }

    @Override
    @Transactional
    public FlashcardDto addKanjiToDeck(String userIdentifier, Long deckId, AddKanjiFlashcardRequest request) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);

        Long kanjiEntryId = request.getKanjiEntryId();
        KanjiEntry kanji = kanjiEntryRepository.findById(kanjiEntryId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy chữ Hán với id: " + kanjiEntryId));

        if (flashcardRepository.existsByDeckIdAndKanjiEntryId(deck.getId(), kanjiEntryId)) {
            throw new DuplicateResourceException("Chữ Hán này đã có trong bộ thẻ \"" + deck.getName() + "\"");
        }

        Flashcard flashcard = Flashcard.builder()
                .deck(deck)
                .cardType(FlashcardType.KANJI)
                .kanjiEntry(kanji)
                .intervalDays(0)
                .easeFactor(DEFAULT_EASE_FACTOR)
                .repetitions(0)
                .nextReviewAt(null)
                .build();

        Flashcard saved = flashcardRepository.save(flashcard);
        return FlashcardDtoMapper.toFlashcardDto(saved, null);
    }

    @Override
    @Transactional
    public void removeWordFromDeck(String userIdentifier, Long deckId, Long entryId) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        Flashcard flashcard = flashcardRepository.findByDeckIdAndDictionaryEntryId(deck.getId(), entryId)
                .orElseThrow(() -> new ResourceNotFoundException("Từ vựng này chưa có trong bộ thẻ"));
        flashcardRepository.delete(flashcard);
        hideDeckIfEmpty(deck);
    }

    @Override
    @Transactional
    public void removeKanjiFromDeck(String userIdentifier, Long deckId, Long kanjiEntryId) {
        User user = resolveUser(userIdentifier);
        Deck deck = resolveOwnedDeck(user.getId(), deckId);
        Flashcard flashcard = flashcardRepository.findByDeckIdAndKanjiEntryId(deck.getId(), kanjiEntryId)
                .orElseThrow(() -> new ResourceNotFoundException("Chữ Hán này chưa có trong bộ thẻ"));
        flashcardRepository.delete(flashcard);
        hideDeckIfEmpty(deck);
    }

    private void hideDeckIfEmpty(Deck deck) {
        if (deck.isPublic() && flashcardRepository.countByDeckId(deck.getId()) == 0) {
            deck.setPublic(false);
            deckRepository.save(deck);
        }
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

    private Set<Long> loadMatchingDeckIds(Long userId, Long entryId) {
        if (entryId == null || entryId <= 0) {
            return Collections.emptySet();
        }
        return new HashSet<>(flashcardRepository.findDeckIdsContainingEntry(userId, entryId));
    }

    private Set<Long> loadMatchingKanjiDeckIds(Long userId, Long kanjiEntryId) {
        if (kanjiEntryId == null || kanjiEntryId <= 0) {
            return Collections.emptySet();
        }
        return new HashSet<>(flashcardRepository.findDeckIdsContainingKanji(userId, kanjiEntryId));
    }

    private String normalizeOptionalText(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
