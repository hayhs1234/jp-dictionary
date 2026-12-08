package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.ReviewCardRequest;
import com.jpdictionary.flashcard.dto.ReviewOverviewDto;
import com.jpdictionary.flashcard.dto.ReviewResultDto;
import com.jpdictionary.flashcard.dto.ReviewSessionDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.entity.ReviewLog;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.enums.ReviewRating;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.flashcard.repository.ReviewLogRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.Pageable;
import org.springframework.security.access.AccessDeniedException;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class FlashcardReviewServiceImplTest {

    @Mock
    private DeckRepository deckRepository;

    @Mock
    private FlashcardRepository flashcardRepository;

    @Mock
    private ReviewLogRepository reviewLogRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @InjectMocks
    private FlashcardReviewServiceImpl reviewService;

    private User owner;
    private User otherUser;
    private Deck ownerDeck;
    private Flashcard dueWordCard;
    private Flashcard newKanjiCard;
    private DictionarySearchIndex wordIndex;

    @BeforeEach
    void setUp() {
        owner = User.builder()
                .id(1L)
                .username("komorebi_user")
                .email("user@komorebi.jp")
                .role(Role.USER)
                .build();

        otherUser = User.builder()
                .id(2L)
                .username("other_user")
                .email("other@komorebi.jp")
                .role(Role.USER)
                .build();

        ownerDeck = Deck.builder()
                .id(10L)
                .user(owner)
                .name("Từ vựng N2")
                .build();

        DictionaryEntry wordEntry = DictionaryEntry.builder()
                .id(28L)
                .jlptLevel((byte) 2)
                .build();

        wordIndex = DictionarySearchIndex.builder()
                .entryId(28L)
                .jlptLevel((byte) 2)
                .primaryForm("木漏れ日")
                .primaryReading("こもれび")
                .primaryRomaji("komorebi")
                .primaryMeaning("ánh nắng lọt qua kẽ lá")
                .build();

        KanjiEntry kanjiEntry = KanjiEntry.builder()
                .id(45L)
                .characterText("桜")
                .hanViet("ANH")
                .onReadings("オウ")
                .kunReadings("さくら")
                .meaning("Hoa anh đào")
                .strokeCount(10)
                .jlptLevel("N3")
                .build();

        dueWordCard = Flashcard.builder()
                .id(100L)
                .deck(ownerDeck)
                .cardType(FlashcardType.WORD)
                .dictionaryEntry(wordEntry)
                .intervalDays(1)
                .repetitions(1)
                .easeFactor(new BigDecimal("2.50"))
                .nextReviewAt(LocalDateTime.now().minusHours(2))
                .build();

        newKanjiCard = Flashcard.builder()
                .id(101L)
                .deck(ownerDeck)
                .cardType(FlashcardType.KANJI)
                .kanjiEntry(kanjiEntry)
                .intervalDays(0)
                .repetitions(0)
                .easeFactor(new BigDecimal("2.50"))
                .nextReviewAt(null)
                .build();
    }

    @Test
    void getReviewOverviewAggregatesTotalsAcrossDecks() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(flashcardRepository.countCardsByUserId(1L))
                .thenReturn(List.of(cardCount(10L, 12L), cardCount(11L, 8L)));
        when(flashcardRepository.countSrsStatsByUserId(eq(1L), any(LocalDateTime.class)))
                .thenReturn(List.of(srsCount(10L, 3L, 4L), srsCount(11L, 2L, 1L)));
        when(reviewLogRepository.countReviewedSinceByUserId(eq(1L), any(LocalDateTime.class)))
                .thenReturn(7L);

        ReviewOverviewDto overview = reviewService.getReviewOverview("komorebi_user");

        assertEquals(20L, overview.getTotalCards());
        assertEquals(5L, overview.getDueCount());
        assertEquals(5L, overview.getNewCount());
        assertEquals(7L, overview.getReviewedTodayCount());
    }

    @Test
    void getReviewSessionLoadsDueThenNewCardsWithIntervalPreviews() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(flashcardRepository.findDueCardsByDeckId(eq(10L), any(LocalDateTime.class), any(Pageable.class)))
                .thenReturn(List.of(dueWordCard));
        when(flashcardRepository.findNewCardsByDeckId(eq(10L), any(Pageable.class)))
                .thenReturn(List.of(newKanjiCard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(wordIndex));
        when(flashcardRepository.countByDeckId(10L)).thenReturn(5L);
        when(flashcardRepository.countDueCardsByDeckId(eq(10L), any(LocalDateTime.class))).thenReturn(1L);
        when(flashcardRepository.countNewCardsByDeckId(10L)).thenReturn(1L);
        when(reviewLogRepository.countReviewedSinceByDeckId(eq(10L), any(LocalDateTime.class))).thenReturn(3L);

        ReviewSessionDto session = reviewService.getReviewSession("komorebi_user", 10L, true, 50, 20);

        assertEquals(10L, session.getDeckId());
        assertEquals("Từ vựng N2", session.getDeckName());
        assertEquals(5L, session.getTotalCards());
        assertEquals(1L, session.getDueCount());
        assertEquals(1L, session.getNewCount());
        assertEquals(3L, session.getReviewedTodayCount());
        assertEquals(2, session.getCards().size());
        assertEquals("木漏れ日", session.getCards().get(0).getFlashcard().getKanji());
        assertEquals("6 ngày", session.getCards().get(0).getIntervalPreviews().get(ReviewRating.GOOD));
        assertEquals("桜", session.getCards().get(1).getFlashcard().getKanji());
        assertEquals("4 ngày", session.getCards().get(1).getIntervalPreviews().get(ReviewRating.EASY));
    }

    @Test
    void submitReviewUpdatesFlashcardScheduleAndWritesReviewLog() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(flashcardRepository.findByIdAndDeckId(100L, 10L)).thenReturn(Optional.of(dueWordCard));
        when(flashcardRepository.save(any(Flashcard.class))).thenAnswer(inv -> inv.getArgument(0));
        when(dictionarySearchIndexRepository.findById(28L)).thenReturn(Optional.of(wordIndex));

        ReviewResultDto result = reviewService.submitReview(
                "komorebi_user",
                10L,
                100L,
                ReviewCardRequest.builder().rating(ReviewRating.GOOD).responseTimeMs(1450).build()
        );

        assertEquals(1, result.getPreviousIntervalDays());
        assertEquals(6, result.getNextIntervalDays());
        assertEquals(2, result.getFlashcard().getRepetitions());
        assertNotNull(result.getNextReviewAt());

        ArgumentCaptor<ReviewLog> logCaptor = ArgumentCaptor.forClass(ReviewLog.class);
        verify(reviewLogRepository).save(logCaptor.capture());
        ReviewLog savedLog = logCaptor.getValue();
        assertEquals(ReviewRating.GOOD, savedLog.getRating());
        assertEquals(1, savedLog.getPreviousIntervalDays());
        assertEquals(6, savedLog.getNextIntervalDays());
        assertEquals(1450, savedLog.getResponseTimeMs());
    }

    @Test
    void submitReviewValidatesOwnershipAndCardBelongsToDeck() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("other_user", "other_user"))
                .thenReturn(Optional.of(otherUser));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));

        assertThrows(AccessDeniedException.class, () -> reviewService.submitReview(
                "other_user",
                10L,
                100L,
                ReviewCardRequest.builder().rating(ReviewRating.GOOD).build()
        ));

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(flashcardRepository.findByIdAndDeckId(999L, 10L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> reviewService.submitReview(
                "komorebi_user",
                10L,
                999L,
                ReviewCardRequest.builder().rating(ReviewRating.GOOD).build()
        ));
    }

    private FlashcardRepository.DeckCardCountProjection cardCount(Long deckId, long count) {
        return new FlashcardRepository.DeckCardCountProjection() {
            @Override
            public Long getDeckId() {
                return deckId;
            }

            @Override
            public long getCardCount() {
                return count;
            }
        };
    }

    private FlashcardRepository.DeckSrsCountProjection srsCount(Long deckId, long dueCount, long newCount) {
        return new FlashcardRepository.DeckSrsCountProjection() {
            @Override
            public Long getDeckId() {
                return deckId;
            }

            @Override
            public Long getDueCount() {
                return dueCount;
            }

            @Override
            public Long getNewCount() {
                return newCount;
            }
        };
    }
}

