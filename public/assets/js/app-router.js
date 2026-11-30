/**
 * ============================================================================
 * AppRouter - Unified SPA & State Controller
 * Microservicio: librosandinos_auth_sys
 * ============================================================================
 * Centraliza navegación por enlaces, envío de formularios, detección
 * isomórfica (HTML vs JSON) y retorno automático a la página previa.
 */

class AppRouter {
	constructor(config = {}) {
		this.containerSelector = config.containerSelector || '.app-main.site-content';
		this.storageKey = 'auth_sys_previous_url';

		// Rutas que no deben guardarse como "página previa"
		this.ignoredHistory = ['/login', '/logout'];

		this.init();
	}

	init() {
		// 1. Guardar la URL inicial de entrada si es una página válida
		this.trackHistory(window.location.pathname);

		// 2. Interceptar todos los clics en enlaces
		document.addEventListener('click', this.handleLinkClick.bind(this));

		// 3. Interceptar todos los envíos de formularios (Login, filtros, etc.)
		document.addEventListener('submit', this.handleFormSubmit.bind(this));

		// 4. Navegación con historial del navegador (Atrás / Adelante)
		window.addEventListener('popstate', () => {
			this.navigate(window.location.href, false);
		});

		console.info('[AppRouter] Router centralizado activo.');
	}

	/**
	 * Registra en sessionStorage la última página navegable válida
	 */
	trackHistory(pathname) {
		const isIgnored = this.ignoredHistory.some(route => pathname.startsWith(route));
		if (!isIgnored) {
			sessionStorage.setItem(this.storageKey, window.location.href);
		}
	}

	/**
	 * Recupera la página anterior o usa el fallback
	 */
	getPreviousUrl(fallback = '/home') {
		return sessionStorage.getItem(this.storageKey) || fallback;
	}

	/**
	 * Interceptor de Enlaces (<a>)
	 */
	handleLinkClick(e) {
		const anchor = e.target.closest('a');
		if (!anchor || !anchor.href) return;

		// Comprobaciones estándar (nueva pestaña, clic derecho, enlaces externos)
		if (e.metaKey || e.ctrlKey || e.shiftKey || e.button !== 0) return;
		if (anchor.origin !== window.location.origin) return;
		if (anchor.hasAttribute('download') || anchor.getAttribute('target') === '_blank') return;
		if (anchor.pathname === window.location.pathname && anchor.hash) return;

		e.preventDefault();

		if (anchor.href === window.location.href) return;

		this.navigate(anchor.href, true);
	}

	/**
	 * Interceptor Universal de Formularios (<form>)
	 * Elimina la necesidad de escribir fetch manuales en cada vista
	 */
	async handleFormSubmit(e) {
		const form = e.target.closest('form');
		if (!form) return;

		// Si el formulario explícitamente pide submit nativo
		if (form.hasAttribute('data-native')) return;

		e.preventDefault();

		const method = (form.method || 'GET').toUpperCase();
		const action = form.action || window.location.href;
		const formData = new FormData(form);

		let options = {
			method: method,
			headers: {
				'X-Requested-With': 'XMLHttpRequest'
			}
		};

		if (method === 'GET') {
			const params = new URLSearchParams(formData).toString();
			const targetUrl = action.includes('?') ? `${action}&${params}` : `${action}?${params}`;
			this.navigate(targetUrl, true);
			return;
		} else {
			options.body = formData;
			this.requestPipeline(action, options, true);
		}
	}

	/**
	 * Navegación básica GET
	 */
	navigate(url, push = true) {
		this.trackHistory(new URL(url, window.location.origin).pathname);
		this.requestPipeline(url, {
			method: 'GET',
			headers: { 'X-Requested-With': 'XMLHttpRequest' }
		}, push);
	}

	/**
	 * Pipeline Unificado de Peticiones y Tratamiento de Respuestas
	 */
	async requestPipeline(url, options, push = true) {
		const container = document.querySelector(this.containerSelector);

		try {
			document.body.classList.add('spa-loading');

			const response = await fetch(url, options);
			const contentType = response.headers.get('content-type') || '';

			// CASO A: El servidor respondió JSON (Ej: Resultado del Login o API)
			if (contentType.includes('application/json')) {
				const data = await response.json();
				this.handleJsonResponse(data);
				return;
			}

			// CASO B: El servidor respondió HTML (Vista estándar)
			if (response.ok) {
				const htmlText = await response.text();
				this.renderView(htmlText, url, push, container);
			} else {
				// Errores HTTP 401/403/500
				if (response.status === 401 || response.status === 403) {
					this.navigate('/login', true);
					return;
				}
				throw new Error(`HTTP Error ${response.status}`);
			}

		} catch (error) {
			console.error('[AppRouter] Error en pipeline:', error);
			// Si algo crítico falla, recurrir al navegador
			window.location.href = url;
		} finally {
			document.body.classList.remove('spa-loading');
		}
	}

	/**
	 * Procesa respuestas JSON del backend sin pintar texto crudo en pantalla
	 */
	handleJsonResponse(data) {
		// Si el login fue exitoso (soporta varios formatos estándar de backend)
		const isSuccess = data.success === true || data.status === 'success' || data.token;

		if (isSuccess) {
			// Guardar token JWT si vino en la respuesta
			if (data.token) {
				localStorage.setItem('auth_token', data.token);
			}

			// REDIRECCIÓN LIMPIA A LA PÁGINA ANTERIOR
			// Usamos window.location.replace para recargar el header y sesión en el servidor
			// volviendo a donde el usuario estaba originalmente.
			const targetUrl = this.getPreviousUrl('/home');
			window.location.replace(targetUrl);
		} else {
			// Mostrar error devuelto por la API en caso de fallo
			alert(data.message || 'Error en la solicitud');
		}
	}

	/**
	 * Inyecta la nueva vista en el contenedor sin parpadeos
	 */
	renderView(htmlText, url, push, container) {
		const parser = new DOMParser();
		const doc = parser.parseFromString(htmlText, 'text/html');
		const newContent = doc.querySelector(this.containerSelector);

		if (!newContent || !container) {
			window.location.href = url;
			return;
		}

		// 1. Reemplazar HTML interno
		container.innerHTML = newContent.innerHTML;

		// 2. Título de página
		if (doc.title) {
			document.title = doc.title;
		}

		// 3. Modificar la barra de direcciones
		if (push) {
			window.history.pushState({ path: url }, '', url);
		}

		// 4. Reinicializar scripts que vengan en la nueva página
		this.runEmbeddedScripts(container);

		// 5. Scroll arriba
		window.scrollTo(0, 0);

		// 6. Disparar evento para componentes que requieran refresh
		document.dispatchEvent(new CustomEvent('app:page-loaded', {
			detail: { url, pathname: window.location.pathname }
		}));
	}

	/**
	 * Reejecuta scripts locales inyectados
	 */
	runEmbeddedScripts(container) {
		const scripts = container.querySelectorAll('script');
		scripts.forEach(oldScript => {
			const newScript = document.createElement('script');
			Array.from(oldScript.attributes).forEach(attr => newScript.setAttribute(attr.name, attr.value));
			newScript.textContent = oldScript.textContent;
			oldScript.parentNode.replaceChild(newScript, oldScript);
		});
	}
}

// Inicialización automática
document.addEventListener('DOMContentLoaded', () => {
	window.appRouter = new AppRouter({
		containerSelector: '.app-main.site-content'
	});
});