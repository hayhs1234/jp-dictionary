package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.DuplicateResourceException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.CloneDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.PublicDeckDetailDto;
import com.jpdictionary.flashcard.dto.PublicDeckPageDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class PublicDeckServiceImplTest {

    @Mock
    private DeckRepository deckRepository;

    @Mock
    private FlashcardRepository flashcardRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @InjectMocks
    private PublicDeckServiceImpl publicDeckService;

    private User author;
    private User learner;
    private Deck publicDeck;
    private DictionaryEntry entry;
    private DictionarySearchIndex entryIndex;
    private Flashcard sourceCard;

    @BeforeEach
    void setUp() {
        author = User.builder()
                .id(1L)
                .username("komorebi_author")
                .displayName("Minh Anh")
                .role(Role.USER)
                .build();

        learner = User.builder()
                .id(2L)
                .username("learner_b")
                .displayName("Ngọc Lan")
                .role(Role.USER)
                .build();

        publicDeck = Deck.builder()
                .id(10L)
                .user(author)
                .name("Từ vựng N2")
                .description("Các từ thiên nhiên")
                .isPublic(true)
                .cloneCount(3)
                .build();

        entry = DictionaryEntry.builder()
                .id(28L)
                .jlptLevel((byte) 2)
                .build();

        entryIndex = DictionarySearchIndex.builder()
                .entryId(28L)
                .jlptLevel((byte) 2)
                .primaryForm("木漏れ日")
                .primaryReading("こもれび")
                .primaryRomaji("komorebi")
                .primaryMeaning("ánh nắng lọt qua kẽ lá")
                .build();

        sourceCard = Flashcard.builder()
                .id(100L)
                .deck(publicDeck)
                .dictionaryEntry(entry)
                .intervalDays(14)
                .easeFactor(new BigDecimal("2.70"))
                .repetitions(4)
                .build();
    }

    @Test
    void getPublicDecksMapsAuthorAndClonedStatus() {
        Deck clonedByLearner = Deck.builder().id(55L).user(learner).sourceDeck(publicDeck).build();
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner_b", "learner_b"))
                .thenReturn(Optional.of(learner));
        when(deckRepository.findPublicDecks(eq("thiên nhiên"), any(Pageable.class)))
                .thenReturn(new PageImpl<>(List.of(publicDeck)));
        when(flashcardRepository.countCardsByDeckIds(List.of(10L)))
                .thenReturn(List.of(projection(10L, 12L)));
        when(deckRepository.findAllByUserIdAndSourceDeckIdIn(2L, List.of(10L)))
                .thenReturn(List.of(clonedByLearner));

        PublicDeckPageDto page = publicDeckService.getPublicDecks(
                "learner_b", "  thiên nhiên  ", "popular", 0, 12);

        assertEquals(1, page.getItems().size());
        assertEquals(12L, page.getItems().get(0).getCardCount());
        assertEquals("Minh Anh", page.getItems().get(0).getAuthorDisplayName());
        assertFalse(page.getItems().get(0).isOwner());
        assertTrue(page.getItems().get(0).isAlreadyCloned());
        assertEquals(55L, page.getItems().get(0).getClonedDeckId());
    }

    @Test
    void getPublicDeckDetailRejectsPrivateOrEmptyDeck() {
        when(deckRepository.findPublicDeckWithAuthorById(99L)).thenReturn(Optional.empty());
        assertThrows(ResourceNotFoundException.class,
                () -> publicDeckService.getPublicDeckDetail(null, 99L));

        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of());
        assertThrows(ResourceNotFoundException.class,
                () -> publicDeckService.getPublicDeckDetail(null, 10L));
    }

    @Test
    void getPublicDeckDetailReturnsPreviewCardsForGuests() {
        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(sourceCard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(entryIndex));

        PublicDeckDetailDto detail = publicDeckService.getPublicDeckDetail(null, 10L);

        assertEquals("Từ vựng N2", detail.getDeck().getName());
        assertFalse(detail.getDeck().isAlreadyCloned());
        assertEquals(1, detail.getFlashcards().size());
        assertEquals("木漏れ日", detail.getFlashcards().get(0).getKanji());
    }

    @Test
    @SuppressWarnings("unchecked")
    void clonePublicDeckCopiesCardsWithResetSrsAndResolvesNameCollision() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner_b", "learner_b"))
                .thenReturn(Optional.of(learner));
        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(deckRepository.existsByUserIdAndSourceDeckId(2L, 10L)).thenReturn(false);
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(sourceCard));
        when(deckRepository.existsByUserIdAndNameIgnoreCase(2L, "Từ vựng N2")).thenReturn(true);
        when(deckRepository.existsByUserIdAndNameIgnoreCase(2L, "Từ vựng N2 (Bản sao)")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(88L);
            return saved;
        });

        DeckSummaryDto result = publicDeckService.clonePublicDeck("learner_b", 10L, new CloneDeckRequest());

        assertEquals(88L, result.getId());
        assertEquals("Từ vựng N2 (Bản sao)", result.getName());
        assertFalse(result.isPublic());
        assertEquals(10L, result.getSourceDeckId());
        assertEquals(1L, result.getCardCount());

        ArgumentCaptor<List<Flashcard>> cardsCaptor = ArgumentCaptor.forClass(List.class);
        verify(flashcardRepository).saveAll(cardsCaptor.capture());
        Flashcard clonedCard = cardsCaptor.getValue().get(0);
        assertEquals(0, clonedCard.getIntervalDays());
        assertEquals(new BigDecimal("2.50"), clonedCard.getEaseFactor());
        assertEquals(0, clonedCard.getRepetitions());
        assertNull(clonedCard.getNextReviewAt());

        verify(deckRepository).incrementCloneCount(10L);
    }

    @Test
    void clonePublicDeckRejectsSelfCloneAndDuplicateClone() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_author", "komorebi_author"))
                .thenReturn(Optional.of(author));
        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));

        assertThrows(BadRequestException.class,
                () -> publicDeckService.clonePublicDeck("komorebi_author", 10L, null));

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner_b", "learner_b"))
                .thenReturn(Optional.of(learner));
        when(deckRepository.existsByUserIdAndSourceDeckId(2L, 10L)).thenReturn(true);

        assertThrows(DuplicateResourceException.class,
                () -> publicDeckService.clonePublicDeck("learner_b", 10L, null));
    }

    @Test
    @SuppressWarnings("unchecked")
    void publicDeckDetailAndCloneSupportKanjiFlashcards() {
        KanjiEntry sakura = KanjiEntry.builder()
                .id(45L)
                .characterText("桜")
                .strokeCount(10)
                .jlptLevel("N3")
                .hanViet("ANH (Hoa anh đào)")
                .onReadings("オウ")
                .kunReadings("さくら")
                .meaning("Hoa anh đào")
                .radicals("木")
                .build();
        Flashcard kanjiCard = Flashcard.builder()
                .id(101L)
                .deck(publicDeck)
                .cardType(FlashcardType.KANJI)
                .kanjiEntry(sakura)
                .intervalDays(7)
                .easeFactor(new BigDecimal("2.60"))
                .repetitions(2)
                .build();

        when(deckRepository.findPublicDeckWithAuthorById(10L)).thenReturn(Optional.of(publicDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L))
                .thenReturn(List.of(kanjiCard, sourceCard));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(entryIndex));

        PublicDeckDetailDto detail = publicDeckService.getPublicDeckDetail(null, 10L);
        assertEquals(2, detail.getFlashcards().size());
        assertEquals("KANJI", detail.getFlashcards().get(0).getCardType());
        assertEquals(45L, detail.getFlashcards().get(0).getKanjiEntryId());
        assertEquals("桜", detail.getFlashcards().get(0).getKanji());
        assertEquals("ANH (Hoa anh đào)", detail.getFlashcards().get(0).getHanViet());
        assertEquals(10, detail.getFlashcards().get(0).getStrokeCount());

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("learner_b", "learner_b"))
                .thenReturn(Optional.of(learner));
        when(deckRepository.existsByUserIdAndSourceDeckId(2L, 10L)).thenReturn(false);
        when(deckRepository.existsByUserIdAndNameIgnoreCase(2L, "Từ vựng N2")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(89L);
            return saved;
        });

        DeckSummaryDto cloned = publicDeckService.clonePublicDeck("learner_b", 10L, null);
        assertEquals(2L, cloned.getCardCount());

        ArgumentCaptor<List<Flashcard>> captor = ArgumentCaptor.forClass(List.class);
        verify(flashcardRepository).saveAll(captor.capture());
        List<Flashcard> savedCards = captor.getValue();
        assertEquals(FlashcardType.KANJI, savedCards.get(0).getCardType());
        assertEquals(sakura, savedCards.get(0).getKanjiEntry());
        assertNull(savedCards.get(0).getDictionaryEntry());
        assertEquals(0, savedCards.get(0).getIntervalDays());
        assertEquals(FlashcardType.WORD, savedCards.get(1).getCardType());
        assertEquals(entry, savedCards.get(1).getDictionaryEntry());
    }

    private FlashcardRepository.DeckCardCountProjection projection(Long deckId, long count) {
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
}

