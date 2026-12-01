-- --------------------------------------------------------
-- Host:                         librosandinos.com
-- Versión del servidor:         11.4.14-MariaDB - MariaDB Server
-- SO del servidor:              Linux
-- HeidiSQL Versión:             9.5.0.5196
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


-- Volcando estructura de base de datos para librosandinos_auth_sys
CREATE DATABASE IF NOT EXISTS `librosandinos_auth_sys` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `librosandinos_auth_sys`;

-- Volcando estructura para tabla librosandinos_auth_sys.auth_logs
DROP TABLE IF EXISTS `auth_logs`;
CREATE TABLE IF NOT EXISTS `auth_logs` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `evento` varchar(100) NOT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `fk_log_user` (`user_id`),
  KEY `fk_log_empresa` (`empresa_id`),
  CONSTRAINT `fk_log_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.empresas
DROP TABLE IF EXISTS `empresas`;
CREATE TABLE IF NOT EXISTS `empresas` (
  `empresa_id` int(11) NOT NULL,
  `razon_social` varchar(150) NOT NULL,
  `nombre_comercial` varchar(100) NOT NULL,
  `nit` varchar(20) NOT NULL,
  `email_contacto` varchar(100) DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`empresa_id`),
  UNIQUE KEY `nit` (`nit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.empresa_usuarios
DROP TABLE IF EXISTS `empresa_usuarios`;
CREATE TABLE IF NOT EXISTS `empresa_usuarios` (
  `empresa_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rol_id` int(11) NOT NULL,
  `puesto_personalizado` varchar(100) DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`empresa_id`,`user_id`,`rol_id`),
  KEY `fk_eu_user` (`user_id`),
  KEY `fk_eu_rol` (`rol_id`),
  CONSTRAINT `fk_eu_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_eu_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`rol_id`),
  CONSTRAINT `fk_eu_user` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.permissions
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `permission_id` int(11) NOT NULL AUTO_INCREMENT,
  `permission_key` varchar(100) NOT NULL,
  `modulo` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`permission_id`),
  UNIQUE KEY `permission_key` (`permission_key`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.roles
DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `rol_id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `group_id` int(11) NOT NULL,
  `nombre_rol` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`rol_id`),
  KEY `fk_roles_group` (`group_id`),
  KEY `fk_roles_empresa` (`empresa_id`),
  CONSTRAINT `fk_roles_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_roles_group` FOREIGN KEY (`group_id`) REFERENCES `role_groups` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.role_groups
