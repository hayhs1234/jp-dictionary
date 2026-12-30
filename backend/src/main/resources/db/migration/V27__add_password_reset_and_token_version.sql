-- ========================================================
-- Migration V27: Add token_version to users for global JWT
-- revocation on password reset and create password_resets
-- table for 3-step email OTP password reset flow
-- ========================================================

SET NAMES utf8mb4;

ALTER TABLE users
    ADD COLUMN token_version INT NOT NULL DEFAULT 0 AFTER is_active;

CREATE TABLE password_resets (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    email VARCHAR(255) NOT NULL,
    otp_hash VARCHAR(255) NULL,
    reset_token_hash VARCHAR(64) NULL,
    expires_at DATETIME(6) NOT NULL,
    reset_token_expires_at DATETIME(6) NULL,
    last_sent_at DATETIME(6) NOT NULL,
    attempt_count INT NOT NULL DEFAULT 0,
    resend_count INT NOT NULL DEFAULT 0,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT uk_password_resets_email UNIQUE (email),
    CONSTRAINT fk_password_resets_user FOREIGN KEY (user_id)
        REFERENCES users (id) ON DELETE CASCADE,
    INDEX idx_password_resets_expires_at (expires_at),
    INDEX idx_password_resets_reset_token_hash (reset_token_hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

