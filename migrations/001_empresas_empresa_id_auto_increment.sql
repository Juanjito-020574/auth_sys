-- =============================================================================
-- File: migrations/001_empresas_empresa_id_auto_increment.sql
-- Version: 1.0.0
-- Modified by: GitHub Copilot
-- Modified: 2026-12-01
-- Purpose: Enable automatic IDs for newly inserted companies.
-- Existing IDs, including empresa_id = 0, remain unchanged.
-- Back up the database before applying this migration.
-- =============================================================================

ALTER TABLE `empresas`
  MODIFY COLUMN `empresa_id` INT(11) NOT NULL AUTO_INCREMENT;
