package com.jpdictionary.flashcard.entity;

import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.flashcard.enums.FlashcardType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(
        name = "flashcards",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uk_flashcard_deck_entry",
                        columnNames = {"deck_id", "dictionary_entry_id"}
                ),
                @UniqueConstraint(
                        name = "uk_flashcard_deck_kanji",
                        columnNames = {"deck_id", "kanji_entry_id"}
                )
        }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Flashcard {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "deck_id", nullable = false)
    private Deck deck;

    @Builder.Default
    @Enumerated(EnumType.STRING)
    @Column(name = "card_type", nullable = false, length = 20)
    private FlashcardType cardType = FlashcardType.WORD;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "dictionary_entry_id")
    private DictionaryEntry dictionaryEntry;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "kanji_entry_id")
    private KanjiEntry kanjiEntry;

    @Column(name = "next_review_at")
    private LocalDateTime nextReviewAt;

    @Builder.Default
    @Column(name = "interval_days", nullable = false)
    private Integer intervalDays = 0;

    @Builder.Default
    @Column(name = "ease_factor", nullable = false, precision = 5, scale = 2)
    private BigDecimal easeFactor = new BigDecimal("2.50");

    @Builder.Default
    @Column(name = "repetitions", nullable = false)
    private Integer repetitions = 0;

    @Column(name = "created_at", insertable = false, updatable = false)
    private LocalDateTime createdAt;

    @PrePersist
    @PreUpdate
    void validateCardTarget() {
        if (cardType == null) {
            cardType = kanjiEntry != null && dictionaryEntry == null
                    ? FlashcardType.KANJI
                    : FlashcardType.WORD;
        }
        boolean hasWord = dictionaryEntry != null;
        boolean hasKanji = kanjiEntry != null;
        if (cardType == FlashcardType.WORD && (!hasWord || hasKanji)) {
            throw new IllegalStateException("WORD flashcard requires dictionaryEntry only");
        }
        if (cardType == FlashcardType.KANJI && (!hasKanji || hasWord)) {
            throw new IllegalStateException("KANJI flashcard requires kanjiEntry only");
        }
    }
}
