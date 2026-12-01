-- =============================================================================
-- File: migrations/002_auth_devices_and_locations.sql
-- Version: 1.0.0
-- Modified by: GitHub Copilot
-- Modified: 2026-12-01
-- Purpose: Register Auth-Sys attendance devices and their physical locations.
-- Database: librosandinos_auth_sys
--
-- This is an additive migration: it does not drop tables or alter existing data.
-- Device tokens must be random high-entropy secrets (at least 32 random bytes),
-- shown only once, and stored by the application as HMAC-SHA-256 hashes using a
-- server-side secret kept outside the database. Support overlapping credentials
-- during rotation and revoke credentials individually. Never store biometric
-- images, fingerprints, face templates, or raw device tokens in this database.
-- =============================================================================

USE `librosandinos_auth_sys`;

CREATE TABLE IF NOT EXISTS `auth_device_locations` (
  `location_id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `location_code` varchar(32) DEFAULT NULL,
  `nombre` varchar(120) NOT NULL,
  `tipo` enum('sucursal','acceso','oficina','otro') NOT NULL DEFAULT 'acceso',
  `direccion` varchar(255) DEFAULT NULL,
  `ciudad` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `country_code` char(2) NOT NULL DEFAULT 'BO',
  `timezone` varchar(64) NOT NULL DEFAULT 'America/La_Paz',
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `geofence_radius_m` int(10) unsigned DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`location_id`),
  UNIQUE KEY `uq_auth_device_location_code` (`empresa_id`,`location_code`),
  KEY `idx_auth_device_locations_empresa_status` (`empresa_id`,`sys_status`),
  CONSTRAINT `fk_auth_device_locations_empresa`
    FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_auth_device_locations_created_by`
    FOREIGN KEY (`created_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_auth_device_locations_updated_by`
    FOREIGN KEY (`updated_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `auth_devices` (
  `device_id` int(11) NOT NULL AUTO_INCREMENT,
  `location_id` int(11) NOT NULL,
  `device_code` varchar(64) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `device_type` enum('tablet','mobile','terminal','other') NOT NULL DEFAULT 'tablet',
  `manufacturer` varchar(100) DEFAULT NULL,
  `model` varchar(100) DEFAULT NULL,
  `serial_number` varchar(128) DEFAULT NULL,
  `platform` varchar(80) DEFAULT NULL,
  `app_version` varchar(40) DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  `enrolled_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` timestamp NULL DEFAULT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`device_id`),
  UNIQUE KEY `uq_auth_devices_code` (`device_code`),
  UNIQUE KEY `uq_auth_devices_location_serial` (`location_id`,`serial_number`),
  KEY `idx_auth_devices_location_status` (`location_id`,`sys_status`),
  CONSTRAINT `fk_auth_devices_location`
    FOREIGN KEY (`location_id`) REFERENCES `auth_device_locations` (`location_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_auth_devices_created_by`
    FOREIGN KEY (`created_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Multiple credentials allow secure rotation without interrupting the device.
-- Store only the HMAC-SHA-256 digest; the raw token is issued once by the app.
CREATE TABLE IF NOT EXISTS `auth_device_credentials` (
  `credential_id` int(11) NOT NULL AUTO_INCREMENT,
  `device_id` int(11) NOT NULL,
  `token_hash` binary(32) NOT NULL,
  `token_hint` varchar(12) NOT NULL,
  `credential_label` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `revoked_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`credential_id`),
  UNIQUE KEY `uq_auth_device_credentials_hash` (`token_hash`),
  KEY `idx_auth_device_credentials_device_active` (`device_id`,`revoked_at`,`expires_at`),
  CONSTRAINT `fk_auth_device_credentials_device`
    FOREIGN KEY (`device_id`) REFERENCES `auth_devices` (`device_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_auth_device_credentials_created_by`
    FOREIGN KEY (`created_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_auth_device_credentials_revoked_by`
    FOREIGN KEY (`revoked_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
