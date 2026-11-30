<?php
/**
 * ==============================================================================
 * ARCHIVO: views/layouts/header.php
 * DESCRIPCIÓN: Encabezado y navegación global para el microservicio auth_sys.
 *			  Incluye menú lateral dinámico, selector de tema y estado de sesión.
 * ==============================================================================
 */

// 1. OBTENCIÓN Y LIMPIEZA DE LA RUTA ACTUAL PARA LOS MENÚS ACTIVOS
$currentPath = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
if ($currentPath !== '/') {
	$currentPath = rtrim($currentPath, '/');
}

// Función auxiliar para marcar el ítem activo en el menú lateral
$isActive = static function (string $path) use ($currentPath): string {
	return $currentPath === $path ? 'is-active' : '';
};

// Validar si alguna opción del submenú de diagnóstico está activa para mantenerlo abierto
$isDiagnosticoOpen = in_array($currentPath, ['/test-db', '/test-jwt', '/test_db', '/test_jwt'], true);

// 2. DETECCIÓN DE ESTADO DE SESIÓN DEL USUARIO
// Verificamos si existe un usuario logueado en la sesión de PHP o mediante variables globales de vista
$isLoggedIn = !empty($_SESSION['user_id']) || !empty($isAuthenticated);
$displayUser = $userName ?? ($_SESSION['user_name'] ?? ($_SESSION['user_email'] ?? 'Usuario'));
$userInitials = strtoupper(substr(trim($displayUser), 0, 2));
?>
<!DOCTYPE html>
<html lang="es" data-theme="light">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title><?= htmlspecialchars($pageTitle ?? 'Auth Sys', ENT_QUOTES, 'UTF-8') ?></title>

	<!-- Script anti-parpadeo para el tema claro/oscuro antes de renderizar el DOM -->
	<script>
		(function () {
			var theme = localStorage.getItem('auth_sys_theme') || 'light';
			document.documentElement.setAttribute('data-theme', theme);
		})();
	</script>

<!-- Enrutador Asíncrono de Historial (SPA Router) -->
	<script src="assets/js/app-router.js" defer></script>

	<!-- Hoja de estilos principal del sistema -->
	<link rel="stylesheet" href="/assets/css/main.css">

	<?php if (!empty($extraCss)): ?>
		<?php foreach ((array) $extraCss as $cssFile): ?>
			<link rel="stylesheet" href="<?= htmlspecialchars($cssFile, ENT_QUOTES, 'UTF-8') ?>">
		<?php endforeach; ?>
	<?php endif; ?>
</head>
<body>

