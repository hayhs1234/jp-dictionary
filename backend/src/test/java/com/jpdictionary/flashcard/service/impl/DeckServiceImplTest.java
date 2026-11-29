package com.jpdictionary.flashcard.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.DuplicateResourceException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionarySearchIndex;
import com.jpdictionary.dictionary.repository.DictionaryEntryRepository;
import com.jpdictionary.dictionary.repository.DictionarySearchIndexRepository;
import com.jpdictionary.flashcard.dto.AddFlashcardRequest;
import com.jpdictionary.flashcard.dto.CreateDeckRequest;
import com.jpdictionary.flashcard.dto.DeckSummaryDto;
import com.jpdictionary.flashcard.dto.FlashcardDto;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.access.AccessDeniedException;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class DeckServiceImplTest {

    @Mock
    private DeckRepository deckRepository;

    @Mock
    private FlashcardRepository flashcardRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private DictionaryEntryRepository dictionaryEntryRepository;

    @Mock
    private DictionarySearchIndexRepository dictionarySearchIndexRepository;

    @InjectMocks
    private DeckServiceImpl deckService;

    private User owner;
    private User otherUser;
    private Deck ownerDeck;
    private DictionaryEntry komorebiEntry;
    private DictionarySearchIndex komorebiIndex;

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
                .description("Các từ thường gặp")
                .build();

        komorebiEntry = DictionaryEntry.builder()
                .id(28L)
                .jlptLevel((byte) 2)
                .build();

        komorebiIndex = DictionarySearchIndex.builder()
                .entryId(28L)
                .jlptLevel((byte) 2)
                .primaryForm("木漏れ日")
                .primaryReading("こもれび")
                .primaryRomaji("komorebi")
                .primaryMeaning("ánh nắng lọt qua kẽ lá")
                .build();
    }

    @Test
    void getMyDecksComputesCountsAndContainsWordFlag() {
        Deck secondDeck = Deck.builder().id(11L).user(owner).name("JLPT N3").build();
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findAllByUserIdOrderByUpdatedAtDescIdDesc(1L))
                .thenReturn(List.of(ownerDeck, secondDeck));
        when(flashcardRepository.countCardsByUserId(1L))
                .thenReturn(List.of(projection(10L, 4L), projection(11L, 0L)));
        when(flashcardRepository.findDeckIdsContainingEntry(1L, 28L))
                .thenReturn(List.of(10L));

        List<DeckSummaryDto> decks = deckService.getMyDecks("komorebi_user", 28L);

        assertEquals(2, decks.size());
        assertEquals(4L, decks.get(0).getCardCount());
        assertTrue(decks.get(0).isContainsWord());
        assertEquals(0L, decks.get(1).getCardCount());
        assertFalse(decks.get(1).isContainsWord());
    }

    @Test
    void createDeckTrimsFieldsAndRejectsDuplicateName() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "Từ vựng N2")).thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> {
            Deck saved = inv.getArgument(0);
            saved.setId(15L);
            return saved;
        });

        DeckSummaryDto created = deckService.createDeck("komorebi_user", CreateDeckRequest.builder()
                .name("  Từ vựng N2  ")
                .description("   ")
                .build());

        assertEquals(15L, created.getId());
        assertEquals("Từ vựng N2", created.getName());
        assertNull(created.getDescription());
        assertEquals(0L, created.getCardCount());

        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "Từ vựng N2")).thenReturn(true);
        assertThrows(DuplicateResourceException.class, () -> deckService.createDeck("komorebi_user",
                CreateDeckRequest.builder().name("Từ vựng N2").build()));
    }

    @Test
    void addWordToDeckSavesCardWithDefaultSrsValues() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(dictionaryEntryRepository.findById(28L)).thenReturn(Optional.of(komorebiEntry));
        when(flashcardRepository.existsByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(false);
        when(flashcardRepository.save(any(Flashcard.class))).thenAnswer(inv -> {
            Flashcard card = inv.getArgument(0);
            card.setId(99L);
            return card;
        });
        when(dictionarySearchIndexRepository.findById(28L)).thenReturn(Optional.of(komorebiIndex));

        FlashcardDto dto = deckService.addWordToDeck("komorebi_user", 10L,
                AddFlashcardRequest.builder().dictionaryEntryId(28L).build());

        ArgumentCaptor<Flashcard> captor = ArgumentCaptor.forClass(Flashcard.class);
        verify(flashcardRepository).save(captor.capture());
        Flashcard persisted = captor.getValue();
        assertEquals(0, persisted.getIntervalDays());
        assertEquals(new BigDecimal("2.50"), persisted.getEaseFactor());
        assertEquals(0, persisted.getRepetitions());
        assertNull(persisted.getNextReviewAt());

        assertEquals(99L, dto.getId());
        assertEquals("木漏れ日", dto.getKanji());
        assertEquals("こもれび", dto.getHiragana());
        assertEquals("N2", dto.getJlptLevel());
    }

    @Test
    void addWordToDeckRejectsDuplicateCardAndUnauthorizedDeckAccess() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(dictionaryEntryRepository.findById(28L)).thenReturn(Optional.of(komorebiEntry));
        when(flashcardRepository.existsByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(true);

        assertThrows(DuplicateResourceException.class, () -> deckService.addWordToDeck(
                "komorebi_user", 10L, AddFlashcardRequest.builder().dictionaryEntryId(28L).build()));

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("other_user", "other_user"))
                .thenReturn(Optional.of(otherUser));
        assertThrows(AccessDeniedException.class, () -> deckService.addWordToDeck(
                "other_user", 10L, AddFlashcardRequest.builder().dictionaryEntryId(28L).build()));
    }

    @Test
    void getDeckFlashcardsAndRemoveWordValidateOwnership() {
        Flashcard card = Flashcard.builder()
                .id(77L)
                .deck(ownerDeck)
                .dictionaryEntry(komorebiEntry)
                .intervalDays(0)
                .easeFactor(new BigDecimal("2.50"))
                .repetitions(0)
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(10L)).thenReturn(List.of(card));
        when(dictionarySearchIndexRepository.findAllById(List.of(28L))).thenReturn(List.of(komorebiIndex));

        List<FlashcardDto> cards = deckService.getDeckFlashcards("komorebi_user", 10L);
        assertEquals(1, cards.size());
        assertEquals("ánh nắng lọt qua kẽ lá", cards.get(0).getPrimaryMeaning());

        when(flashcardRepository.findByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(Optional.of(card));
        deckService.removeWordFromDeck("komorebi_user", 10L, 28L);
        verify(flashcardRepository).delete(card);

        when(flashcardRepository.findByDeckIdAndDictionaryEntryId(10L, 999L)).thenReturn(Optional.empty());
        assertThrows(ResourceNotFoundException.class,
                () -> deckService.removeWordFromDeck("komorebi_user", 10L, 999L));
    }

    @Test
    void updateDeckVisibilityEnforcesNonEmptyAndNonClonedRules() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(flashcardRepository.countByDeckId(10L)).thenReturn(0L);

        assertThrows(BadRequestException.class,
                () -> deckService.updateDeckVisibility("komorebi_user", 10L, true));

        when(flashcardRepository.countByDeckId(10L)).thenReturn(2L);
        when(deckRepository.save(any(Deck.class))).thenAnswer(inv -> inv.getArgument(0));
        DeckSummaryDto published = deckService.updateDeckVisibility("komorebi_user", 10L, true);
        assertTrue(published.isPublic());

        Deck clonedDeck = Deck.builder()
                .id(20L)
                .user(owner)
                .name("Bản sao")
                .sourceDeck(ownerDeck)
                .build();
        when(deckRepository.findById(20L)).thenReturn(Optional.of(clonedDeck));
        when(flashcardRepository.countByDeckId(20L)).thenReturn(2L);

        assertThrows(BadRequestException.class,
                () -> deckService.updateDeckVisibility("komorebi_user", 20L, true));
    }

    @Test
    void removingLastCardFromPublicDeckAutomaticallyHidesDeck() {
        ownerDeck.setPublic(true);
        Flashcard card = Flashcard.builder()
                .id(77L)
                .deck(ownerDeck)
                .dictionaryEntry(komorebiEntry)
                .build();

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("komorebi_user", "komorebi_user"))
                .thenReturn(Optional.of(owner));
        when(deckRepository.findById(10L)).thenReturn(Optional.of(ownerDeck));
        when(flashcardRepository.findByDeckIdAndDictionaryEntryId(10L, 28L)).thenReturn(Optional.of(card));
        when(flashcardRepository.countByDeckId(10L)).thenReturn(0L);

        deckService.removeWordFromDeck("komorebi_user", 10L, 28L);

        assertFalse(ownerDeck.isPublic());
        verify(deckRepository).save(ownerDeck);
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

