<?php
/**
 * ==============================================================================
 * ARCHIVO: public/index.php
 * DESCRIPCIÓN: Front Controller central del microservicio `auth_sys`.
 *				Actúa como el núcleo de redirección, seguridad, control de CORS,
 *				y enrutamiento unificado basado en respuestas de datos (JSON)
 *				con renderizado web opcional para el entorno local.
 * ==============================================================================
 */

// 1. INICIALIZACIÓN DE SESIÓN Y CARGA DE DEPENDENCIAS
// Iniciamos la sesión nativa de PHP (útil para el manejo de vistas web del panel de administración).
session_start();

// Cargamos el autoloader de Composer para tener disponibles todas las librerías (como Dotenv, Firebase JWT, etc.)
require_once __DIR__ . '/../vendor/autoload.php';


// 2. CONFIGURACIÓN DEL ENTORNO (DOTENV)
// Importamos la librería de variables de entorno apuntando a la raíz del proyecto.
use Dotenv\Dotenv;
$dotenv = Dotenv::createImmutable(dirname(__DIR__));
$dotenv->safeLoad();


// 3. GESTIÓN DE ERRORES SEGÚN EL MUNDO (LOCAL VS PRODUCCIÓN)
// Leemos la variable APP_DEBUG del .env. Si está en true, mostramos errores; si está en false, los ocultamos por seguridad.
$isDebug = filter_var($_ENV['APP_DEBUG'] ?? false, FILTER_VALIDATE_BOOLEAN);
if ($isDebug) {
	ini_set('display_errors', '1');
	ini_set('display_startup_errors', '1');
	error_reporting(E_ALL);
} else {
	ini_set('display_errors', '0');
	error_reporting(0);
}


// 4. POLÍTICAS DE CORS (CROSS-ORIGIN RESOURCE SHARING) Y CABECERAS HTTP
// Permitimos que los sistemas autorizados de Libros Andinos consuman esta API desde otros dominios.
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With, X-Client-Signature");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");

// Si el navegador envía una petición de tipo "Preflight" (OPTIONS), respondemos OK inmediatamente y cortamos ejecución.
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
	http_response_code(200);
	exit();
}


// 5. CAPTURA Y LIMPIEZA DE LA RUTA SOLICITADA
// Obtenemos la variable 'route' enviada por el archivo .htaccess y eliminamos slashes sobrantes al inicio/final.
$route = $_GET['route'] ?? '';
$route = trim($route, '/');


// 6. DETECCIÓN DE PETICIÓN EXTERNA ($isApi)
// Si la ruta comienza con 'api/' o viene la cabecera AJAX, se considera una petición puramente externa (API).
$isApi = (str_starts_with($route, 'api/') || (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) && strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest'));


// 7. BLOQUE PRINCIPAL DE ENRUTAMIENTO Y PROCESAMIENTO DE DATOS
try {
	// Definimos por defecto que nuestra respuesta base será un arreglo de datos (JSON-Ready)
	$responsePayload = null;
	$viewToRender = null; // Vista opcional si es entorno web local

	// Limpiamos la ruta de prefijos de API si los trae
	$cleanRoute = preg_replace('/^api\/v[0-9]+\//', '', $route);

	// Enrutador centralizado unificado
	switch ($cleanRoute) {

		case '':
		case 'home':
		case 'home.php':
			$responsePayload = [
				"status" => "success",
				"message" => "Bienvenido al núcleo de identidad de Libros Andinos",
				"data" => []
			];
			$viewToRender = 'home.php';
			break;

		case 'test-db':
		case 'test_db.php':
			// Lógica de diagnóstico de base de datos directa para la respuesta de datos
			$responsePayload = [
				"status" => "success",
				"message" => "Datos de prueba de base de datos cargados.",
				"data" => []
			];
			$viewToRender = 'test_db.php';
			break;

		case 'test-jwt':
		case 'test_jwt.php':
			$responsePayload = [
				"status" => "success",
				"message" => "Datos de prueba JWT cargados.",
				"data" => []
			];
			$viewToRender = 'test_jwt.php';
			break;

		case 'login':
		case 'login.php':
		case 'auth/login':
			$authController = new \Src\Controllers\AuthController();
			$responsePayload = $authController->login();
			// El login por defecto es estrictamente JSON para procesarse vía Fetch / Modal o API externa
			$isApi = true;
			break;

		case 'logout':
		case 'auth/logout':
			$authController = new \Src\Controllers\AuthController();
			$responsePayload = $authController->logout();
			$isApi = true;
			break;

		case 'auth/verify':
			$responsePayload = [
				"status" => "success",
				"code" => 200,
				"message" => "Endpoint de verificación de token operativo."
			];
			$isApi = true;
			break;

		default:
			http_response_code(404);
			$responsePayload = [
				"status" => "error",
				"code" => 404,
				"message" => "La ruta o endpoint solicitado no existe.",
				"route" => $route
			];
			$viewToRender = '404';
			break;
	}

	// 8. SALIDA DE DATOS: ¿API Externa o Renderizado Web Local?
	if ($isApi) {
		// Si es una petición externa ($isApi == true), devolvemos JSON puro directamente
		header('Content-Type: application/json; charset=UTF-8');
		echo json_encode($responsePayload);
		exit;
	} else {
		// ==========================================
		// ENTORNO WEB LOCAL (Renderizado HTML)
		// ==========================================
		header('Content-Type: text/html; charset=UTF-8');

		// Título por defecto de las páginas web (las vistas pueden sobreescribirlo si desean)
		$pageTitle = "Auth Sys - Núcleo de Identidad y RRHH";

		// INVOCAMOS ÚNICAMENTE NUESTRO MOTOR CENTRAL (views/layouts/renderer.php)
		// Le pasamos el control. El renderer se encargará de validar la existencia
		// de la vista ($viewToRender), envolverla con header/footer e inyectar los datos ($responsePayload).
		include_once __DIR__ . '/../views/layouts/renderer.php';
	}

} catch (Exception $e) {
	// ==========================================
	// MANEJADOR GLOBAL DE EXCEPCIONES Y ERRORES
	// ==========================================
	if ($isApi ?? false) {
		http_response_code(500);
		header('Content-Type: application/json; charset=UTF-8');
		echo json_encode([
			"status" => "error",
			"code" => 500,
			"message" => "Error interno crítico en el servidor.",
			"debug_message" => $isDebug ? $e->getMessage() : "Ocurrió un error inesperado."
		]);
	} else {
		http_response_code(500);
		echo "<div style='max-width: 600px; margin: 50px auto; padding: 20px; background: #fff3f3; border: 1px solid #ffc9c9; border-radius: 8px; font-family: sans-serif;'>";
		echo "<h2 style='color: #c92a2a; margin-top: 0;'>⚠️ Error Crítico en el Sistema</h2>";
		echo "<p>Lo sentimos, ha ocurrido un problema procesando tu solicitud.</p>";
		if ($isDebug) {
			echo "<pre style='background: #fff; padding: 10px; border: 1px solid #ddd; overflow-x: auto;'><code>" . htmlspecialchars($e->getMessage()) . "\nEn: " . $e->getFile() . " línea " . $e->getLine() . "</code></pre>";
		}
		echo "<br><a href='/' style='background: #333; color: #fff; padding: 8px 15px; text-decoration: none; border-radius: 4px;'>Ir al Inicio</a>";
		echo "</div>";
	}
}