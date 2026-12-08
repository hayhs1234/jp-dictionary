package com.jpdictionary.flashcard.repository;

import com.jpdictionary.flashcard.entity.Flashcard;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Pageable;

@Repository
public interface FlashcardRepository extends JpaRepository<Flashcard, Long> {

    interface DeckCardCountProjection {
        Long getDeckId();

        long getCardCount();
    }

    interface DeckSrsCountProjection {
        Long getDeckId();

        Long getDueCount();

        Long getNewCount();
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

    @Query("SELECT f.deck.id AS deckId, "
            + "SUM(CASE WHEN f.nextReviewAt IS NOT NULL AND f.nextReviewAt <= :now THEN 1 ELSE 0 END) AS dueCount, "
            + "SUM(CASE WHEN f.nextReviewAt IS NULL THEN 1 ELSE 0 END) AS newCount "
            + "FROM Flashcard f "
            + "WHERE f.deck.user.id = :userId "
            + "GROUP BY f.deck.id")
    List<DeckSrsCountProjection> countSrsStatsByUserId(
            @Param("userId") Long userId,
            @Param("now") LocalDateTime now
    );

    @Query("SELECT COUNT(f) FROM Flashcard f "
            + "WHERE f.deck.id = :deckId AND f.nextReviewAt IS NOT NULL AND f.nextReviewAt <= :now")
    long countDueCardsByDeckId(@Param("deckId") Long deckId, @Param("now") LocalDateTime now);

    @Query("SELECT COUNT(f) FROM Flashcard f WHERE f.deck.id = :deckId AND f.nextReviewAt IS NULL")
    long countNewCardsByDeckId(@Param("deckId") Long deckId);

    @EntityGraph(attributePaths = {"kanjiEntry"})
    @Query("SELECT f FROM Flashcard f "
            + "WHERE f.deck.id = :deckId AND f.nextReviewAt IS NOT NULL AND f.nextReviewAt <= :now "
            + "ORDER BY f.nextReviewAt ASC, f.id ASC")
    List<Flashcard> findDueCardsByDeckId(
            @Param("deckId") Long deckId,
            @Param("now") LocalDateTime now,
            Pageable pageable
    );

    @EntityGraph(attributePaths = {"kanjiEntry"})
    @Query("SELECT f FROM Flashcard f "
            + "WHERE f.deck.id = :deckId AND f.nextReviewAt IS NULL "
            + "ORDER BY f.createdAt ASC, f.id ASC")
    List<Flashcard> findNewCardsByDeckId(@Param("deckId") Long deckId, Pageable pageable);

    @EntityGraph(attributePaths = {"deck", "deck.user", "dictionaryEntry", "kanjiEntry"})
    @Query("SELECT f FROM Flashcard f WHERE f.id = :id AND f.deck.id = :deckId")
    Optional<Flashcard> findByIdAndDeckId(@Param("id") Long id, @Param("deckId") Long deckId);
}
