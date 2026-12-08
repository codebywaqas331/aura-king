-- FR-KING AURA - MySQL / MariaDB schema
-- Host: Hostinger MySQL
-- Run once in phpMyAdmin or MySQL SQL runner.

CREATE TABLE IF NOT EXISTS app_config (
  id INT NOT NULL PRIMARY KEY,
  data JSON NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT app_config_single_row CHECK (id = 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS licenses (
  id VARCHAR(100) NOT NULL PRIMARY KEY,
  license_key VARCHAR(255) NOT NULL UNIQUE,
  full_name VARCHAR(200) NOT NULL DEFAULT '',
  phone VARCHAR(50) NOT NULL DEFAULT '',
  email VARCHAR(200) NOT NULL DEFAULT '',
  amount VARCHAR(100) NOT NULL DEFAULT '',
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  duration_label VARCHAR(50) NOT NULL DEFAULT '1 Month',
  expires_at DATETIME NULL,
  lifetime TINYINT(1) NOT NULL DEFAULT 0,
  max_devices INT NOT NULL DEFAULT 1,
  license_devices JSON NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT licenses_valid_status CHECK (status IN ('pending', 'approved', 'blocked')),
  CONSTRAINT licenses_positive_device_limit CHECK (max_devices >= 1),
  INDEX idx_licenses_status (status),
  INDEX idx_licenses_expires_at (expires_at),
  INDEX idx_licenses_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS signals (
  id VARCHAR(100) NOT NULL PRIMARY KEY,
  pair VARCHAR(100) NOT NULL,
  market VARCHAR(100) NULL,
  timer VARCHAR(50) NULL,
  mode VARCHAR(50) NULL,
  direction VARCHAR(20) NOT NULL,
  entry VARCHAR(100) NULL,
  expiry VARCHAR(100) NULL,
  accuracy VARCHAR(50) NULL,
  strength VARCHAR(50) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_signals_created_at (created_at),
  INDEX idx_signals_pair (pair)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO app_config (id, data)
VALUES (
  1,
  JSON_OBJECT(
    'apiKey', '',
    'recoveryEmail', '',
    'authMode', 'local',
    'allowMasterApiKeyBypass', false,
    'whatsappUrl', '',
    'telegramUrl', '',
    'phone', '',
    'developer', ''
  )
)
ON DUPLICATE KEY UPDATE id = VALUES(id);
