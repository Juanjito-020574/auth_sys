-- ================================================================
-- DB_RRHH.sql
-- Base de datos: librosandinos_auth_sys
-- Modificado por: GitHub Copilot
-- Versión: 1.0.2
-- Fecha: 2026-12-01
-- ================================================================

-- Complemento de Recursos Humanos para el personal interno de auth_sys.
-- Las demás empresas deben administrar su personal en sus propias bases.
--
-- ADVERTENCIA: este script elimina las tablas RRHH existentes y sus datos.
-- Ejecutar solo cuando se desee reiniciar por completo el módulo RRHH.

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `rrhh_asistencia_eventos`;
DROP TABLE IF EXISTS `rrhh_asignaciones`;
DROP TABLE IF EXISTS `rrhh_novedades`;
DROP TABLE IF EXISTS `rrhh_compensaciones`;
DROP TABLE IF EXISTS `rrhh_tareas`;
DROP TABLE IF EXISTS `rrhh_turnos`;
DROP TABLE IF EXISTS `rrhh_departamentos`;
DROP TABLE IF EXISTS `rrhh_puestos`;
DROP TABLE IF EXISTS `rrhh_empleados`;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE IF NOT EXISTS `rrhh_empleados` (
  `empleado_id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `codigo_empleado` varchar(32) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `tipo_documento` varchar(20) DEFAULT NULL,
  `numero_documento` varchar(32) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `genero` varchar(20) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `pais_codigo` char(2) NOT NULL DEFAULT 'BO',
  `curriculum_url` varchar(255) DEFAULT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `estado_laboral` enum('activo','suspendido','licencia','renuncia','despedido') NOT NULL DEFAULT 'activo',
  `fecha_ingreso` date NOT NULL,
  `fecha_retiro` date DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`empleado_id`),
  UNIQUE KEY `uq_rrhh_codigo_empresa` (`empresa_id`,`codigo_empleado`),
  UNIQUE KEY `uq_rrhh_documento_empresa` (`empresa_id`,`tipo_documento`,`numero_documento`),
  UNIQUE KEY `uq_rrhh_user_empresa` (`empresa_id`,`user_id`),
  KEY `idx_rrhh_empleado_estado` (`empresa_id`,`estado_laboral`,`sys_status`),
  CONSTRAINT `fk_rrhh_empleado_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_rrhh_empleado_user` FOREIGN KEY (`user_id`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_departamentos` (
  `departamento_id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`departamento_id`),
  UNIQUE KEY `uq_rrhh_departamento` (`empresa_id`,`nombre`),
  CONSTRAINT `fk_rrhh_departamento_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_puestos` (
  `puesto_id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`puesto_id`),
  UNIQUE KEY `uq_rrhh_puesto` (`empresa_id`,`nombre`),
  CONSTRAINT `fk_rrhh_puesto_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_asignaciones` (
  `asignacion_id` int(11) NOT NULL AUTO_INCREMENT,
  `empleado_id` int(11) NOT NULL,
  `departamento_id` int(11) DEFAULT NULL,
  `puesto_id` int(11) DEFAULT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`asignacion_id`),
  KEY `idx_rrhh_asignacion_empleado` (`empleado_id`,`fecha_inicio`,`fecha_fin`),
  KEY `idx_rrhh_asignacion_departamento` (`departamento_id`),
  KEY `idx_rrhh_asignacion_puesto` (`puesto_id`),
  CONSTRAINT `fk_rrhh_asignacion_empleado` FOREIGN KEY (`empleado_id`) REFERENCES `rrhh_empleados` (`empleado_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rrhh_asignacion_departamento` FOREIGN KEY (`departamento_id`) REFERENCES `rrhh_departamentos` (`departamento_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_rrhh_asignacion_puesto` FOREIGN KEY (`puesto_id`) REFERENCES `rrhh_puestos` (`puesto_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_turnos` (
  `turno_id` int(11) NOT NULL AUTO_INCREMENT,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `hora_entrada` time NOT NULL,
  `hora_salida` time NOT NULL,
  `tolerancia_minutos` int(11) NOT NULL DEFAULT 0,
  `horas_semanales` decimal(5,2) DEFAULT NULL,
  `sys_status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`turno_id`),
  UNIQUE KEY `uq_rrhh_turno` (`empresa_id`,`nombre`),
  CONSTRAINT `fk_rrhh_turno_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`empresa_id`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_asistencia_eventos` (
  `evento_id` int(11) NOT NULL AUTO_INCREMENT,
  `empleado_id` int(11) NOT NULL,
  `device_id` int(11) DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `tipo_evento` enum('entrada','salida','inicio_descanso','fin_descanso','otro') NOT NULL,
  `ocurrio_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `source_ip` varchar(45) DEFAULT NULL,
  `latitud` decimal(10,7) DEFAULT NULL,
  `longitud` decimal(10,7) DEFAULT NULL,
  `metodo_verificacion` enum('huella','rostro','pin','manual','otro') NOT NULL,
  `verificacion_exitosa` tinyint(1) NOT NULL DEFAULT 1,
  `corregido_por` int(11) DEFAULT NULL,
  `motivo_correccion` varchar(255) DEFAULT NULL,
  `observacion` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`evento_id`),
  KEY `idx_rrhh_asistencia_empleado_fecha` (`empleado_id`,`ocurrio_en`),
  KEY `idx_rrhh_asistencia_device_fecha` (`device_id`,`ocurrio_en`),
  KEY `idx_rrhh_asistencia_location_fecha` (`location_id`,`ocurrio_en`),
  CONSTRAINT `fk_rrhh_asistencia_empleado` FOREIGN KEY (`empleado_id`) REFERENCES `rrhh_empleados` (`empleado_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rrhh_asistencia_device` FOREIGN KEY (`device_id`) REFERENCES `auth_devices` (`device_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_rrhh_asistencia_location` FOREIGN KEY (`location_id`) REFERENCES `auth_device_locations` (`location_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_rrhh_asistencia_corregido` FOREIGN KEY (`corregido_por`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_novedades` (
  `novedad_id` int(11) NOT NULL AUTO_INCREMENT,
  `empleado_id` int(11) NOT NULL,
  `tipo_novedad` varchar(50) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('pendiente','aprobada','rechazada','cancelada') NOT NULL DEFAULT 'pendiente',
  `documento_url` varchar(255) DEFAULT NULL,
  `solicitado_por` int(11) DEFAULT NULL,
  `aprobado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`novedad_id`),
  KEY `idx_rrhh_novedad_empleado` (`empleado_id`,`fecha_inicio`,`estado`),
  CONSTRAINT `fk_rrhh_novedad_empleado` FOREIGN KEY (`empleado_id`) REFERENCES `rrhh_empleados` (`empleado_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rrhh_novedad_solicitado` FOREIGN KEY (`solicitado_por`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `fk_rrhh_novedad_aprobado` FOREIGN KEY (`aprobado_por`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_compensaciones` (
  `compensacion_id` int(11) NOT NULL AUTO_INCREMENT,
  `empleado_id` int(11) NOT NULL,
  `tipo_compensacion` enum('mensual','por_hora','por_dia','comision','otro') NOT NULL DEFAULT 'mensual',
  `monto` decimal(14,2) NOT NULL,
  `currency_code` char(3) NOT NULL DEFAULT 'BOB',
  `frecuencia_pago` enum('mensual','quincenal','semanal','por_hora','otro') NOT NULL DEFAULT 'mensual',
  `vigente_desde` date NOT NULL,
  `vigente_hasta` date DEFAULT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`compensacion_id`),
  KEY `idx_rrhh_compensacion_empleado` (`empleado_id`,`vigente_desde`,`vigente_hasta`),
  CONSTRAINT `fk_rrhh_compensacion_empleado` FOREIGN KEY (`empleado_id`) REFERENCES `rrhh_empleados` (`empleado_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rrhh_compensacion_created_by` FOREIGN KEY (`created_by`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `rrhh_tareas` (
  `tarea_id` int(11) NOT NULL AUTO_INCREMENT,
  `empleado_id` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_asignacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_limite` datetime DEFAULT NULL,
  `fecha_completado` datetime DEFAULT NULL,
  `prioridad` enum('baja','media','alta','critica') NOT NULL DEFAULT 'media',
  `estado` enum('pendiente','en_progreso','completada','cancelada') NOT NULL DEFAULT 'pendiente',
  `asignado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`tarea_id`),
  KEY `idx_rrhh_tarea_empleado_estado` (`empleado_id`,`estado`,`fecha_limite`),
  CONSTRAINT `fk_rrhh_tarea_empleado` FOREIGN KEY (`empleado_id`) REFERENCES `rrhh_empleados` (`empleado_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rrhh_tarea_asignado_por` FOREIGN KEY (`asignado_por`) REFERENCES `users_auth` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
