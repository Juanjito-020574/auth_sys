<?php
/**
 * views/home.php
 * Portada informativa y acceso principal al sistema Auth-Sys
 */
?>

<!-- PORTADA PRINCIPAL (HERO BANNER) -->
<section class="hero-banner">
	<div class="hero-content">
		<span class="hero-badge">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
			</svg>
			Plataforma Multi-Tenant • Libros Andinos
		</span>

		<h1 class="hero-title">Control de Acceso, Registro y Reportes en un Solo Lugar</h1>

		<p class="hero-subtitle">
			<strong>Auth-Sys</strong> centraliza la seguridad de tus aplicaciones con autenticación JWT,
			agiliza el alta de nuevos clientes por parte de tu equipo comercial y respalda a los
			administradores de empresa con reportes operativos disponibles en cualquier momento y dispositivo.
		</p>

		<div class="hero-actions">
			<button type="button" class="btn btn-primary" data-modal-open="modal-login">
				<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
					<path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
					<polyline points="10 17 15 12 10 7"/>
					<line x1="15" y1="12" x2="3" y2="12"/>
				</svg>
				<span>Iniciar Sesión</span>
			</button>

			<a href="/contacto-db" class="btn btn-secondary">
				Solicitar Acceso o Soporte
			</a>
		</div>
	</div>
</section>

<!-- PROPUESTA DE VALOR POR PERFIL -->
<section class="features-grid" aria-label="Capacidades del sistema">
	<!-- Tarjeta 1: Usuarios y Acceso Seguro -->
	<article class="feature-card">
		<div class="feature-icon-box">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
				<path d="M7 11V7a5 5 0 0 1 10 0v4"/>
			</svg>
		</div>
		<h3 class="feature-title">Acceso Seguro Multi-Tenant</h3>
		<p class="feature-text">
			Inicia sesión de forma centralizada con aislamiento estricto por empresa y tokens JWT.
			Compatible con computadoras de escritorio, tablets, celulares y Smart TVs.
		</p>
	</article>

	<!-- Tarjeta 2: Vendedores -->
	<article class="feature-card">
		<div class="feature-icon-box is-success">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
				<circle cx="8.5" cy="7" r="4"/>
				<line x1="20" y1="8" x2="20" y2="14"/>
				<line x1="23" y1="11" x2="17" y2="11"/>
			</svg>
		</div>
		<h3 class="feature-title">Registro Ágil para Vendedores</h3>
		<p class="feature-text">
			Tu fuerza comercial puede dar de alta nuevos usuarios y habilitar cuentas cliente en segundos,
			mediante formularios dinámicos con validación inmediata desde campo o sucursal.
		</p>
	</article>

	<!-- Tarjeta 3: Administradores de Empresa -->
	<article class="feature-card">
		<div class="feature-icon-box is-warning">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
				<polyline points="14 2 14 8 20 8"/>
				<line x1="16" y1="13" x2="8" y2="13"/>
				<line x1="16" y1="17" x2="8" y2="17"/>
				<polyline points="10 9 9 9 8 9"/>
			</svg>
		</div>
		<h3 class="feature-title">Reportes de Contingencia</h3>
		<p class="feature-text">
			Los administradores de cuentas empresariales pueden consultar actividad y generar reportes clave
			de su organización, incluso como respaldo si su sistema principal presenta interrupciones.
		</p>
	</article>
</section>

<!-- TARJETA DE INVITACIÓN FINAL -->
<section class="ui-card">
	<div class="cta-strip">
		<div>
			<h3 class="card-title">¿Ya cuentas con credenciales asignadas?</h3>
			<p class="card-subtitle">
				Accede con tu usuario empresarial para desbloquear tu panel de gestión, registro de cuentas o reportes.
			</p>
		</div>
		<div class="hero-actions">
			<button type="button" class="btn btn-primary" data-modal-open="modal-login">
				Acceder Ahora
			</button>
			<a href="/test-jwt" class="btn btn-secondary">
				Verificar Estado JWT
			</a>
		</div>
	</div>
</section>