-- ========================================================
-- Migration V28: User Feedback & In-App Notification Schema
-- Tables: feedbacks, notifications
-- ========================================================

SET NAMES utf8mb4;

-- 1. User feedback submitted to administrators
CREATE TABLE feedbacks (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    category VARCHAR(30) NOT NULL,
    title VARCHAR(150) NOT NULL,
    content TEXT NOT NULL,
    page_url VARCHAR(500) NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    admin_reply TEXT NULL,
    replied_by BIGINT NULL,
    replied_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
        ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT chk_feedbacks_category CHECK (
        category IN ('BUG', 'DATA_ERROR', 'FEATURE_REQUEST', 'OTHER')
    ),
    CONSTRAINT chk_feedbacks_status CHECK (
        status IN ('PENDING', 'IN_PROGRESS', 'RESOLVED')
    ),
    CONSTRAINT fk_feedbacks_user FOREIGN KEY (user_id)
        REFERENCES users (id) ON DELETE CASCADE,
    CONSTRAINT fk_feedbacks_replied_by FOREIGN KEY (replied_by)
        REFERENCES users (id) ON DELETE SET NULL,
    INDEX idx_feedbacks_user_created (user_id, created_at DESC),
    INDEX idx_feedbacks_status_category_created (status, category, created_at DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 2. Generic in-app notifications (reusable across features)
CREATE TABLE notifications (
    id BIGINT NOT NULL AUTO_INCREMENT,
    recipient_id BIGINT NOT NULL,
    type VARCHAR(50) NOT NULL,
    title VARCHAR(150) NOT NULL,
    message VARCHAR(500) NOT NULL,
    reference_type VARCHAR(50) NULL,
    reference_id BIGINT NULL,
    target_url VARCHAR(500) NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    read_at DATETIME(6) NULL,
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (id),
    CONSTRAINT fk_notifications_recipient FOREIGN KEY (recipient_id)
        REFERENCES users (id) ON DELETE CASCADE,
    INDEX idx_notifications_recipient_created (recipient_id, created_at DESC),
    INDEX idx_notifications_recipient_read (recipient_id, is_read),
    INDEX idx_notifications_reference (reference_type, reference_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

