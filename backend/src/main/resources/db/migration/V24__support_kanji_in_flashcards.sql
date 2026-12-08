-- ========================================================
-- Migration V24: Support Kanji flashcards in shared decks
-- ========================================================

SET NAMES utf8mb4;

ALTER TABLE flashcards
    DROP FOREIGN KEY fk_flashcards_entry;

ALTER TABLE flashcards
    ADD COLUMN card_type VARCHAR(20) NOT NULL DEFAULT 'WORD' AFTER deck_id,
    MODIFY COLUMN dictionary_entry_id BIGINT NULL,
    ADD COLUMN kanji_entry_id BIGINT NULL AFTER dictionary_entry_id,
    ADD INDEX idx_flashcards_kanji (kanji_entry_id),
    ADD CONSTRAINT uk_flashcard_deck_kanji UNIQUE (deck_id, kanji_entry_id),
    ADD CONSTRAINT fk_flashcards_entry
        FOREIGN KEY (dictionary_entry_id) REFERENCES dictionary_entries(id)
        ON DELETE RESTRICT,
    ADD CONSTRAINT fk_flashcards_kanji
        FOREIGN KEY (kanji_entry_id) REFERENCES kanji_entries(id)
        ON DELETE RESTRICT,
    ADD CONSTRAINT chk_flashcard_card_type CHECK (card_type IN ('WORD', 'KANJI'));

