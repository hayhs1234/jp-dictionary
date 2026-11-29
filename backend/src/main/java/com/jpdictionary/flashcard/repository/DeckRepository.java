package com.jpdictionary.flashcard.repository;

import com.jpdictionary.flashcard.entity.Deck;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.Optional;

@Repository
public interface DeckRepository extends JpaRepository<Deck, Long> {

    @Query("SELECT d FROM Deck d "
            + "LEFT JOIN FETCH d.sourceDeck sd "
            + "LEFT JOIN FETCH sd.user "
            + "WHERE d.user.id = :userId "
            + "ORDER BY d.updatedAt DESC, d.id DESC")
    List<Deck> findAllByUserIdOrderByUpdatedAtDescIdDesc(@Param("userId") Long userId);

    boolean existsByUserIdAndNameIgnoreCase(Long userId, String name);

    boolean existsByUserIdAndSourceDeckId(Long userId, Long sourceDeckId);

    Optional<Deck> findByUserIdAndSourceDeckId(Long userId, Long sourceDeckId);

    List<Deck> findAllByUserIdAndSourceDeckIdIn(Long userId, Collection<Long> sourceDeckIds);

    @Query("SELECT d FROM Deck d JOIN FETCH d.user WHERE d.id = :deckId AND d.isPublic = true")
    Optional<Deck> findPublicDeckWithAuthorById(@Param("deckId") Long deckId);

    @Query(
            value = "SELECT d FROM Deck d "
                    + "JOIN FETCH d.user u "
                    + "WHERE d.isPublic = true "
                    + "AND EXISTS (SELECT 1 FROM Flashcard f WHERE f.deck.id = d.id) "
                    + "AND (:keyword IS NULL OR :keyword = '' "
                    + "OR LOWER(d.name) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(COALESCE(d.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.displayName) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.username) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!')",
            countQuery = "SELECT COUNT(d) FROM Deck d "
                    + "JOIN d.user u "
                    + "WHERE d.isPublic = true "
                    + "AND EXISTS (SELECT 1 FROM Flashcard f WHERE f.deck.id = d.id) "
                    + "AND (:keyword IS NULL OR :keyword = '' "
                    + "OR LOWER(d.name) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(COALESCE(d.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.displayName) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.username) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!')"
    )
    Page<Deck> findPublicDecks(@Param("keyword") String keyword, Pageable pageable);

    @Query(
            value = "SELECT d FROM Deck d "
                    + "JOIN FETCH d.user u "
                    + "WHERE d.isPublic = true "
                    + "AND EXISTS (SELECT 1 FROM Flashcard f WHERE f.deck.id = d.id) "
                    + "AND (:keyword IS NULL OR :keyword = '' "
                    + "OR LOWER(d.name) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(COALESCE(d.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.displayName) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.username) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!') "
                    + "ORDER BY (SELECT COUNT(f2.id) FROM Flashcard f2 WHERE f2.deck.id = d.id) DESC, "
                    + "d.cloneCount DESC, d.updatedAt DESC, d.id DESC",
            countQuery = "SELECT COUNT(d) FROM Deck d "
                    + "JOIN d.user u "
                    + "WHERE d.isPublic = true "
                    + "AND EXISTS (SELECT 1 FROM Flashcard f WHERE f.deck.id = d.id) "
                    + "AND (:keyword IS NULL OR :keyword = '' "
                    + "OR LOWER(d.name) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(COALESCE(d.description, '')) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.displayName) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!' "
                    + "OR LOWER(u.username) LIKE LOWER(CONCAT('%', :keyword, '%')) ESCAPE '!')"
    )
    Page<Deck> findPublicDecksOrderByCardCount(@Param("keyword") String keyword, Pageable pageable);

    @Modifying
    @Query("UPDATE Deck d SET d.cloneCount = d.cloneCount + 1 WHERE d.id = :deckId")
    int incrementCloneCount(@Param("deckId") Long deckId);
}
