-- Apply once after 020. Existing councils are not assigned fabricated audit history.
CREATE TABLE council_events (
 id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
 council_id BIGINT UNSIGNED NOT NULL,
 action ENUM('created','cancelled') NOT NULL,
 actor_user_id BIGINT UNSIGNED NULL,
 actor_name VARCHAR(150) NULL,
 detail LONGTEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK(JSON_VALID(detail)),
 created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 KEY idx_council_events(council_id,id),
 CONSTRAINT fk_council_events_council FOREIGN KEY(council_id) REFERENCES councils(id) ON DELETE RESTRICT,
 CONSTRAINT fk_council_events_actor FOREIGN KEY(actor_user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
