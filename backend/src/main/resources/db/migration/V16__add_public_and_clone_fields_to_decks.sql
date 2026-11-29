-- ========================================================
-- Migration V16: Add public visibility and clone tracking
-- fields to decks table
-- ========================================================

SET NAMES utf8mb4;

ALTER TABLE decks
    ADD COLUMN is_public BOOLEAN NOT NULL DEFAULT FALSE AFTER description,
    ADD COLUMN source_deck_id BIGINT NULL AFTER is_public,
    ADD COLUMN clone_count INT NOT NULL DEFAULT 0 AFTER source_deck_id,
    ADD INDEX idx_decks_public_updated (is_public, updated_at, id),
    ADD INDEX idx_decks_source_deck (source_deck_id),
    ADD CONSTRAINT fk_decks_source_deck
        FOREIGN KEY (source_deck_id) REFERENCES decks(id)
        ON DELETE SET NULL,
    ADD CONSTRAINT chk_decks_clone_count CHECK (clone_count >= 0);

