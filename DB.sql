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
CREATE DATABASE IF NOT EXISTS `librosandinos_auth_sys` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;
USE `librosandinos_auth_sys`;

-- Volcando estructura para tabla librosandinos_auth_sys.auth_logs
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

-- Volcando datos para la tabla librosandinos_auth_sys.auth_logs: ~5 rows (aproximadamente)
/*!40000 ALTER TABLE `auth_logs` DISABLE KEYS */;
INSERT INTO `auth_logs` (`log_id`, `user_id`, `empresa_id`, `ip_address`, `user_agent`, `evento`, `sys_status`, `created_at`) VALUES
	(1, 1, 1, '190.181.15.10', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'LOGIN_SUCCESS_GLOBAL_ADMIN', 1, '2026-11-08 13:41:25'),
	(2, 2, 1, '186.12.44.89', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', 'LOGIN_SUCCESS', 1, '2026-11-08 13:41:25'),
	(3, 37, 5, '201.220.8.12', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X)', 'PERMISSION_OVERRIDE_APPLIED', 1, '2026-11-08 13:41:25'),
	(4, NULL, NULL, '45.141.56.21', 'BadBot/1.0 (Scanner de seguridad anónimo)', 'LOGIN_FAILED_INVALID_CREDENTIALS', 1, '2026-11-08 13:41:25'),
	(5, 4, 1, '186.12.44.89', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', 'UNAUTHORIZED_ACTION_BLOCKED', 1, '2026-11-08 13:41:25');
/*!40000 ALTER TABLE `auth_logs` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.empresas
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

-- Volcando datos para la tabla librosandinos_auth_sys.empresas: ~25 rows (aproximadamente)
/*!40000 ALTER TABLE `empresas` DISABLE KEYS */;
INSERT INTO `empresas` (`empresa_id`, `razon_social`, `nombre_comercial`, `nit`, `email_contacto`, `sys_status`, `deleted_at`, `deleted_by`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
	(0, 'Infraestructura SaaS Global Sistemas Informatico JJ', 'Sysinjj SaaS', '000000000-0', 'superadmin@sysinjj.com', 1, NULL, NULL, '2026-11-22 11:18:05', '2026-11-22 11:18:50', NULL, NULL),
	(1, 'Constructora e Inmobiliaria El Roble S.A.S.', 'Constructora Roble', '900111222-1', 'gerencia@constructoraroble.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(2, 'Frigorífico y Matadero San Isidro S.A.', 'Frigorífico San Isidro', '900222333-2', 'operaciones@frigosanisidro.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(3, 'Carpintería y Muebles Finos Los Andes S.A.S.', 'CarpSys', '900333444-3', 'contacto@carpsys.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(4, 'Comercializadora Internacional Andina Ltda', 'ComexAndina', '900444555-4', 'info@comexandina.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(5, 'Panadería y Pastelería La Espiga de Oro S.A.S.', 'Panadería La Espiga', '900555666-5', 'ventas@laespigadeoro.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(6, 'Casino y Sala de Juegos Luxor Entertainment S.A.', 'Luxor Casino', '900666777-6', 'gerencia@luxorcasino.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(7, 'Servicios de Logística y Transporte de Carga Rápida S.A.', 'TransLogística Global', '900777888-7', 'logistica@translogistica.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(8, 'Clinica Odontológica Sonrisas Perfectas S.A.S.', 'Sonrisas Perfectas', '900888999-8', 'citas@sonrisasperfectas.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(9, 'Supermercados y Minimarkets El Ahorro Diario S.A.', 'Supermercados El Ahorro', '900999000-9', 'compras@elahorro.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(10, 'Hotel y Centro vacacional Paraíso Tropical S.A.S.', 'Hotel Paraíso', '901000111-0', 'reservas@hotelparaiso.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(11, 'Ferretería y Materiales de Construcción El Martillo S.A.', 'Ferretería El Martillo', '901111222-1', 'ventas@elmartillo.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(12, 'Agencia de Marketing Digital y Publicidad Kreativa S.A.S.', 'Kreativa Agency', '901222333-2', 'hello@kreativa.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(13, 'Estación de Servicios y Combustibles El Libertador S.A.', 'EDS El Libertador', '901333444-3', 'combustibles@libertador.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(14, 'Laboratorio Clínico y Biología Molecular Bios análisis S.A.', 'Bios Análisis', '901444555-4', 'lab@biosanalisis.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(15, 'Compañía de Seguridad Privada y Vigilancia Centinela Ltda', 'Seguridad Centinela', '901555666-5', 'operaciones@centinela.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(16, 'Empresa de Acueducto, Aseo y Alcantarillado municipal S.A. E.S.P.', 'Acueducto Municipal', '901666777-6', 'pqrs@acueductomunicipal.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(17, 'Restaurante de Comida Típica y Asados El Fogón Paisa S.A.S.', 'El Fogón Paisa', '901777888-7', 'reservas@fogonpaisa.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(18, 'Textiles y Confecciones de Moda Juvenil ModaExpress S.A.', 'ModaExpress', '901888999-8', 'produccion@modaexpress.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(19, 'Empresa de Desarrollo de Software y Consultoría TechSolutions S.A.S.', 'TechSolutions', '901999000-9', 'dev@techsolutions.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(20, 'Droguerías y Farmacias Económicas de la Salud S.A.', 'Farmacias Salud', '902000111-0', 'farma@salud.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(21, 'Distribuidora de Repuestos y Autopartes El Motor S.A.S.', 'Autopartes El Motor', '902111222-1', 'repuestos@elmotor.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(22, 'Colegio Bilingüe de Educación Integral Altamira S.A.S.', 'Colegio Altamira', '902222333-2', 'secretaria@altamira.edu.co', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(23, 'Empresa de Fumigación, Control de Plagas y Jardinería VerdeS.A.', 'Verde Control', '902333444-3', 'info@verdecontrol.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(24, 'Lavandería Industrial y Tintorería SecoClean S.A.S.', 'SecoClean', '902444555-4', 'lavanderia@secoclean.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL),
	(25, 'Minera y Extracción de Minerales Metálicos El Dorado S.A.', 'Minera El Dorado', '902555666-5', 'operaciones@mineraeldorado.com', 1, NULL, NULL, '2026-11-08 12:18:44', '2026-11-08 12:18:44', NULL, NULL);
/*!40000 ALTER TABLE `empresas` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.empresa_usuarios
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

-- Volcando datos para la tabla librosandinos_auth_sys.empresa_usuarios: ~53 rows (aproximadamente)
/*!40000 ALTER TABLE `empresa_usuarios` DISABLE KEYS */;
INSERT INTO `empresa_usuarios` (`empresa_id`, `user_id`, `rol_id`, `puesto_personalizado`, `sys_status`, `created_at`) VALUES
	(0, 1, 100, 'Super Administrador del SaaS', 1, '2026-11-08 13:15:05'),
	(1, 2, 1100, 'Gerente General de Construcción', 1, '2026-11-08 13:15:05'),
	(1, 3, 2100, 'Contador Principal', 1, '2026-11-08 13:15:05'),
	(1, 4, 5000, 'Director de Obras Civiles', 1, '2026-11-08 13:15:05'),
	(1, 5, 5200, 'Almacenista de Bodega Principal', 1, '2026-11-08 13:15:05'),
	(1, 6, 4100, 'Jefe de Talento Humano', 1, '2026-11-08 13:15:05'),
	(1, 7, 4500, 'Guarda de Seguridad de Obra', 1, '2026-11-08 13:15:05'),
	(1, 8, 4400, 'Auxiliar de Aseo Locativo', 1, '2026-11-08 13:15:05'),
	(1, 9, 5600, 'Ayudante de Construcción / Oficial Raso', 1, '2026-11-08 13:15:05'),
	(2, 10, 1100, 'Gerente de Frigorífico', 1, '2026-11-08 13:15:05'),
	(2, 11, 2100, 'Contador de Planta', 1, '2026-11-08 13:15:05'),
	(2, 12, 5300, 'Operario Especializado de Línea', 1, '2026-11-08 13:15:05'),
	(2, 13, 5100, 'Jefe de Despachos y Carga', 1, '2026-11-08 13:15:05'),
	(2, 14, 5500, 'Inspector de Calidad Cárnica', 1, '2026-11-08 13:15:05'),
	(2, 15, 6400, 'Vendedor de Carnes al por Mayor', 1, '2026-11-08 13:15:05'),
	(2, 16, 4500, 'Vigilante de Portón Frigorífico', 1, '2026-11-08 13:15:05'),
	(2, 17, 4400, 'Personal de Limpieza e Higiene', 1, '2026-11-08 13:15:05'),
	(3, 18, 1100, 'Gerente Propietario CarpSys', 1, '2026-11-08 13:15:06'),
	(3, 19, 2100, 'Contador Externo Autorizado', 1, '2026-11-08 13:15:06'),
	(3, 20, 5300, 'Maestro Carpintero Senior', 1, '2026-11-08 13:15:06'),
	(3, 21, 6400, 'Asesor Comercial de Muebles', 1, '2026-11-08 13:15:06'),
	(3, 22, 5200, 'Bodeguero de Maderas e Insumos', 1, '2026-11-08 13:15:06'),
	(3, 23, 4200, 'Analista de Personal', 1, '2026-11-08 13:15:06'),
	(3, 24, 4400, 'Aseo y Mantenimiento', 1, '2026-11-08 13:15:06'),
	(3, 25, 5600, 'Ayudante de Taller', 1, '2026-11-08 13:15:06'),
	(4, 26, 1100, 'Director General C.I.', 1, '2026-11-08 13:15:06'),
	(4, 27, 2100, 'Contador Financiero', 1, '2026-11-08 13:15:06'),
	(4, 28, 6200, 'Ejecutivo de Comercio Exterior', 1, '2026-11-08 13:15:06'),
	(4, 29, 5100, 'Jefe de Logística Internacional', 1, '2026-11-08 13:15:06'),
	(4, 30, 2300, 'Especialista en Aduanas', 1, '2026-11-08 13:15:06'),
	(4, 31, 4100, 'Gerente de RRHH', 1, '2026-11-08 13:15:06'),
	(4, 32, 4400, 'Servicios Generales', 1, '2026-11-08 13:15:06'),
	(4, 33, 8000, 'Director de Sistemas IT', 1, '2026-11-08 13:15:06'),
	(5, 34, 1100, 'Propietario Gerente', 1, '2026-11-08 13:15:06'),
	(5, 35, 2100, 'Contador', 1, '2026-11-08 13:15:06'),
	(5, 36, 5300, 'Maestro Panadero / Pastelero', 1, '2026-11-08 13:15:06'),
	(5, 37, 6300, 'Cajera Principal de Mostrador', 1, '2026-11-08 13:15:06'),
	(5, 38, 5600, 'Repartidor de Pan en Ruta', 1, '2026-11-08 13:15:06'),
	(5, 39, 4400, 'Aseo de Hornos y Local', 1, '2026-11-08 13:15:06'),
	(5, 40, 5600, 'Ayudante de Amasado', 1, '2026-11-08 13:15:06'),
	(7, 48, 1100, 'Gerente de Transporte', 1, '2026-11-08 13:15:07'),
	(7, 49, 2100, 'Contador de Flota', 1, '2026-11-08 13:15:07'),
	(7, 50, 5100, 'Jefe de Tráfico y Rutas', 1, '2026-11-08 13:15:07'),
	(7, 51, 5300, 'Conductor de Tractomula', 1, '2026-11-08 13:15:07'),
	(7, 52, 5400, 'Mecánico de Patio y Taller', 1, '2026-11-08 13:15:07'),
	(7, 53, 4200, 'Gestor de Conductores', 1, '2026-11-08 13:15:07'),
	(7, 54, 4400, 'Aseo de Oficinas', 1, '2026-11-08 13:15:07'),
	(8, 55, 1100, 'Director Médico Gerente', 1, '2026-11-08 13:15:07'),
	(8, 56, 2100, 'Contador Clínico', 1, '2026-11-08 13:15:07'),
	(8, 57, 5300, 'Odontólogo Especialista', 1, '2026-11-08 13:15:07'),
	(8, 58, 4300, 'Recepcionista y Citas', 1, '2026-11-08 13:15:07'),
	(8, 59, 5600, 'Auxiliar de Higiene Oral', 1, '2026-11-08 13:15:07'),
	(8, 60, 4400, 'Esterilización y Aseo', 1, '2026-11-08 13:15:07');
/*!40000 ALTER TABLE `empresa_usuarios` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.permissions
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

-- Volcando datos para la tabla librosandinos_auth_sys.permissions: ~16 rows (aproximadamente)
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` (`permission_id`, `permission_key`, `modulo`, `descripcion`, `sys_status`, `created_at`) VALUES
	(1, 'sys.admin.global', 'Seguridad', 'Acceso total e irrestricto a la configuración global del SaaS.', 1, '2026-11-08 12:58:01'),
	(2, 'users.create', 'Seguridad', 'Crear y dar alta a nuevos usuarios en el sistema.', 1, '2026-11-08 12:58:01'),
	(3, 'users.edit', 'Seguridad', 'Modificar datos de perfiles y credenciales de usuario.', 1, '2026-11-08 12:58:01'),
	(4, 'users.delete', 'Seguridad', 'Suspender o eliminar usuarios del sistema.', 1, '2026-11-08 12:58:01'),
	(5, 'roles.assign', 'Seguridad', 'Asignar o cambiar roles y puestos personalizados a los usuarios.', 1, '2026-11-08 12:58:01'),
	(6, 'tenants.create', 'Empresas', 'Registrar nuevas empresas o sucursales en el ecosistema.', 1, '2026-11-08 12:58:01'),
	(7, 'tenants.edit', 'Empresas', 'Modificar datos fiscales y comerciales de las empresas.', 1, '2026-11-08 12:58:01'),
	(8, 'tenants.view', 'Empresas', 'Visualizar listados y detalles de las empresas clientes.', 1, '2026-11-08 12:58:01'),
	(9, 'finance.budgets.manage', 'Finanzas', 'Crear, aprobar y modificar presupuestos corporativos.', 1, '2026-11-08 12:58:01'),
	(10, 'finance.reports.view', 'Finanzas', 'Visualizar estados financieros oficiales y balances.', 1, '2026-11-08 12:58:01'),
	(11, 'accounting.entries.create', 'Contabilidad', 'Registrar asientos contables y causación de gastos.', 1, '2026-11-08 12:58:01'),
	(12, 'accounting.close', 'Contabilidad', 'Ejecutar cierres contables mensuales y anuales.', 1, '2026-11-08 12:58:01'),
	(13, 'treasury.banks.manage', 'Tesorería', 'Gestionar cuentas bancarias, transferencias y pagos a proveedores.', 1, '2026-11-08 12:58:01'),
	(14, 'invoices.create', 'Facturación', 'Emitir facturas electrónicas, notas crédito y documentos fiscales.', 1, '2026-11-08 12:58:01'),
	(15, 'invoices.void', 'Facturación', 'Anular o revocar facturas electrónicas emitidas.', 1, '2026-11-08 12:58:01'),
	(16, 'audit.forensic.view', 'Auditoría', 'Acceso de lectura forense a la bitácora de cambios y logs del sistema.', 1, '2026-11-08 12:58:01'),
	(17, 'legal.contracts.manage', 'Legal', 'Elaborar, registrar y firmar contratos corporativos y laborales.', 1, '2026-11-08 12:58:01'),
	(18, 'compliance.monitor', 'Cumplimiento', 'Monitorear alertas de riesgo, fraude o normativas legales.', 1, '2026-11-08 12:58:01'),
	(19, 'hr.payroll.calculate', 'RRHH', 'Calcular y liquidar nóminas, sueldos y prestaciones sociales.', 1, '2026-11-08 12:58:01'),
	(20, 'hr.hiring.approve', 'RRHH', 'Aprobar contrataciones de nuevo personal y altas laborales.', 1, '2026-11-08 12:58:01'),
	(21, 'admin.facilities.manage', 'Administración', 'Gestionar compras de oficina, servicios generales y mantenimiento locativo.', 1, '2026-11-08 12:58:01'),
	(22, 'security.gates.control', 'Administración', 'Controlar garitas, accesos físicos, bitácoras de portería y CCTV.', 1, '2026-11-08 12:58:01'),
	(23, 'operations.plant.manage', 'Operaciones', 'Dirigir líneas de producción, plantas, talleres o centros operativos.', 1, '2026-11-08 12:58:01'),
	(24, 'logistics.inventory.manage', 'Logística', 'Controlar entradas, salidas y conteos físicos de inventario en bodegas.', 1, '2026-11-08 12:58:01'),
	(25, 'logistics.fleet.dispatch', 'Logística', 'Coordinar rutas de transporte, despachos y flotas de entrega.', 1, '2026-11-08 12:58:01'),
	(26, 'production.quality.inspect', 'Producción', 'Inspeccionar lotes de producción y certificar control de calidad.', 1, '2026-11-08 12:58:01'),
	(27, 'production.tasks.execute', 'Operaciones', 'Ejecutar tareas operativas básicas de piso (ej. obreros, operarios, auxiliares).', 1, '2026-11-08 12:58:01'),
	(28, 'sales.strategy.manage', 'Comercial', 'Definir listas de precios, descuentos globales y estrategias comerciales.', 1, '2026-11-08 12:58:01'),
	(29, 'pos.register.open', 'Punto de Venta', 'Abrir y cerrar cajas registradoras y puntos de venta (POS).', 1, '2026-11-08 12:58:01'),
	(30, 'sales.quotes.create', 'Comercial', 'Emitir cotizaciones corporativas y cerrar contratos de venta.', 1, '2026-11-08 12:58:01'),
	(31, 'pos.sales.execute', 'Punto de Venta', 'Cobrar y registrar transacciones directamente en caja o mesones.', 1, '2026-11-08 12:58:01'),
	(32, 'customers.service.manage', 'Comercial', 'Gestionar reclamaciones, devoluciones y atención al cliente (PQR).', 1, '2026-11-08 12:58:01'),
	(33, 'marketing.campaigns.manage', 'Marketing', 'Diseñar campañas publicitarias y gestionar presupuestos de pauta.', 1, '2026-11-08 12:58:01'),
	(34, 'marketing.content.publish', 'Marketing', 'Publicar contenidos en redes sociales y canales digitales.', 1, '2026-11-08 12:58:01'),
	(35, 'it.infrastructure.manage', 'Tecnología', 'Gestionar servidores, redes de datos, ciberseguridad y respaldos.', 1, '2026-11-08 12:58:01'),
	(36, 'it.helpdesk.execute', 'Tecnología', 'Brindar soporte técnico y asistencia de mesón a usuarios internos.', 1, '2026-11-08 12:58:01');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.roles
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

-- Volcando datos para la tabla librosandinos_auth_sys.roles: ~38 rows (aproximadamente)
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` (`rol_id`, `empresa_id`, `group_id`, `nombre_rol`, `descripcion`, `sys_status`, `deleted_at`, `deleted_by`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
	(100, NULL, 0, 'Super Administrador Global', 'Control absoluto de todo el ecosistema multiservicio y bases de datos principales.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(200, NULL, 0, 'Desarrollador Backend / DevOps Senior', 'Ingeniero encargado de despliegues, infraestructura cloud y seguridad de APIs.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(300, NULL, 0, 'Soporte Técnico de Nivel 3 (SaaS)', 'Especialista en resolución de fallas críticas en los microservicios clientes.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(1000, NULL, 1, 'Propietario / Socio Mayoritario', 'Acceso supremo a dividendos, actas de asamblea y configuración legal principal.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(1100, NULL, 1, 'Gerente General / Director Ejecutivo (CEO)', 'Máxima autoridad ejecutiva y representante legal de la empresa cliente.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(1200, NULL, 1, 'Director de Operaciones (COO)', 'Dirección transversal de la cadena de valor, producción y logística corporativa.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(1300, NULL, 1, 'Director de Estrategia y Expansión', 'Planificación de nuevos mercados, sucursales y líneas comerciales.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2000, NULL, 2, 'Gerente Financiero (CFO)', 'Control estratégico de presupuestos, inversiones y flujos de caja corporativos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2100, NULL, 2, 'Contador General', 'Emisión de estados financieros oficiales, declaraciones de impuestos y cierres contables.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2200, NULL, 2, 'Tesorero / Encargado de Bancos', 'Gestión de liquidez, cuentas bancarias, pagos a proveedores y caja menor.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2300, NULL, 2, 'Facturador Electrónico / Fiscal', 'Emisión, validación y control de comprobantes fiscales y facturación digital.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2400, NULL, 2, 'Auxiliar Contable y de Costos', 'Causación de facturas, asientos rutinarios y cálculo de costos operativos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(2500, NULL, 2, 'Auditor Financiero Interno', 'Verificación periódica de libros contables y conciliaciones bancarias.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(3000, NULL, 3, 'Revisor Fiscal / Auditor General', 'Independiente con privilegios de lectura forense total sobre operaciones y finanzas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(3100, NULL, 3, 'Asesor Legal / Abogado Corporativo', 'Elaboración de contratos, representación jurídica y litigios laborales.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(3200, NULL, 3, 'Oficial de Cumplimiento (Compliance)', 'Prevención de lavado de activos y control normativo interno.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4000, NULL, 4, 'Gerente Administrativo', 'Coordinación de instalaciones físicas, compras generales y servicios internos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4100, NULL, 4, 'Director de Recursos Humanos', 'Estrategia de clima laboral, cultura organizacional y políticas de personal.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4200, NULL, 4, 'Analista de Selección y Nómina', 'Reclutamiento de personal, entrevistas y cálculo de planillas salariales.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4300, NULL, 4, 'Secretaria Ejecutiva / Recepcionista', 'Manejo de agenda gerencial, correspondencia y atención de llamadas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4400, NULL, 4, 'Personal de Servicios Generales y Aseo', 'Mantenimiento de limpieza, orden e higiene de las instalaciones corporativas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(4500, NULL, 4, 'Personal de Seguridad Física y Vigilancia', 'Control de accesos a instalaciones, vigilancia y monitoreo de perímetros.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5000, NULL, 5, 'Gerente de Operaciones y Planta', 'Dirección de procesos operativos, tiempos de entrega y estándares de calidad.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5100, NULL, 5, 'Jefe de Logística y Cadena de Suministro', 'Coordinación de transportes, rutas de distribución y recepción de insumos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5200, NULL, 5, 'Jefe de Bodega / Almacenista General', 'Control de entradas, salidas y custodia de inventarios en almacén.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5300, NULL, 5, 'Operario Especializado / Técnico de Planta', 'Manejo de maquinaria, equipos técnicos especializados y control de líneas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5400, NULL, 5, 'Supervisor de Turno Operativo', 'Coordinación directa del personal operativo en piso de producción o talleres.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5500, NULL, 5, 'Operario Raso / Trabajador Calificado General', 'Rol base operativo universal (aplica para albañil, matarife, panadero, carpintero, etc. según se personalice en el puesto comercial).', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(5600, NULL, 5, 'Ayudante Operativo / Auxiliar de Carga', 'Personal de apoyo logístico, estibas, cargue y descargue de mercancías.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(6000, NULL, 6, 'Gerente Comercial y de Ventas', 'Diseño de estrategias de mercado, cuotas de venta y expansión comercial.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(6100, NULL, 6, 'Supervisor de Tienda / Encargado de POS', 'Apertura y cierre de punto de venta, gestión de turnos y supervisión de cajas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(6200, NULL, 6, 'Ejecutivo de Cuentas / Asesor Comercial', 'Venta consultiva corporativa, visitas a clientes y cierre de contratos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(6300, NULL, 6, 'Cajero de Punto de Venta (POS)', 'Cobro de mercancía en cajas registradoras, manejo de datáfonos y arqueos.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(6400, NULL, 6, 'Vendedor de Piso / Atención al Cliente', 'Atención directa al cliente en pasillos, impulso de marcas y servicio postventa.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(7000, NULL, 7, 'Gerente de Marketing y Publicidad', 'Dirección de campañas de posicionamiento, presupuestos de pauta y marca.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(7100, NULL, 7, 'Especialista en Redes Sociales y Contenido', 'Gestión de comunidades online, pauta digital y diseño gráfico corporativo.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(8000, NULL, 8, 'Director de IT y Sistemas de la Empresa', 'Infraestructura tecnológica, políticas de seguridad informática y software interno.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL),
	(8100, NULL, 8, 'Analista de Soporte Técnico / Helpdesk', 'Mesa de ayuda a usuarios internos con fallas de hardware, redes y sistemas.', 1, NULL, NULL, '2026-11-08 12:18:45', '2026-11-08 12:18:45', NULL, NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.role_groups
CREATE TABLE IF NOT EXISTS `role_groups` (
  `group_id` int(11) NOT NULL,
  `nombre_grupo` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `sys_status` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla librosandinos_auth_sys.role_groups: ~9 rows (aproximadamente)
/*!40000 ALTER TABLE `role_groups` DISABLE KEYS */;
INSERT INTO `role_groups` (`group_id`, `nombre_grupo`, `descripcion`, `sys_status`) VALUES
	(0, 'SaaS & Infraestructura Global', 'Bloque exclusivo para el desarrollo, control técnico y soporte global del ecosistema (Uso del programador).', 1),
	(1, 'Alta Dirección y Gobierno Corporativo', 'Bloque directivo superior: Propietarios, Socios, Junta Directiva y Gerencia General (CEO).', 1),
	(2, 'Finanzas, Contabilidad y Tesorería', 'Bloque administrativo-financiero: Gerencia financiera, contadores, tesoreros y facturación.', 1),
	(3, 'Legal, Auditoría y Cumplimiento', 'Bloque de control transversal: Revisores fiscales, auditores forenses y asesores legales (Compliance).', 1),
	(4, 'Administración, RRHH y Servicios', 'Bloque de gestión de talento humano, secretaría, recepción y administración general de oficina.', 1),
	(5, 'Operaciones, Planta y Logística', 'Bloque operativo físico: Gerencia de planta, jefes de bodega, inventarios y operarios de taller.', 1),
	(6, 'Comercial, Ventas y Retail (POS)', 'Bloque de mercado y ventas: Gerencia comercial, asesores de cuenta, vendedores y puntos de venta directos.', 1),
	(7, 'Marketing y Comunicaciones', 'Bloque de difusión: Estrategia de marcas, redes sociales, publicidad y relaciones públicas.', 1),
	(8, 'Tecnología, Sistemas y IT (Empresa)', 'Bloque de soporte e infraestructura informática interna de la empresa cliente (Helpdesk y Redes).', 1);
/*!40000 ALTER TABLE `role_groups` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.role_permissions
CREATE TABLE IF NOT EXISTS `role_permissions` (
  `rol_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`rol_id`,`permission_id`),
  KEY `fk_rp_permission` (`permission_id`),
  CONSTRAINT `fk_rp_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`permission_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rp_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`rol_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla librosandinos_auth_sys.role_permissions: ~22 rows (aproximadamente)
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` (`rol_id`, `permission_id`) VALUES
	(100, 1),
	(200, 1),
	(100, 2),
	(1100, 2),
	(4100, 2),
	(4200, 2),
	(100, 3),
	(300, 3),
	(1100, 3),
	(4100, 3),
	(100, 4),
	(100, 5),
	(1100, 5),
	(100, 6),
	(100, 7),
	(1000, 7),
	(100, 8),
	(300, 8),
	(1000, 8),
	(1100, 8),
	(100, 9),
	(1000, 9),
	(1100, 9),
	(2000, 9),
	(100, 10),
	(1000, 10),
	(1100, 10),
	(1300, 10),
	(2000, 10),
	(2100, 10),
	(2500, 10),
	(3000, 10),
	(100, 11),
	(2000, 11),
	(2100, 11),
	(2400, 11),
	(100, 12),
	(2000, 12),
	(2100, 12),
	(100, 13),
	(2000, 13),
	(2200, 13),
	(100, 14),
	(2000, 14),
	(2100, 14),
	(2200, 14),
	(2300, 14),
	(2400, 14),
	(100, 15),
	(2000, 15),
	(2100, 15),
	(2300, 15),
	(100, 16),
	(200, 16),
	(1000, 16),
	(1100, 16),
	(2500, 16),
	(3000, 16),
	(3200, 16),
	(100, 17),
	(1000, 17),
	(3100, 17),
	(100, 18),
	(3000, 18),
	(3200, 18),
	(100, 19),
	(4100, 19),
	(4200, 19),
	(100, 20),
	(1000, 20),
	(1100, 20),
	(1200, 20),
	(4100, 20),
	(100, 21),
	(4000, 21),
	(4300, 21),
	(4400, 21),
	(100, 22),
	(4000, 22),
	(4500, 22),
	(100, 23),
	(1100, 23),
	(1200, 23),
	(5000, 23),
	(5400, 23),
	(100, 24),
	(1200, 24),
	(5000, 24),
	(5100, 24),
	(5200, 24),
	(100, 25),
	(1200, 25),
	(5100, 25),
	(100, 26),
	(1200, 26),
	(5000, 26),
	(100, 27),
	(1200, 27),
	(5300, 27),
	(5400, 27),
	(5500, 27),
	(5600, 27),
	(100, 28),
	(1000, 28),
	(1100, 28),
	(1300, 28),
	(6000, 28),
	(100, 29),
	(6100, 29),
	(6300, 29),
	(100, 30),
	(1300, 30),
	(6000, 30),
	(6200, 30),
	(100, 31),
	(6100, 31),
	(6300, 31),
	(6400, 31),
	(100, 32),
	(6100, 32),
	(6400, 32),
	(100, 33),
	(7000, 33),
	(100, 34),
	(7100, 34),
	(100, 35),
	(200, 35),
	(8000, 35),
	(100, 36),
	(200, 36),
	(300, 36),
	(8000, 36),
	(8100, 36);
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.sys_audit_history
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

-- Volcando datos para la tabla librosandinos_auth_sys.sys_audit_history: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `sys_audit_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_audit_history` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.sys_meta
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

-- Volcando datos para la tabla librosandinos_auth_sys.sys_meta: ~19 rows (aproximadamente)
/*!40000 ALTER TABLE `sys_meta` DISABLE KEYS */;
INSERT INTO `sys_meta` (`id`, `shortname`, `nombre`, `descripcion`, `valor_default`, `tipo_valor`, `activo`) VALUES
	(1, 'l', 'Etiqueta / Cabecera', 'Texto visible para la etiqueta de un control en formulario o el título de la columna en una tabla.', 'Campo', 'string', 1),
	(2, 't', 'Tipo de Dato / Control HTML', 'Tipo de control para form (text, number, select, date, password, email, textarea) o formato de renderizado para table (text, badge, currency, date).', 'text', 'string', 1),
	(3, 'a', 'Alineación', 'Alineación visual: left, right, center (aplica a tablas y celdas de formularios).', 'left', 'string', 1),
	(4, 'c', 'Clases CSS', 'Clases de diseño (Tailwind/Bootstrap) para celdas de tablas, inputs de formularios o contenedores HTML.', 'w-full px-3 py-2 border rounded-md', 'string', 1),
	(5, 'i', 'Identificador DOM', 'Atributo ID único para elementos HTML o componentes interactivos.', 'elem_default', 'string', 1),
	(6, 'ph', 'Placeholder', 'Texto de guía tenue exclusivo para inputs de formularios.', 'Ingrese datos...', 'string', 1),
	(7, 'rq', 'Obligatorio (Form)', 'Indica si el campo es de llenado obligatorio al enviar un formulario (true/false).', 'false', 'boolean', 1),
	(8, 'ro', 'Solo Lectura (Form)', 'Bloquea la edición del input en formularios manteniendo la visualización (true/false).', 'false', 'boolean', 1),
	(9, 'v', 'Visibilidad General', 'Determina si el elemento se muestra u oculta en formularios, tablas o bloques HTML (true/false).', 'true', 'boolean', 1),
	(10, 'srt', 'Ordenable (Table)', 'Indica si la columna de una tabla permite ordenamiento ascendente/descendente (true/false).', 'true', 'boolean', 1),
	(11, 'srh', 'Buscable (Table)', 'Indica si el motor de búsqueda rápida de la tabla debe indexar este campo (true/false).', 'true', 'boolean', 1),
	(12, 'mnl', 'Longitud Mínima', 'Cantidad mínima de caracteres permitidos en validaciones de formularios.', '0', 'integer', 1),
	(13, 'mxl', 'Longitud Máxima', 'Límite estricto de caracteres aceptados en inputs o visualización de tablas.', '255', 'integer', 1),
	(14, 'mnv', 'Valor Mínimo Numérico', 'Restricción numérica mínima para validación en formularios.', '0', 'number', 1),
	(15, 'mxv', 'Valor Máximo Numérico', 'Restricción numérica máxima para validación en formularios.', '999999', 'number', 1),
	(16, 'st', 'Origen de Datos (Select)', 'Define si los datos del select provienen de una tabla de BD (\'table\') o valores fijos (\'static\').', 'none', 'string', 1),
	(17, 'sr', 'Referencia de Origen', 'Nombre de la entidad o tabla relacionada para poblar selects (ej: roles, empresas).', '', 'string', 1),
	(18, 'rc', 'Columna Visible (Select)', 'Campo de la tabla foránea que se muestra al usuario en el menú desplegable.', '', 'string', 1),
	(19, 'vc', 'Columna de Valor (Select)', 'Campo clave (ID) que se almacena al seleccionar una opción del menú.', '', 'string', 1);
/*!40000 ALTER TABLE `sys_meta` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.sys_rules
CREATE TABLE IF NOT EXISTS `sys_rules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tabla` varchar(64) NOT NULL,
  `campo` varchar(64) NOT NULL,
  `overrides` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`overrides`)),
  `activo` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla librosandinos_auth_sys.sys_rules: ~139 rows (aproximadamente)
/*!40000 ALTER TABLE `sys_rules` DISABLE KEYS */;
INSERT INTO `sys_rules` (`id`, `tabla`, `campo`, `overrides`, `activo`) VALUES
	(1, 'sys_meta', 'id', '{"l": "ID Meta", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(2, 'sys_meta', 'shortname', '{"l": "Nombre Corto (Key)", "t": "text", "v": true, "rq": true, "mxl": 50, "srh": true}', 1),
	(3, 'sys_meta', 'nombre', '{"l": "Nombre Descriptivo", "t": "text", "v": true, "rq": true, "mxl": 100, "srh": true}', 1),
	(4, 'sys_meta', 'descripcion', '{"l": "Descripción", "t": "textarea", "v": true, "rq": false}', 1),
	(5, 'sys_meta', 'valor_default', '{"l": "Valor por Defecto", "t": "text", "v": true, "rq": false}', 1),
	(6, 'sys_meta', 'tipo_valor', '{"l": "Tipo de Dato", "t": "text", "v": true, "rq": true, "mxl": 30}', 1),
	(7, 'sys_meta', 'activo', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(8, 'sys_rules', 'id', '{"l": "ID Regla", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(9, 'sys_rules', 'tabla', '{"l": "Nombre de Tabla", "t": "text", "v": true, "rq": true, "mxl": 64, "srh": true, "srt": true}', 1),
	(10, 'sys_rules', 'campo', '{"l": "Nombre de Campo", "t": "text", "v": true, "rq": true, "mxl": 64, "srh": true, "srt": true}', 1),
	(11, 'sys_rules', 'overrides', '{"l": "Overrides JSON", "t": "textarea", "v": true, "rq": true}', 1),
	(12, 'sys_rules', 'activo', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(13, 'sys_audit_history', 'audit_id', '{"l": "ID Auditoría", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(14, 'sys_audit_history', 'table_name', '{"l": "Tabla Afectada", "t": "text", "v": true, "ro": true, "srt": true, "srh": true}', 1),
	(15, 'sys_audit_history', 'record_id', '{"l": "ID Registro", "t": "number", "v": true, "ro": true, "a": "right"}', 1),
	(16, 'sys_audit_history', 'action_type', '{"l": "Acción", "t": "text", "v": true, "ro": true, "a": "center"}', 1),
	(17, 'sys_audit_history', 'old_values', '{"l": "Valores Anteriores", "t": "textarea", "v": true, "ro": true}', 1),
	(18, 'sys_audit_history', 'new_values', '{"l": "Valores Nuevos", "t": "textarea", "v": true, "ro": true}', 1),
	(19, 'sys_audit_history', 'changed_by', '{"l": "Modificado Por (ID)", "t": "number", "v": true, "ro": true, "a": "right"}', 1),
	(20, 'sys_audit_history', 'ip_address', '{"l": "Dirección IP", "t": "text", "v": true, "ro": true}', 1),
	(21, 'sys_audit_history', 'created_at', '{"l": "Fecha y Hora", "t": "date", "v": true, "ro": true, "srt": true}', 1),
	(22, 'empresas', 'empresa_id', '{"l": "ID Empresa", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(23, 'empresas', 'razon_social', '{"l": "Razón Social", "t": "text", "v": true, "rq": true, "mxl": 150, "ph": "Ej. Industrias Andinas S.A.S.", "srh": true, "srt": true}', 1),
	(24, 'empresas', 'nombre_comercial', '{"l": "Nombre Comercial", "t": "text", "v": true, "rq": true, "mxl": 100, "ph": "Ej. Andina Corp", "srh": true}', 1),
	(25, 'empresas', 'nit', '{"l": "NIT / Cédula Fiscal", "t": "text", "v": true, "rq": true, "mxl": 20, "ph": "Ej. 900123456-1", "srh": true}', 1),
	(26, 'empresas', 'email_contacto', '{"l": "Correo de Contacto", "t": "text", "v": true, "rq": false, "mxl": 100, "ph": "contacto@empresa.com"}', 1),
	(27, 'empresas', 'sys_status', '{"l": "Estado Activo", "t": "checkbox", "v": true}', 1),
	(28, 'empresas', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(29, 'empresas', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(30, 'empresas', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(31, 'empresas', 'updated_at', '{"l": "Última Actualización", "t": "date", "v": true, "ro": true}', 1),
	(32, 'empresas', 'created_by', '{"l": "Creado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(33, 'empresas', 'updated_by', '{"l": "Actualizado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(34, 'role_groups', 'group_id', '{"l": "ID Grupo", "t": "number", "v": true, "ro": true, "a": "center"}', 1),
	(35, 'role_groups', 'nombre_grupo', '{"l": "Nombre del Grupo / Área", "t": "text", "v": true, "rq": true, "mxl": 100, "srh": true}', 1),
	(36, 'role_groups', 'descripcion', '{"l": "Descripción del Departamento", "t": "textarea", "v": true, "rq": false}', 1),
	(37, 'role_groups', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(38, 'roles', 'rol_id', '{"l": "ID Rol", "t": "number", "v": true, "ro": true, "a": "center"}', 1),
	(39, 'roles', 'empresa_id', '{"l": "Empresa Custom", "t": "select", "v": true, "st": "table", "sr": "empresas", "rc": "nombre_comercial", "vc": "empresa_id"}', 1),
	(40, 'roles', 'group_id', '{"l": "Grupo / Departamento", "t": "select", "v": true, "rq": true, "st": "table", "sr": "role_groups", "rc": "nombre_grupo", "vc": "group_id"}', 1),
	(41, 'roles', 'nombre_rol', '{"l": "Nombre del Rol", "t": "text", "v": true, "rq": true, "mxl": 100, "srh": true, "srt": true}', 1),
	(42, 'roles', 'descripcion', '{"l": "Descripción Funcional", "t": "textarea", "v": true, "rq": false}', 1),
	(43, 'roles', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(44, 'roles', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(45, 'roles', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(46, 'roles', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(47, 'roles', 'updated_at', '{"l": "Última Actualización", "t": "date", "v": true, "ro": true}', 1),
	(48, 'roles', 'created_by', '{"l": "Creado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(49, 'roles', 'updated_by', '{"l": "Actualizado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(50, 'permissions', 'permission_id', '{"l": "ID Permiso", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(51, 'permissions', 'permission_key', '{"l": "Clave del Permiso", "t": "text", "v": true, "rq": true, "mxl": 100, "srh": true, "srt": true}', 1),
	(52, 'permissions', 'modulo', '{"l": "Módulo del Sistema", "t": "text", "v": true, "rq": true, "mxl": 50, "srh": true}', 1),
	(53, 'permissions', 'descripcion', '{"l": "Descripción", "t": "textarea", "v": true, "rq": false}', 1),
	(54, 'permissions', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(55, 'permissions', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(56, 'role_permissions', 'rol_id', '{"l": "Rol", "t": "select", "v": true, "rq": true, "st": "table", "sr": "roles", "rc": "nombre_rol", "vc": "rol_id"}', 1),
	(57, 'role_permissions', 'permission_id', '{"l": "Permiso", "t": "select", "v": true, "rq": true, "st": "table", "sr": "permissions", "rc": "permission_key", "vc": "permission_id"}', 1),
	(58, 'users_auth', 'user_id', '{"l": "ID Usuario", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(59, 'users_auth', 'email', '{"l": "Correo Electrónico (Login)", "t": "email", "v": true, "rq": true, "mxl": 150, "ph": "usuario@dominio.com", "srh": true, "srt": true}', 1),
	(60, 'users_auth', 'password_hash', '{"l": "Contraseña", "t": "password", "v": true, "rq": true, "mxl": 255}', 1),
	(61, 'users_auth', 'is_global_admin', '{"l": "Admin Global SaaS", "t": "checkbox", "v": true}', 1),
	(62, 'users_auth', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(63, 'users_auth', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(64, 'users_auth', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(65, 'users_auth', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(66, 'users_auth', 'updated_at', '{"l": "Última Actualización", "t": "date", "v": true, "ro": true}', 1),
	(67, 'users_auth', 'created_by', '{"l": "Creado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(68, 'users_auth', 'updated_by', '{"l": "Actualizado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(69, 'users_profile', 'profile_id', '{"l": "ID Perfil", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(70, 'users_profile', 'user_id', '{"l": "Usuario", "t": "select", "v": false, "rq": true, "st": "table", "sr": "users_auth", "rc": "email", "vc": "user_id"}', 1),
	(71, 'users_profile', 'nombres', '{"l": "Nombres", "t": "text", "v": true, "rq": true, "mxl": 100, "ph": "Nombres completos", "srh": true, "srt": true}', 1),
	(72, 'users_profile', 'apellidos', '{"l": "Apellidos", "t": "text", "v": true, "rq": true, "mxl": 100, "ph": "Apellidos completos", "srh": true, "srt": true}', 1),
	(73, 'users_profile', 'telefono', '{"l": "Teléfono", "t": "text", "v": true, "rq": false, "mxl": 30}', 1),
	(74, 'users_profile', 'avatar_url', '{"l": "URL del Avatar", "t": "text", "v": true, "rq": false, "mxl": 255}', 1),
	(75, 'users_profile', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(76, 'users_profile', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(77, 'users_profile', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(78, 'users_profile', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(79, 'users_profile', 'updated_at', '{"l": "Última Actualización", "t": "date", "v": true, "ro": true}', 1),
	(80, 'empresa_usuarios', 'empresa_id', '{"l": "Empresa Tenant", "t": "select", "v": true, "rq": true, "st": "table", "sr": "empresas", "rc": "nombre_comercial", "vc": "empresa_id"}', 1),
	(81, 'empresa_usuarios', 'user_id', '{"l": "Usuario", "t": "select", "v": true, "rq": true, "st": "table", "sr": "users_auth", "rc": "email", "vc": "user_id"}', 1),
	(82, 'empresa_usuarios', 'rol_id', '{"l": "Rol Asignado", "t": "select", "v": true, "rq": true, "st": "table", "sr": "roles", "rc": "nombre_rol", "vc": "rol_id"}', 1),
	(83, 'empresa_usuarios', 'puesto_personalizado', '{"l": "Puesto Comercial", "t": "text", "v": true, "rq": false, "mxl": 100, "srh": true}', 1),
	(84, 'empresa_usuarios', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(85, 'empresa_usuarios', 'created_at', '{"l": "Fecha de Asignación", "t": "date", "v": true, "ro": true}', 1),
	(86, 'user_permissions', 'permission_id', '{"l": "Permiso", "t": "select", "v": true, "rq": true, "st": "table", "sr": "permissions", "rc": "permission_key", "vc": "permission_id"}', 1),
	(87, 'user_permissions', 'user_id', '{"l": "Usuario", "t": "select", "v": true, "rq": true, "st": "table", "sr": "users_auth", "rc": "email", "vc": "user_id"}', 1),
	(88, 'user_permissions', 'empresa_id', '{"l": "Empresa", "t": "select", "v": true, "rq": true, "st": "table", "sr": "empresas", "rc": "nombre_comercial", "vc": "empresa_id"}', 1),
	(89, 'user_permissions', 'is_allowed', '{"l": "Permitido", "t": "checkbox", "v": true, "rq": true}', 1),
	(90, 'user_permissions', 'expires_at', '{"l": "Expira el", "t": "date", "v": true, "rq": false}', 1),
	(91, 'user_permissions', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(92, 'user_permissions', 'created_at', '{"l": "Fecha de Creación", "t": "date", "v": true, "ro": true}', 1),
	(93, 'user_permissions', 'updated_at', '{"l": "Última Actualización", "t": "date", "v": true, "ro": true}', 1),
	(94, 'user_permissions', 'created_by', '{"l": "Creado Por", "t": "number", "v": false, "ro": true}', 1),
	(95, 'user_permissions', 'updated_by', '{"l": "Actualizado Por", "t": "number", "v": false, "ro": true}', 1),
	(96, 'auth_logs', 'log_id', '{"l": "ID Log", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(97, 'auth_logs', 'user_id', '{"l": "Usuario", "t": "select", "v": true, "ro": true, "st": "table", "sr": "users_auth", "rc": "email", "vc": "user_id"}', 1),
	(98, 'auth_logs', 'empresa_id', '{"l": "Empresa", "t": "select", "v": true, "ro": true, "st": "table", "sr": "empresas", "rc": "nombre_comercial", "vc": "empresa_id"}', 1),
	(99, 'auth_logs', 'ip_address', '{"l": "Dirección IP", "t": "text", "v": true, "ro": true}', 1),
	(100, 'auth_logs', 'user_agent', '{"l": "User Agent", "t": "textarea", "v": true, "ro": true}', 1),
	(101, 'auth_logs', 'evento', '{"l": "Evento", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(102, 'auth_logs', 'sys_status', '{"l": "Activo", "t": "checkbox", "v": true}', 1),
	(103, 'auth_logs', 'created_at', '{"l": "Fecha y Hora", "t": "date", "v": true, "ro": true, "srt": true}', 1),
	(104, 'user_permissions', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(105, 'user_permissions', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(106, 'empresas', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(107, 'empresas', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(108, 'users_auth', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(109, 'users_auth', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(110, 'users_profile', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(111, 'users_profile', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(112, 'roles', 'deleted_at', '{"l": "Fecha de Eliminación", "t": "date", "v": false, "ro": true}', 1),
	(113, 'roles', 'deleted_by', '{"l": "Eliminado Por (ID)", "t": "number", "v": false, "ro": true}', 1),
	(114, 'vw_user_active_roles', 'empresa_id', '{"l": "ID Empresa", "t": "number", "v": false, "ro": true, "a": "center"}', 1),
	(115, 'vw_user_active_roles', 'empresa_nombre', '{"l": "Empresa", "t": "text", "v": true, "ro": true, "srt": true, "srh": true}', 1),
	(116, 'vw_user_active_roles', 'user_id', '{"l": "ID Usuario", "t": "number", "v": false, "ro": true}', 1),
	(117, 'vw_user_active_roles', 'email', '{"l": "Correo Electrónico", "t": "email", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(118, 'vw_user_active_roles', 'nombres', '{"l": "Nombres", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(119, 'vw_user_active_roles', 'apellidos', '{"l": "Apellidos", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(120, 'vw_user_active_roles', 'rol_id', '{"l": "ID Rol", "t": "number", "v": false, "ro": true}', 1),
	(121, 'vw_user_active_roles', 'nombre_rol', '{"l": "Rol Estándar", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(122, 'vw_user_active_roles', 'puesto_personalizado', '{"l": "Puesto Comercial", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(123, 'vw_user_permissions_matrix', 'empresa_id', '{"l": "ID Empresa", "t": "number", "v": false, "ro": true}', 1),
	(124, 'vw_user_permissions_matrix', 'user_id', '{"l": "ID Usuario", "t": "number", "v": false, "ro": true}', 1),
	(125, 'vw_user_permissions_matrix', 'permission_key', '{"l": "Clave del Permiso", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(126, 'vw_user_permissions_matrix', 'granted', '{"l": "Concedido", "t": "checkbox", "v": true, "ro": true, "a": "center"}', 1),
	(127, 'vw_comparacion_sys_rules', 'base_datos', '{"l": "Base de Datos", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(128, 'vw_comparacion_sys_rules', 'tabla', '{"l": "Tabla", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(129, 'vw_comparacion_sys_rules', 'posicion', '{"l": "Posición", "t": "number", "v": true, "ro": true, "a": "center"}', 1),
	(130, 'vw_comparacion_sys_rules', 'campo', '{"l": "Campo", "t": "text", "v": true, "ro": true, "srh": true, "srt": true}', 1),
	(131, 'vw_comparacion_sys_rules', 'tipo_real', '{"l": "Tipo Real (DB)", "t": "text", "v": true, "ro": true}', 1),
	(132, 'vw_comparacion_sys_rules', 'permite_null', '{"l": "Permite NULL", "t": "text", "v": true, "ro": true, "a": "center"}', 1),
	(133, 'vw_comparacion_sys_rules', 'valor_por_defecto', '{"l": "Valor Default", "t": "text", "v": true, "ro": true}', 1),
	(134, 'vw_comparacion_sys_rules', 'clave', '{"l": "Clave (PRI/UNI)", "t": "text", "v": true, "ro": true, "a": "center"}', 1),
	(135, 'vw_comparacion_sys_rules', 'atributos', '{"l": "Atributos", "t": "text", "v": true, "ro": true}', 1),
	(136, 'vw_comparacion_sys_rules', 'regla_id', '{"l": "ID Regla", "t": "number", "v": true, "ro": true, "a": "right"}', 1),
	(137, 'vw_comparacion_sys_rules', 'overrides', '{"l": "Overrides JSON", "t": "textarea", "v": true, "ro": true}', 1),
	(138, 'vw_comparacion_sys_rules', 'activo', '{"l": "Activo", "t": "checkbox", "v": true, "ro": true}', 1),
	(139, 'vw_comparacion_sys_rules', 'estado', '{"l": "Estado de Regla", "t": "text", "v": true, "ro": true, "srh": true, "srt": true, "a": "center"}', 1);
/*!40000 ALTER TABLE `sys_rules` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.users_auth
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

-- Volcando datos para la tabla librosandinos_auth_sys.users_auth: ~111 rows (aproximadamente)
/*!40000 ALTER TABLE `users_auth` DISABLE KEYS */;
INSERT INTO `users_auth` (`user_id`, `email`, `password_hash`, `is_global_admin`, `sys_status`, `deleted_at`, `deleted_by`, `created_at`, `updated_at`, `created_by`, `updated_by`) VALUES
	(1, 'superadmin@sysinjj.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 1, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 11:21:00', NULL, NULL),
	(2, 'gerencia@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(3, 'contador@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(4, 'operaciones@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(5, 'almacen@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(6, 'rh@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(7, 'seguridad@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(8, 'aseo@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(9, 'auxiliar@constructoraroble.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(10, 'gerencia@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(11, 'contador@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(12, 'planta@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(13, 'logistica@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(14, 'calidad@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(15, 'ventas@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(16, 'seguridad@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(17, 'aseo@frigosanisidro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(18, 'gerencia@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(19, 'contador@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(20, 'taller@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(21, 'ventas@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(22, 'bodega@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(23, 'rh@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(24, 'aseo@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(25, 'auxiliar@carpsys.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(26, 'gerencia@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(27, 'contador@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(28, 'comercial@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(29, 'logistica@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(30, 'aduanas@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(31, 'rh@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(32, 'aseo@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(33, 'sistemas@comexandina.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(34, 'gerencia@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(35, 'contador@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(36, 'maestro@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(37, 'cajero@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(38, 'reparto@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(39, 'aseo@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(40, 'auxiliar@laespigadeoro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(41, 'gerencia@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(42, 'contador@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(43, 'crupier@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(44, 'caja@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(45, 'seguridad@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(46, 'mantenimiento@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(47, 'aseo@luxorcasino.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(48, 'gerencia@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(49, 'contador@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(50, 'flota@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(51, 'conductor@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(52, 'taller@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(53, 'rh@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(54, 'aseo@translogistica.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(55, 'gerencia@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(56, 'contador@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(57, 'odontologo@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(58, 'recepcion@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(59, 'auxiliar@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(60, 'aseo@sonrisasperfectas.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(61, 'gerencia@elahorro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(62, 'contador@elahorro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(63, 'operativo@elahorro.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(64, 'gerencia@hotelparaiso.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(65, 'contador@hotelparaiso.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(66, 'operativo@hotelparaiso.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(67, 'gerencia@elmartillo.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(68, 'contador@elmartillo.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(69, 'operativo@elmartillo.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(70, 'gerencia@kreativa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(71, 'contador@kreativa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(72, 'operativo@kreativa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(73, 'gerencia@libertador.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(74, 'contador@libertador.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(75, 'operativo@libertador.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(76, 'gerencia@biosanalisis.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(77, 'contador@biosanalisis.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(78, 'operativo@biosanalisis.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(79, 'gerencia@centinela.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(80, 'contador@centinela.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(81, 'operativo@centinela.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(82, 'gerencia@acueductomunicipal.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(83, 'contador@acueductomunicipal.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(84, 'operativo@acueductomunicipal.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(85, 'gerencia@fogonpaisa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(86, 'contador@fogonpaisa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(87, 'operativo@fogonpaisa.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(88, 'gerencia@modaexpress.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(89, 'contador@modaexpress.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(90, 'operativo@modaexpress.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(91, 'gerencia@techsolutions.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(92, 'contador@techsolutions.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(93, 'operativo@techsolutions.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(94, 'gerencia@salud.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(95, 'contador@salud.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(96, 'operativo@salud.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(97, 'gerencia@elmotor.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(98, 'contador@elmotor.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(99, 'operativo@elmotor.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(100, 'gerencia@altamira.edu.co', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(101, 'contador@altamira.edu.co', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(102, 'operativo@altamira.edu.co', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(103, 'gerencia@verdecontrol.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(104, 'contador@verdecontrol.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(105, 'operativo@verdecontrol.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(106, 'gerencia@secoclean.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(107, 'contador@secoclean.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(108, 'operativo@secoclean.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(109, 'gerencia@mineraeldorado.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(110, 'contador@mineraeldorado.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL),
	(111, 'operativo@mineraeldorado.com', '$2y$12$H0iVPoGGdPEY6bHza08bZeBDFBVxQjqmbam03WScIWx7XTvo5wPG2', 0, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-22 10:46:38', NULL, NULL);
/*!40000 ALTER TABLE `users_auth` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.users_profile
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

-- Volcando datos para la tabla librosandinos_auth_sys.users_profile: ~111 rows (aproximadamente)
/*!40000 ALTER TABLE `users_profile` DISABLE KEYS */;
INSERT INTO `users_profile` (`profile_id`, `user_id`, `nombres`, `apellidos`, `telefono`, `avatar_url`, `sys_status`, `deleted_at`, `deleted_by`, `created_at`, `updated_at`) VALUES
	(1, 1, 'Juanjo', 'Arandia', '+573001112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-24 02:16:38'),
	(2, 2, 'Roberto', 'Roble Gerencia', '+573101112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(3, 3, 'Carmen', 'Roble Contabilidad', '+573101112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(4, 4, 'Marcos', 'Roble Operaciones', '+573101112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(5, 5, 'Pedro', 'Roble Almacén', '+573101112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(6, 6, 'Lucia', 'Roble RRHH', '+573101112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(7, 7, 'Felipe', 'Roble Seguridad', '+573101112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(8, 8, 'Rosa', 'Roble Aseo', '+573101112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(9, 9, 'Mateo', 'Roble Auxiliar', '+573101112240', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(10, 10, 'Esteban', 'Frigo Gerencia', '+573201112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(11, 11, 'Diana', 'Frigo Contabilidad', '+573201112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(12, 12, 'Héctor', 'Frigo Planta', '+573201112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(13, 13, 'Julián', 'Frigo Logística', '+573201112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(14, 14, 'Sandra', 'Frigo Calidad', '+573201112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(15, 15, 'Raúl', 'Frigo Ventas', '+573201112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(16, 16, 'Mauricio', 'Frigo Seguridad', '+573201112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(17, 17, 'Gloria', 'Frigo Aseo', '+573201112240', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(18, 18, 'Bernardo', 'CarpSys Gerencia', '+573301112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(19, 19, 'Patricia', 'CarpSys Contabilidad', '+573301112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(20, 20, 'Arturo', 'CarpSys Taller', '+573301112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(21, 21, 'Claudia', 'CarpSys Ventas', '+573301112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(22, 22, 'Gustavo', 'CarpSys Bodega', '+573301112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(23, 23, 'Viviana', 'CarpSys RRHH', '+573301112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(24, 24, 'Mónica', 'CarpSys Aseo', '+573301112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(25, 25, 'Jorge', 'CarpSys Auxiliar', '+573301112240', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(26, 26, 'Alberto', 'Comex Gerencia', '+573401112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(27, 27, 'Liliana', 'Comex Contabilidad', '+573401112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(28, 28, 'Ricardo', 'Comex Comercial', '+573401112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(29, 29, 'Sofía', 'Comex Logística', '+573401112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(30, 30, 'Eduardo', 'Comex Aduanas', '+573401112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(31, 31, 'Adriana', 'Comex RRHH', '+573401112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(32, 32, 'Esperanza', 'Comex Aseo', '+573401112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(33, 33, 'Daniel', 'Comex Sistemas', '+573401112240', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(34, 34, 'Ernesto', 'Espiga Gerencia', '+573501112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(35, 35, 'Beatriz', 'Espiga Contabilidad', '+573501112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(36, 36, 'Ramiro', 'Espiga Maestro Panadero', '+573501112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(37, 37, 'Teresita', 'Espiga Cajera', '+573501112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(38, 38, 'Alonso', 'Espiga Reparto', '+573501112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(39, 39, 'Inés', 'Espiga Aseo', '+573501112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(40, 40, 'Samuel', 'Espiga Auxiliar', '+573501112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(41, 41, 'Alejandro', 'Luxor Gerencia', '+573601112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(42, 42, 'Clara', 'Luxor Contabilidad', '+573601112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(43, 43, 'Fabián', 'Luxor Crupier', '+573601112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(44, 44, 'Natalia', 'Luxor Caja', '+573601112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(45, 45, 'Gonzalo', 'Luxor Seguridad', '+573601112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(46, 46, 'Hernán', 'Luxor Mantenimiento', '+573601112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(47, 47, 'Luz', 'Luxor Aseo', '+573601112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(48, 48, 'Vicente', 'TransGerencia', '+573701112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(49, 49, 'Amparo', 'TransContabilidad', '+573701112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(50, 50, 'Nelson', 'TransFlota', '+573701112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(51, 51, 'Dario', 'TransConductor', '+573701112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(52, 52, 'Maritza', 'TransTaller', '+573701112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(53, 53, 'Rubén', 'TransRRHH', '+573701112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(54, 54, 'Yolanda', 'TransAseo', '+573701112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(55, 55, 'Humberto', 'Sonrisas Gerencia', '+573801112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(56, 56, 'Cecilia', 'Sonrisas Contabilidad', '+573801112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(57, 57, 'Dr. Ramiro', 'Sonrisas Odontólogo', '+573801112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(58, 58, 'Karen', 'Sonrisas Recepción', '+573801112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(59, 59, 'Lina', 'Sonrisas Auxiliar', '+573801112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(60, 60, 'Olga', 'Sonrisas Aseo', '+573801112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(61, 61, 'Gerente', 'Ahorro', '+573901112233', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(62, 62, 'Contador', 'Ahorro', '+573901112234', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(63, 63, 'Operativo', 'Ahorro', '+573901112235', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(64, 64, 'Gerente', 'Paraíso', '+573901112236', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(65, 65, 'Contador', 'Paraíso', '+573901112237', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(66, 66, 'Operativo', 'Paraíso', '+573901112238', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(67, 67, 'Gerente', 'Martillo', '+573901112239', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(68, 68, 'Contador', 'Martillo', '+573901112240', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(69, 69, 'Operativo', 'Martillo', '+573901112241', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(70, 70, 'Gerente', 'Kreativa', '+573901112242', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(71, 71, 'Contador', 'Kreativa', '+573901112243', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(72, 72, 'Operativo', 'Kreativa', '+573901112244', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(73, 73, 'Gerente', 'Libertador', '+573901112245', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(74, 74, 'Contador', 'Libertador', '+573901112246', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(75, 75, 'Operativo', 'Libertador', '+573901112247', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(76, 76, 'Gerente', 'Bios', '+573901112248', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(77, 77, 'Contador', 'Bios', '+573901112249', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(78, 78, 'Operativo', 'Bios', '+573901112250', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(79, 79, 'Gerente', 'Centinela', '+573901112251', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(80, 80, 'Contador', 'Centinela', '+573901112252', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(81, 81, 'Operativo', 'Centinela', '+573901112253', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(82, 82, 'Gerente', 'Acueducto', '+573901112254', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(83, 83, 'Contador', 'Acueducto', '+573901112255', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(84, 84, 'Operativo', 'Acueducto', '+573901112256', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(85, 85, 'Gerente', 'Fogón', '+573901112257', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(86, 86, 'Contador', 'Fogón', '+573901112258', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(87, 87, 'Operativo', 'Fogón', '+573901112259', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(88, 88, 'Gerente', 'Moda', '+573901112260', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(89, 89, 'Contador', 'Moda', '+573901112261', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(90, 90, 'Operativo', 'Moda', '+573901112262', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(91, 91, 'Gerente', 'Tech', '+573901112263', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(92, 92, 'Contador', 'Tech', '+573901112264', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(93, 93, 'Operativo', 'Tech', '+573901112265', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(94, 94, 'Gerente', 'Farmacia', '+573901112266', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(95, 95, 'Contador', 'Farmacia', '+573901112267', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(96, 96, 'Operativo', 'Farmacia', '+573901112268', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(97, 97, 'Gerente', 'Motor', '+573901112269', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(98, 98, 'Contador', 'Motor', '+573901112270', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(99, 99, 'Operativo', 'Motor', '+573901112271', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(100, 100, 'Gerente', 'Altamira', '+573901112272', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(101, 101, 'Contador', 'Altamira', '+573901112273', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(102, 102, 'Operativo', 'Altamira', '+573901112274', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(103, 103, 'Gerente', 'Verde', '+573901112275', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(104, 104, 'Contador', 'Verde', '+573901112276', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(105, 105, 'Operativo', 'Verde', '+573901112277', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(106, 106, 'Gerente', 'SecoClean', '+573901112278', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(107, 107, 'Contador', 'SecoClean', '+573901112279', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(108, 108, 'Operativo', 'SecoClean', '+573901112280', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(109, 109, 'Gerente', 'Minera', '+573901112281', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(110, 110, 'Contador', 'Minera', '+573901112282', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04'),
	(111, 111, 'Operativo', 'Minera', '+573901112283', NULL, 1, NULL, NULL, '2026-11-08 13:15:04', '2026-11-08 13:15:04');
/*!40000 ALTER TABLE `users_profile` ENABLE KEYS */;

-- Volcando estructura para tabla librosandinos_auth_sys.user_permissions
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

-- Volcando datos para la tabla librosandinos_auth_sys.user_permissions: ~3 rows (aproximadamente)
/*!40000 ALTER TABLE `user_permissions` DISABLE KEYS */;
INSERT INTO `user_permissions` (`permission_id`, `user_id`, `empresa_id`, `is_allowed`, `expires_at`, `sys_status`, `deleted_at`, `deleted_by`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
	(6, 11, 2, 1, '2026-11-09 13:41:24', 1, NULL, NULL, '2026-11-08 15:04:05', NULL, '2026-11-08 15:04:05', NULL),
	(10, 4, 1, 0, NULL, 1, NULL, NULL, '2026-11-08 15:04:05', NULL, '2026-11-08 15:04:05', NULL),
	(14, 37, 5, 1, '2026-11-15 13:41:24', 1, NULL, NULL, '2026-11-08 15:04:05', NULL, '2026-11-08 15:04:05', NULL);
/*!40000 ALTER TABLE `user_permissions` ENABLE KEYS */;

-- Volcando estructura para vista librosandinos_auth_sys.vw_comparacion_sys_rules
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
-- Creando tabla temporal para superar errores de dependencia de VIEW
CREATE TABLE `vw_user_permissions_matrix` (
	`empresa_id` INT(11) NOT NULL,
	`user_id` INT(11) NOT NULL,
	`permission_key` VARCHAR(100) NOT NULL COLLATE 'utf8mb4_unicode_ci',
	`granted` INT(4) NOT NULL
) ENGINE=MyISAM;

-- Volcando estructura para disparador librosandinos_auth_sys.trg_empresas_delete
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
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_comparacion_sys_rules`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_comparacion_sys_rules` AS select `c`.`TABLE_SCHEMA` AS `base_datos`,`c`.`TABLE_NAME` AS `tabla`,`c`.`ORDINAL_POSITION` AS `posicion`,`c`.`COLUMN_NAME` AS `campo`,`c`.`COLUMN_TYPE` AS `tipo_real`,`c`.`IS_NULLABLE` AS `permite_null`,`c`.`COLUMN_DEFAULT` AS `valor_por_defecto`,`c`.`COLUMN_KEY` AS `clave`,`c`.`EXTRA` AS `atributos`,`r`.`id` AS `regla_id`,`r`.`overrides` AS `overrides`,`r`.`activo` AS `activo`,case when `r`.`id` is null then 'SIN REGLA' when `r`.`activo` = 1 then 'CONFIGURADO' when `r`.`activo` = 0 then 'REGLA INACTIVA' else 'ESTADO DESCONOCIDO' end AS `estado` from (`information_schema`.`COLUMNS` `c` left join `librosandinos_auth_sys`.`sys_rules` `r` on(`r`.`tabla` = `c`.`TABLE_NAME` and `r`.`campo` = `c`.`COLUMN_NAME`)) where `c`.`TABLE_SCHEMA` = 'librosandinos_auth_sys' and `c`.`TABLE_NAME` <> 'sys_rules' union all select 'librosandinos_auth_sys' AS `base_datos`,`r`.`tabla` AS `tabla`,NULL AS `posicion`,`r`.`campo` AS `campo`,NULL AS `tipo_real`,NULL AS `permite_null`,NULL AS `valor_por_defecto`,NULL AS `clave`,NULL AS `atributos`,`r`.`id` AS `regla_id`,`r`.`overrides` AS `overrides`,`r`.`activo` AS `activo`,'REGLA SOBRANTE' AS `estado` from (`librosandinos_auth_sys`.`sys_rules` `r` left join `information_schema`.`COLUMNS` `c` on(`c`.`TABLE_SCHEMA` = 'librosandinos_auth_sys' and `c`.`TABLE_NAME` = `r`.`tabla` and `c`.`COLUMN_NAME` = `r`.`campo`)) where `c`.`COLUMN_NAME` is null;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_active_roles
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_user_active_roles`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_user_active_roles` AS select `eu`.`empresa_id` AS `empresa_id`,`e`.`nombre_comercial` AS `empresa_nombre`,`ua`.`user_id` AS `user_id`,`ua`.`email` AS `email`,`up`.`nombres` AS `nombres`,`up`.`apellidos` AS `apellidos`,`r`.`rol_id` AS `rol_id`,`r`.`nombre_rol` AS `nombre_rol`,`eu`.`puesto_personalizado` AS `puesto_personalizado` from ((((`empresa_usuarios` `eu` join `empresas` `e` on(`eu`.`empresa_id` = `e`.`empresa_id`)) join `users_auth` `ua` on(`eu`.`user_id` = `ua`.`user_id`)) join `users_profile` `up` on(`ua`.`user_id` = `up`.`user_id`)) join `roles` `r` on(`eu`.`rol_id` = `r`.`rol_id`)) where `eu`.`sys_status` = 1 and `ua`.`sys_status` = 1 and `e`.`sys_status` = 1;

-- Volcando estructura para vista librosandinos_auth_sys.vw_user_permissions_matrix
-- Eliminando tabla temporal y crear estructura final de VIEW
DROP TABLE IF EXISTS `vw_user_permissions_matrix`;
CREATE ALGORITHM=UNDEFINED DEFINER=`librosandinos_mysql`@`200.%.%.%` SQL SECURITY DEFINER VIEW `vw_user_permissions_matrix` AS select `eu`.`empresa_id` AS `empresa_id`,`eu`.`user_id` AS `user_id`,`p`.`permission_key` AS `permission_key`,1 AS `granted` from ((`empresa_usuarios` `eu` join `role_permissions` `rp` on(`eu`.`rol_id` = `rp`.`rol_id`)) join `permissions` `p` on(`rp`.`permission_id` = `p`.`permission_id`)) where `eu`.`sys_status` = 1 union select `up`.`empresa_id` AS `empresa_id`,`up`.`user_id` AS `user_id`,`p`.`permission_key` AS `permission_key`,`up`.`is_allowed` AS `granted` from (`user_permissions` `up` join `permissions` `p` on(`up`.`permission_id` = `p`.`permission_id`)) where `up`.`sys_status` = 1 and (`up`.`expires_at` is null or `up`.`expires_at` > current_timestamp());

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IF(@OLD_FOREIGN_KEY_CHECKS IS NULL, 1, @OLD_FOREIGN_KEY_CHECKS) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
