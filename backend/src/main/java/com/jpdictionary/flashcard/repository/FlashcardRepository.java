package com.jpdictionary.flashcard.repository;

import com.jpdictionary.flashcard.entity.Flashcard;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

@Repository
public interface FlashcardRepository extends JpaRepository<Flashcard, Long> {

    interface DeckCardCountProjection {
        Long getDeckId();

        long getCardCount();
    }

    boolean existsByDeckIdAndDictionaryEntryId(Long deckId, Long dictionaryEntryId);

    boolean existsByDeckIdAndKanjiEntryId(Long deckId, Long kanjiEntryId);

    Optional<Flashcard> findByDeckIdAndDictionaryEntryId(Long deckId, Long dictionaryEntryId);

    Optional<Flashcard> findByDeckIdAndKanjiEntryId(Long deckId, Long kanjiEntryId);

    @EntityGraph(attributePaths = {"kanjiEntry"})
    List<Flashcard> findAllByDeckIdOrderByCreatedAtDescIdDesc(Long deckId);

    long countByDeckId(Long deckId);

    @Query("SELECT f.deck.id AS deckId, COUNT(f.id) AS cardCount "
            + "FROM Flashcard f "
            + "WHERE f.deck.user.id = :userId "
            + "GROUP BY f.deck.id")
    List<DeckCardCountProjection> countCardsByUserId(@Param("userId") Long userId);

    @Query("SELECT f.deck.id AS deckId, COUNT(f.id) AS cardCount "
            + "FROM Flashcard f "
            + "WHERE f.deck.id IN :deckIds "
            + "GROUP BY f.deck.id")
    List<DeckCardCountProjection> countCardsByDeckIds(@Param("deckIds") Collection<Long> deckIds);

    @Query("SELECT f.deck.id "
            + "FROM Flashcard f "
            + "WHERE f.deck.user.id = :userId AND f.dictionaryEntry.id = :entryId")
    List<Long> findDeckIdsContainingEntry(@Param("userId") Long userId, @Param("entryId") Long entryId);

    @Query("SELECT f.deck.id "
            + "FROM Flashcard f "
            + "WHERE f.deck.user.id = :userId AND f.kanjiEntry.id = :kanjiEntryId")
    List<Long> findDeckIdsContainingKanji(@Param("userId") Long userId, @Param("kanjiEntryId") Long kanjiEntryId);
}
