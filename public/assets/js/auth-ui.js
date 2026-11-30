/**
 * AUTH_SYS - Controlador Base de Interfaz (UI Core)
 * Ubicación: assets/js/auth-ui.js
 */
document.addEventListener('DOMContentLoaded', () => {
	const body = document.body;
	const html = document.documentElement;

	// 1. TOGGLE DE MENÚ LATERAL (Móvil/Tablet y Escritorio/TV)
	const btnSidebarToggle = document.getElementById('btn-sidebar-toggle');
	const sidebarBackdrop = document.getElementById('sidebar-backdrop');

	const toggleSidebar = () => {
		const isMobile = window.innerWidth < 1024;
		if (isMobile) {
			body.classList.toggle('sidebar-mobile-open');
		} else {
			body.classList.toggle('sidebar-collapsed');
		}
	};

	if (btnSidebarToggle) {
		btnSidebarToggle.addEventListener('click', toggleSidebar);
	}
	if (sidebarBackdrop) {
		sidebarBackdrop.addEventListener('click', () => {
			body.classList.remove('sidebar-mobile-open');
		});
	}

	// 2. SUBMENÚS DESPLEGABLES (Acordeón accesible)
	const submenuTriggers = document.querySelectorAll('.nav-has-submenu > .nav-link');
	submenuTriggers.forEach(trigger => {
		trigger.addEventListener('click', () => {
			const parentItem = trigger.parentElement;
			const isOpen = parentItem.classList.toggle('is-open');
			trigger.setAttribute('aria-expanded', isOpen);
		});
	});

	// 3. MODO CLARO / OSCURO (Persistido en localStorage)
	const btnThemeToggle = document.getElementById('btn-theme-toggle');
	const savedTheme = localStorage.getItem('auth_sys_theme') || 'light';
	html.setAttribute('data-theme', savedTheme);

	if (btnThemeToggle) {
		btnThemeToggle.addEventListener('click', () => {
			const currentTheme = html.getAttribute('data-theme');
			const nextTheme = currentTheme === 'dark' ? 'light' : 'dark';
			html.setAttribute('data-theme', nextTheme);
			localStorage.setItem('auth_sys_theme', nextTheme);
		});
	}

	// 4. MODALES DINÁMICOS
	document.querySelectorAll('[data-modal-open]').forEach(btn => {
		btn.addEventListener('click', () => {
			const modalId = btn.getAttribute('data-modal-open');
			const modal = document.getElementById(modalId);
			if (modal) modal.classList.add('is-open');
		});
	});

	document.querySelectorAll('[data-modal-close]').forEach(btn => {
		btn.addEventListener('click', () => {
			const modal = btn.closest('.modal-backdrop');
			if (modal) modal.classList.remove('is-open');
		});
	});

	// Cerrar modal o menú móvil con tecla ESC (PC y Smart TV)
	document.addEventListener('keydown', (e) => {
		if (e.key === 'Escape') {
			body.classList.remove('sidebar-mobile-open');
			document.querySelectorAll('.modal-backdrop.is-open').forEach(m => {
				m.classList.remove('is-open');
			});
		}
	});

	// 5. CERRAR ALERTAS
	document.querySelectorAll('[data-alert-close]').forEach(btn => {
		btn.addEventListener('click', () => {
			btn.closest('.alert')?.remove();
		});
	});
});
// En public/assets/js/auth-ui.js o app.js:
document.addEventListener('app:page-loaded', (e) => {
	console.log('[AuthUI] Nueva vista montada:', e.detail.pathname);

	// Reinicializar componentes dinámicos de la vista recién llegada:
	// 1. Tooltips / Dropdowns
	// 2. Formularios que requieran validación instantánea
	// 3. Montar el motor de metadatos si el contenedor lo exige
});