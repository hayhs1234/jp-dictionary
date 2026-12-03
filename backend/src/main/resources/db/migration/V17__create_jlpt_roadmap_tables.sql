-- ========================================================
-- Migration V17: JLPT Roadmap Schema (N5-N1 extensible)
-- Tables: jlpt_topics, jlpt_topic_vocab_items, jlpt_topic_kanji_items,
--         jlpt_grammar_points, jlpt_grammar_examples, jlpt_quiz_questions,
--         user_jlpt_item_progress, user_jlpt_topic_quiz_results
-- ========================================================

SET NAMES utf8mb4;

-- 1. Roadmap topics / groups per JLPT level and skill type
CREATE TABLE jlpt_topics (
    id BIGINT NOT NULL AUTO_INCREMENT,
    code VARCHAR(60) NOT NULL,
    jlpt_level VARCHAR(10) NOT NULL,
    skill_type VARCHAR(20) NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NULL,
    display_order INT NOT NULL DEFAULT 0,
    estimated_minutes INT NOT NULL DEFAULT 15,
    is_published BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_jlpt_topics_code UNIQUE (code),
    CONSTRAINT chk_jlpt_topics_level CHECK (jlpt_level IN ('N5', 'N4', 'N3', 'N2', 'N1')),
    CONSTRAINT chk_jlpt_topics_skill CHECK (skill_type IN ('VOCAB', 'KANJI', 'GRAMMAR')),
    INDEX idx_jlpt_topics_level_skill (jlpt_level, skill_type, display_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 2. Curated vocabulary mapping per topic (reusing dictionary_entries)
CREATE TABLE jlpt_topic_vocab_items (
    id BIGINT NOT NULL AUTO_INCREMENT,
    topic_id BIGINT NOT NULL,
    dictionary_entry_id BIGINT NOT NULL,
    display_order INT NOT NULL DEFAULT 0,
    core_meaning_vi VARCHAR(255) NULL,
    usage_note VARCHAR(500) NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_jlpt_topic_vocab UNIQUE (topic_id, dictionary_entry_id),
    INDEX idx_jlpt_vocab_topic_order (topic_id, display_order),
    CONSTRAINT fk_jlpt_vocab_topic
        FOREIGN KEY (topic_id) REFERENCES jlpt_topics(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_jlpt_vocab_entry
        FOREIGN KEY (dictionary_entry_id) REFERENCES dictionary_entries(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 3. Curated kanji mapping per group (reusing kanji_entries)
CREATE TABLE jlpt_topic_kanji_items (
    id BIGINT NOT NULL AUTO_INCREMENT,
    topic_id BIGINT NOT NULL,
    kanji_entry_id BIGINT NOT NULL,
    display_order INT NOT NULL DEFAULT 0,
    mnemonic_note VARCHAR(500) NULL,
    sample_words VARCHAR(255) NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_jlpt_topic_kanji UNIQUE (topic_id, kanji_entry_id),
    INDEX idx_jlpt_kanji_topic_order (topic_id, display_order),
    CONSTRAINT fk_jlpt_kanji_topic
        FOREIGN KEY (topic_id) REFERENCES jlpt_topics(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_jlpt_kanji_entry
        FOREIGN KEY (kanji_entry_id) REFERENCES kanji_entries(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 4. Grammar points grouped by functional topic
CREATE TABLE jlpt_grammar_points (
    id BIGINT NOT NULL AUTO_INCREMENT,
    topic_id BIGINT NOT NULL,
    code VARCHAR(80) NOT NULL,
    jlpt_level VARCHAR(10) NOT NULL,
    pattern VARCHAR(150) NOT NULL,
    structure VARCHAR(255) NOT NULL,
    meaning VARCHAR(255) NOT NULL,
    explanation TEXT NOT NULL,
    common_mistakes TEXT NULL,
    display_order INT NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_jlpt_grammar_code UNIQUE (code),
    CONSTRAINT chk_jlpt_grammar_level CHECK (jlpt_level IN ('N5', 'N4', 'N3', 'N2', 'N1')),
    INDEX idx_jlpt_grammar_topic_order (topic_id, display_order),
    CONSTRAINT fk_jlpt_grammar_topic
        FOREIGN KEY (topic_id) REFERENCES jlpt_topics(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 5. Grammar example sentences
CREATE TABLE jlpt_grammar_examples (
    id BIGINT NOT NULL AUTO_INCREMENT,
    grammar_point_id BIGINT NOT NULL,
    japanese_text TEXT NOT NULL,
    reading_text TEXT NULL,
    vietnamese_translation TEXT NOT NULL,
    display_order INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    INDEX idx_jlpt_grammar_ex_point (grammar_point_id, display_order),
    CONSTRAINT fk_jlpt_grammar_ex_point
        FOREIGN KEY (grammar_point_id) REFERENCES jlpt_grammar_points(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 6. Curated quiz questions (primarily for grammar topics; optional for others)
CREATE TABLE jlpt_quiz_questions (
    id BIGINT NOT NULL AUTO_INCREMENT,
    topic_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    question_reading TEXT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option TINYINT NOT NULL,
    explanation TEXT NULL,
    display_order INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    CONSTRAINT chk_jlpt_quiz_correct_opt CHECK (correct_option BETWEEN 0 AND 3),
    INDEX idx_jlpt_quiz_topic_order (topic_id, display_order),
    CONSTRAINT fk_jlpt_quiz_topic
        FOREIGN KEY (topic_id) REFERENCES jlpt_topics(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 7. User per-item progress tracking
CREATE TABLE user_jlpt_item_progress (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    item_type VARCHAR(20) NOT NULL,
    item_id BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'LEARNED',
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_user_jlpt_item UNIQUE (user_id, item_type, item_id),
    CONSTRAINT chk_user_jlpt_item_type CHECK (item_type IN ('VOCAB', 'KANJI', 'GRAMMAR')),
    CONSTRAINT chk_user_jlpt_status CHECK (status IN ('LEARNING', 'LEARNED')),
    INDEX idx_user_jlpt_progress_user_type (user_id, item_type),
    CONSTRAINT fk_user_jlpt_progress_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 8. User per-topic quiz results
CREATE TABLE user_jlpt_topic_quiz_results (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    topic_id BIGINT NOT NULL,
    best_score INT NOT NULL DEFAULT 0,
    total_questions INT NOT NULL DEFAULT 0,
    passed BOOLEAN NOT NULL DEFAULT FALSE,
    last_attempted_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_user_jlpt_topic_quiz UNIQUE (user_id, topic_id),
    INDEX idx_user_jlpt_quiz_user (user_id),
    CONSTRAINT fk_user_jlpt_quiz_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_user_jlpt_quiz_topic
        FOREIGN KEY (topic_id) REFERENCES jlpt_topics(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

