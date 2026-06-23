<?php
require_once __DIR__ . '/../config/database.php';
$db = Database::getConnection();

$statements = [
    "ALTER TABLE `users` MODIFY COLUMN `role` ENUM('admin','staff','viewer','hr','tl') NOT NULL DEFAULT 'staff'",

    "CREATE TABLE IF NOT EXISTS `asset_requests` (
      `id`              INT(11)      NOT NULL AUTO_INCREMENT,
      `ticket_number`   VARCHAR(30)  NOT NULL UNIQUE,
      `user_id`         INT(11)      NOT NULL,
      `requestor_name`  VARCHAR(150) NOT NULL,
      `department`      VARCHAR(100) DEFAULT NULL,
      `position`        VARCHAR(100) DEFAULT NULL,
      `asset_type`      VARCHAR(150) NOT NULL,
      `asset_category`  VARCHAR(100) DEFAULT NULL,
      `quantity`        INT(11)      NOT NULL DEFAULT 1,
      `priority`        ENUM('low','medium','high','urgent') NOT NULL DEFAULT 'medium',
      `reason`          TEXT         NOT NULL,
      `date_needed`     DATE         DEFAULT NULL,
      `notes`           TEXT         DEFAULT NULL,
      `attachment_path` VARCHAR(255) DEFAULT NULL,
      `status`          ENUM('pending','approved','declined') NOT NULL DEFAULT 'pending',
      `admin_notes`     TEXT         DEFAULT NULL,
      `qty_approved`    INT(11)      DEFAULT NULL,
      `approved_by`     VARCHAR(150) DEFAULT NULL,
      `approved_at`     DATETIME     DEFAULT NULL,
      `created_at`      DATETIME     DEFAULT CURRENT_TIMESTAMP,
      `updated_at`      DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (`id`),
      KEY `idx_user_id` (`user_id`),
      KEY `idx_status`  (`status`),
      CONSTRAINT `fk_req_user` FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci",

    "CREATE TABLE IF NOT EXISTS `notifications` (
      `id`          INT(11)   NOT NULL AUTO_INCREMENT,
      `user_id`     INT(11)   NOT NULL,
      `message`     TEXT      NOT NULL,
      `link`        VARCHAR(255) DEFAULT NULL,
      `read_status` TINYINT(1)  NOT NULL DEFAULT 0,
      `created_at`  DATETIME    DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (`id`),
      KEY `idx_notif_user` (`user_id`),
      CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci"
];

foreach ($statements as $sql) {
    try {
        $db->exec($sql);
        echo "OK: " . substr(trim($sql), 0, 60) . "...\n";
    } catch (PDOException $e) {
        echo "ERR: " . $e->getMessage() . "\n";
    }
}
echo "Done.\n";