DROP TABLE IF EXISTS `role_groups`;
CREATE TABLE IF NOT EXISTS `role_groups` (
  `group_id` int(11) NOT NULL,
  `nombre_grupo` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.role_permissions
DROP TABLE IF EXISTS `role_permissions`;
CREATE TABLE IF NOT EXISTS `role_permissions` (
  `rol_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`rol_id`,`permission_id`),
  KEY `fk_rp_permission` (`permission_id`),
  CONSTRAINT `fk_rp_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rp_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`rol_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.sys_audit_history
DROP TABLE IF EXISTS `sys_audit_history`;
CREATE TABLE IF NOT EXISTS `sys_audit_history` (
  `audit_id` int(11) NOT NULL AUTO_INCREMENT,
  `table_name` varchar(64) NOT NULL,
  `record_id` int(11) NOT NULL,
  `action_type` enum('UPDATE','DELETE') NOT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `changed_by` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT '127.0.0.1',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.sys_meta
DROP TABLE IF EXISTS `sys_meta`;
CREATE TABLE IF NOT EXISTS `sys_meta` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `shortname` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `valor_default` text DEFAULT NULL,
  `tipo_valor` varchar(30) DEFAULT 'string',
  `activo` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `shortname` (`shortname`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.sys_rules
DROP TABLE IF EXISTS `sys_rules`;
CREATE TABLE IF NOT EXISTS `sys_rules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tabla` varchar(64) NOT NULL,
  `campo` varchar(64) NOT NULL,
  `overrides` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`overrides`)),
  `activo` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.users_auth
DROP TABLE IF EXISTS `users_auth`;
CREATE TABLE IF NOT EXISTS `users_auth` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_global_admin` tinyint(1) DEFAULT 0,
  `sys_status` tinyint(1) DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.users_profile
DROP TABLE IF EXISTS `users_profile`;
CREATE TABLE IF NOT EXISTS `users_profile` (
  `profile_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para tabla librosandinos_auth_sys.user_permissions
DROP TABLE IF EXISTS `user_permissions`;
CREATE TABLE IF NOT EXISTS `user_permissions` (
  `permission_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `is_allowed` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`permission_id`,`user_id`,`empresa_id`),
  KEY `fk_up_user` (`user_id`),
  KEY `fk_up_empresa` (`empresa_id`),
  CONSTRAINT `fk_up_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_up_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_up_user` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- La exportación de datos fue deseleccionada.
-- Volcando estructura para vista librosandinos_auth_sys.vw_comparacion_sys_rules
DROP VIEW IF EXISTS `vw_comparacion_sys_rules`;
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vw_comparacion_sys_rules` (
	`base_datos` VARCHAR(64) NOT NULL COLLATE 'utf8mb3_general_ci',
	`tabla` VARCHAR(64) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`posicion` DECIMAL(21,0) NULL,
	`campo` VARCHAR(64) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`tipo_real` LONGTEXT NULL COLLATE 'utf8mb3_general_ci',
	`permite_null` VARCHAR(3) NULL COLLATE 'utf8mb3_general_ci',
	`valor_por_defecto` LONGTEXT NULL COLLATE 'utf8mb3_general_ci',
	`clave` VARCHAR(3) NULL COLLATE 'utf8mb3_general_ci',
	`atributos` VARCHAR(80) NULL COLLATE 'utf8mb3_general_ci',
	`regla_id` INT(11) NULL,
	`overrides` LONGTEXT NULL COLLATE 'utf8mb4_bin',
	`activo` TINYINT(4) NULL,
	`estado` VARCHAR(18) NULL COLLATE 'utf8mb4_general_ci'
) ENGINE=MyISAM;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_active_roles
DROP VIEW IF EXISTS `vw_user_active_roles`;
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vw_user_active_roles` (
	`empresa_id` INT(11) NOT NULL,
	`empresa_nombre` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`user_id` INT(11) NOT NULL,
	`email` VARCHAR(150) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`nombres` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`apellidos` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`rol_id` INT(11) NOT NULL,
	`nombre_rol` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`puesto_personalizado` VARCHAR(100) NULL COLLATE 'utf8mb4_unicode_ci'
) ENGINE=MyISAM;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_permissions_matrix
DROP VIEW IF EXISTS `vw_user_permissions_matrix`;
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vw_user_permissions_matrix` (
	`empresa_id` INT(11) NOT NULL,
	`user_id` INT(11) NOT NULL,
	`permission_key` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`granted` INT(4) NOT NULL
) ENGINE=MyISAM;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_empresas_delete
DROP TRIGGER IF EXISTS `trg_empresas_delete`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_empresas_delete` AFTER DELETE ON `empresas` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'empresas', OLD.empresa_id, 'DELETE',
        JSON_OBJECT('razon_social', OLD.razon_social, 'nit', OLD.nit),
        NULL,
        OLD.updated_by
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_empresas_update
DROP TRIGGER IF EXISTS `trg_empresas_update`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_empresas_update` AFTER UPDATE ON `empresas` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'empresas', NEW.empresa_id, 'UPDATE',
        JSON_OBJECT('razon_social', OLD.razon_social, 'nit', OLD.nit, 'sys_status', OLD.sys_status, 'deleted_at', OLD.deleted_at),
        JSON_OBJECT('razon_social', NEW.razon_social, 'nit', NEW.nit, 'sys_status', NEW.sys_status, 'deleted_at', NEW.deleted_at),
        NEW.updated_by
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_roles_delete
DROP TRIGGER IF EXISTS `trg_roles_delete`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_roles_delete` AFTER DELETE ON `roles` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'roles', OLD.rol_id, 'DELETE',
        JSON_OBJECT('nombre_rol', OLD.nombre_rol, 'group_id', OLD.group_id),
        NULL,
        OLD.updated_by
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_roles_update
DROP TRIGGER IF EXISTS `trg_roles_update`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_roles_update` AFTER UPDATE ON `roles` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'roles', NEW.rol_id, 'UPDATE',
        JSON_OBJECT('nombre_rol', OLD.nombre_rol, 'group_id', OLD.group_id, 'sys_status', OLD.sys_status, 'deleted_at', OLD.deleted_at),
        JSON_OBJECT('nombre_rol', NEW.nombre_rol, 'group_id', NEW.group_id, 'sys_status', NEW.sys_status, 'deleted_at', NEW.deleted_at),
        NEW.updated_by
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_role_permissions_delete
DROP TRIGGER IF EXISTS `trg_role_permissions_delete`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_role_permissions_delete` AFTER DELETE ON `role_permissions` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'role_permissions', OLD.rol_id, 'DELETE',
        JSON_OBJECT('rol_id', OLD.rol_id, 'permission_id', OLD.permission_id),
        NULL,
        NULL
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_role_permissions_insert
DROP TRIGGER IF EXISTS `trg_role_permissions_insert`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_role_permissions_insert` AFTER INSERT ON `role_permissions` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'role_permissions', NEW.rol_id, 'UPDATE',
        NULL,
        JSON_OBJECT('rol_id', NEW.rol_id, 'permission_id', NEW.permission_id),
        NULL
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_users_auth_update
DROP TRIGGER IF EXISTS `trg_users_auth_update`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER `trg_users_auth_update` AFTER UPDATE ON `users_auth` FOR EACH ROW BEGIN
    INSERT INTO sys_audit_history (table_name, record_id, action_type, old_values, new_values, changed_by)
    VALUES (
        'users_auth', NEW.user_id, 'UPDATE',
        JSON_OBJECT('email', OLD.email, 'sys_status', OLD.sys_status, 'is_global_admin', OLD.is_global_admin, 'deleted_at', OLD.deleted_at),
        JSON_OBJECT('email', NEW.email, 'sys_status', NEW.sys_status, 'is_global_admin', NEW.is_global_admin, 'deleted_at', NEW.deleted_at),
        NEW.updated_by
    );
END//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Volcando estructura para vista librosandinos_auth_sys.vw_comparacion_sys_rules
DROP VIEW IF EXISTS `vw_comparacion_sys_rules`;
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_comparacion_sys_rules`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_comparacion_sys_rules` AS select `c`.`TABLE_SCHEMA` AS `base_datos`,`c`.`TABLE_NAME` AS `tabla`,`c`.`ORDINAL_POSITION` AS `posicion`,`c`.`COLUMN_NAME` AS `campo`,`c`.`COLUMN_TYPE` AS `tipo_real`,`c`.`IS_NULLABLE` AS `permite_null`,`c`.`COLUMN_DEFAULT` AS `valor_por_defecto`,`c`.`COLUMN_KEY` AS `clave`,`c`.`EXTRA` AS `atributos`,`r`.`id` AS `regla_id`,`r`.`overrides` AS `overrides`,`r`.`activo` AS `activo`,case when `r`.`id` is null then 'SIN REGLA' when `r`.`activo` = 1 then 'CONFIGURADO' when `r`.`activo` = 0 then 'REGLA INACTIVA' else 'ESTADO DESCONOCIDO' end AS `estado` from (`information_schema`.`COLUMNS` `c` left join `librosandinos_auth_sys`.`sys_rules` `r` on(`r`.`tabla` = `c`.`TABLE_NAME` and `r`.`campo` = `c`.`COLUMN_NAME`)) where `c`.`TABLE_SCHEMA` = 'librosandinos_auth_sys' and `c`.`TABLE_NAME` <> 'sys_rules' union all select 'librosandinos_auth_sys' AS `base_datos`,`r`.`tabla` AS `tabla`,NULL AS `posicion`,`r`.`campo` AS `campo`,NULL AS `tipo_real`,NULL AS `permite_null`,NULL AS `valor_por_defecto`,NULL AS `clave`,NULL AS `atributos`,`r`.`id` AS `regla_id`,`r`.`overrides` AS `overrides`,`r`.`activo` AS `activo`,'REGLA SOBRANTE' AS `estado` from (`librosandinos_auth_sys`.`sys_rules` `r` left join `information_schema`.`COLUMNS` `c` on(`c`.`TABLE_SCHEMA` = 'librosandinos_auth_sys' and `c`.`TABLE_NAME` = `r`.`tabla` and `c`.`COLUMN_NAME` = `r`.`campo`)) where `c`.`COLUMN_NAME` is null;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_active_roles
DROP VIEW IF EXISTS `vw_user_active_roles`;
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_user_active_roles`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_user_active_roles` AS select `eu`.`empresa_id` AS `empresa_id`,`e`.`nombre_comercial` AS `empresa_nombre`,`ua`.`user_id` AS `user_id`,`ua`.`email` AS `email`,`up`.`nombres` AS `nombres`,`up`.`apellidos` AS `apellidos`,`r`.`rol_id` AS `rol_id`,`r`.`nombre_rol` AS `nombre_rol`,`eu`.`puesto_personalizado` AS `puesto_personalizado` from ((((`empresa_usuarios` `eu` join `empresas` `e` on(`eu`.`empresa_id` = `e`.`empresa_id`)) join `users_auth` `ua` on(`eu`.`user_id` = `ua`.`user_id`)) join `users_profile` `up` on(`ua`.`user_id` = `up`.`user_id`)) join `roles` `r` on(`eu`.`rol_id` = `r`.`rol_id`)) where `eu`.`sys_status` = 1 and `ua`.`sys_status` = 1 and `e`.`sys_status` = 1;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_permissions_matrix
DROP VIEW IF EXISTS `vw_user_permissions_matrix`;
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_user_permissions_matrix`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_user_permissions_matrix` AS select `eu`.`empresa_id` AS `empresa_id`,`eu`.`user_id` AS `user_id`,`p`.`permission_key` AS `permission_key`,1 AS `granted` from ((`empresa_usuarios` `eu` join `role_permissions` `rp` on(`eu`.`rol_id` = `rp`.`rol_id`)) join `permissions` `p` on(`rp`.`permission_id` = `p`.`permission_id`)) where `eu`.`sys_status` = 1 union select `up`.`empresa_id` AS `empresa_id`,`up`.`user_id` AS `user_id`,`p`.`permission_key` AS `permission_key`,`up`.`is_allowed` AS `granted` from (`user_permissions` `up` join `permissions` `p` on(`up`.`permission_id` = `p`.`permission_id`)) where `up`.`sys_status` = 1 and (`up`.`expires_at` is null or `up`.`expires_at` > current_timestamp());

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
