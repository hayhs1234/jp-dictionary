-- ========================================================
-- Migration V26: Video Shadowing Schema
-- Tables: shadowing_videos, shadowing_segments, user_shadowing_history
-- ========================================================

SET NAMES utf8mb4;

-- 1. Cached YouTube videos & curated shadowing lessons
CREATE TABLE shadowing_videos (
    id BIGINT NOT NULL AUTO_INCREMENT,
    youtube_video_id VARCHAR(16) NOT NULL,
    title VARCHAR(255) NOT NULL,
    channel_name VARCHAR(150) NULL,
    thumbnail_url VARCHAR(500) NULL,
    duration_seconds INT NOT NULL DEFAULT 0,
    jlpt_level VARCHAR(10) NULL,
    transcript_source VARCHAR(24) NOT NULL,
    vi_translation_status VARCHAR(24) NOT NULL DEFAULT 'NONE',
    is_featured BOOLEAN NOT NULL DEFAULT FALSE,
    is_hidden BOOLEAN NOT NULL DEFAULT FALSE,
    created_by BIGINT NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_shadowing_videos_yt_id UNIQUE (youtube_video_id),
    CONSTRAINT chk_shadowing_videos_jlpt_level CHECK (
        jlpt_level IS NULL OR jlpt_level IN ('N5', 'N4', 'N3', 'N2', 'N1')
    ),
    CONSTRAINT chk_shadowing_videos_transcript_source CHECK (
        transcript_source IN ('YOUTUBE_MANUAL', 'YOUTUBE_AUTO', 'USER_UPLOAD', 'AI_WHISPER')
    ),
    CONSTRAINT chk_shadowing_videos_vi_status CHECK (
        vi_translation_status IN ('NONE', 'YOUTUBE_SUB', 'MACHINE_TRANSLATED')
    ),
    INDEX idx_shadowing_videos_featured_level (is_hidden, is_featured, jlpt_level, created_at),
    CONSTRAINT fk_shadowing_videos_created_by
        FOREIGN KEY (created_by) REFERENCES users(id)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 2. Synchronized Japanese/Vietnamese dialogue segments
CREATE TABLE shadowing_segments (
    id BIGINT NOT NULL AUTO_INCREMENT,
    video_id BIGINT NOT NULL,
    seq_index INT NOT NULL,
    start_ms INT NOT NULL,
    end_ms INT NOT NULL,
    text_ja TEXT NOT NULL,
    text_vi TEXT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_shadowing_segments_video_seq UNIQUE (video_id, seq_index),
    INDEX idx_shadowing_segments_video_time (video_id, start_ms),
    CONSTRAINT fk_shadowing_segments_video
        FOREIGN KEY (video_id) REFERENCES shadowing_videos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 3. Per-user practice history and resume position
CREATE TABLE user_shadowing_history (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    video_id BIGINT NOT NULL,
    last_position_ms INT NOT NULL DEFAULT 0,
    last_practiced_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_user_shadowing_history UNIQUE (user_id, video_id),
    INDEX idx_user_shadowing_history_recent (user_id, last_practiced_at DESC),
    CONSTRAINT fk_user_shadowing_history_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_user_shadowing_history_video
        FOREIGN KEY (video_id) REFERENCES shadowing_videos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