<div class="app-shell">
	<div id="sidebar-backdrop" class="sidebar-backdrop"></div>

	<!-- ============================================================================== -->
	<!-- MENÚ LATERAL (SIDEBAR)														 -->
	<!-- ============================================================================== -->
	<aside id="app-sidebar" class="app-sidebar" aria-label="Menú principal">
		<a href="/" class="sidebar-brand">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
				<path d="M7 11V7a5 5 0 0 1 10 0v4"/>
			</svg>
			<span>Auth-Sys</span>
		</a>

		<nav class="sidebar-nav">
			<div class="nav-section-title">Navegaci&oacute;n</div>
			<ul class="nav-list">
				<li class="nav-item">
					<a href="/" class="nav-link <?= $isActive('/') ?>">
						<span class="nav-link-content">
							<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
								<path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
								<polyline points="9 22 9 12 15 12 15 22"/>
							</svg>
							<span>Inicio</span>
						</span>
					</a>
				</li>

				<li class="nav-item">
					<a href="/home" class="nav-link <?= $isActive('/home') ?>">
						<span class="nav-link-content">
							<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
								<rect x="3" y="3" width="7" height="9"/>
								<rect x="14" y="3" width="7" height="5"/>
								<rect x="14" y="12" width="7" height="9"/>
								<rect x="3" y="16" width="7" height="5"/>
							</svg>
							<span>Home (Case)</span>
						</span>
					</a>
				</li>

				<li class="nav-item">
					<a href="/contacto-db" class="nav-link <?= $isActive('/contacto-db') ?>">
						<span class="nav-link-content">
							<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
								<path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
								<polyline points="22,6 12,13 2,6"/>
							</svg>
							<span>Contacto (Vista f&iacute;sica)</span>
						</span>
					</a>
				</li>
			</ul>

			<div class="nav-section-title">Sistema</div>
			<ul class="nav-list">
				<li class="nav-item nav-has-submenu <?= $isDiagnosticoOpen ? 'is-open' : '' ?>">
					<button type="button" class="nav-link" aria-expanded="<?= $isDiagnosticoOpen ? 'true' : 'false' ?>">
						<span class="nav-link-content">
							<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
								<polyline points="16 18 22 12 16 6"/>
								<polyline points="8 6 2 12 8 18"/>
							</svg>
							<span>Diagn&oacute;stico</span>
						</span>
						<svg class="ui-icon ui-icon-stroke nav-chevron" viewBox="0 0 24 24" aria-hidden="true">
							<polyline points="6 9 12 15 18 9"/>
						</svg>
					</button>
					<ul class="nav-submenu">
						<li><a href="/test-db" class="nav-link <?= $isActive('/test-db') ?>">Test DB</a></li>
						<li><a href="/test-jwt" class="nav-link <?= $isActive('/test-jwt') ?>">Test JWT</a></li>
					</ul>
				</li>
			</ul>
		</nav>

		<div class="sidebar-footer">
			Libros Andinos &bull; Auth-Sys
		</div>
	</aside>

	<!-- ============================================================================== -->
	<!-- ÁREA DE TRABAJO SUPERIOR													   -->
	<!-- ============================================================================== -->
	<div class="app-workspace">
		<header class="app-header">
			<div class="header-left">
				<button id="btn-sidebar-toggle" type="button" class="btn btn-icon" aria-label="Alternar men&uacute;">
					<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
						<line x1="3" y1="12" x2="21" y2="12"/>
						<line x1="3" y1="6" x2="21" y2="6"/>
						<line x1="3" y1="18" x2="21" y2="18"/>
					</svg>
				</button>
				<h2 class="header-title"><?= htmlspecialchars($headerTitle ?? ($pageTitle ?? 'Libros Andinos'), ENT_QUOTES, 'UTF-8') ?></h2>
			</div>

			<div class="header-right">
				<!-- Botón Tema Claro/Oscuro -->
				<button id="btn-theme-toggle" type="button" class="btn btn-icon" title="Cambiar tema Claro/Oscuro" aria-label="Cambiar tema">
					<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
						<circle cx="12" cy="12" r="5"/>
						<line x1="12" y1="1" x2="12" y2="3"/>
						<line x1="12" y1="21" x2="12" y2="23"/>
						<line x1="4.22" y1="4.22" x2="5.64" y2="5.64"/>
						<line x1="18.36" y1="18.36" x2="19.78" y2="19.78"/>
						<line x1="1" y1="12" x2="3" y2="12"/>
						<line x1="21" y1="12" x2="23" y2="12"/>
						<line x1="4.22" y1="19.78" x2="5.64" y2="18.36"/>
						<line x1="18.36" y1="5.64" x2="19.78" y2="4.22"/>
					</svg>
				</button>

				<!-- CONTROL DINÁMICO DE SESIÓN -->
				<?php if ($isLoggedIn): ?>
					<!-- Si está logueado: Muestra Avatar, Nombre y Botón de Salir -->
					<div class="user-pill" title="Sesión activa">
						<span class="user-avatar"><?= htmlspecialchars($userInitials ?: 'US', ENT_QUOTES, 'UTF-8') ?></span>
						<span class="user-name-text"><?= htmlspecialchars($displayUser, ENT_QUOTES, 'UTF-8') ?></span>
					</div>
					<a href="/logout" class="btn btn-icon" title="Cerrar sesi&oacute;n" aria-label="Cerrar sesi&oacute;n">
						<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
							<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
							<polyline points="16 17 21 12 16 7"/>
							<line x1="21" y1="12" x2="9" y2="12"/>
						</svg>
					</a>
				<?php else: ?>
					<!-- Si es visitante: Muestra etiqueta y botón de Acceder (Modal Login) -->
					<span class="guest-tag">Modo Visitante</span>
					<button type="button" class="btn-login-header" data-modal-open="modal-login" aria-label="Iniciar sesi&oacute;n">
						<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
							<path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
							<polyline points="10 17 15 12 10 7"/>
							<line x1="15" y1="12" x2="3" y2="12"/>
						</svg>
						<span>Acceder</span>
					</button>
				<?php endif; ?>
			</div>
		</header>

		<!-- CONTENIDO PRINCIPAL DE LA VISTA -->
		<main class="app-main site-content">