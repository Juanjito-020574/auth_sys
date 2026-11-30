<?php
/**
 * ==============================================================================
 * ARCHIVO: src/Controllers/AuthController.php
 * DESCRIPCIÓN: Controlador central de autenticación (API-First / Web Híbrido).
 *              Maneja el inicio de sesión (emisión de JWT y sesión web)
 *              y el cierre de sesión de forma segura y estructurada.
 * ==============================================================================
 */

namespace Src\Controllers;

// Importación de modelos y servicios necesarios
use Src\Models\User;
use Src\Services\JwtService;
use Config\Database;
use Exception;

class AuthController {

	/**
	 * Procesa la petición de inicio de sesión (Login).
	 * Recibe credenciales vía JSON o POST, valida contra la base de datos,
	 * gestiona la sesión de PHP (para vistas web) y emite un Token JWT (para APIs).
	 *
	 * @return array Respuesta estructurada en formato JSON/Array.
	 */
	public function login(): array {
		try {
			// 1. Captura universal y segura de datos de entrada (Soporta JSON crudo o formularios POST)
			$rawInput = file_get_contents('php://input');
			$input = json_decode($rawInput, true);

			if (empty($input) || !is_array($input)) {
				$input = !empty($_POST) ? $_POST : $_REQUEST;
			}

			// Extraemos email y password de manera blindada
			$email = trim($input['email'] ?? $input['username'] ?? '');
			$password = $input['password'] ?? '';

			// 2. Validación de campos obligatorios vacíos
			if (empty($email) || empty($password)) {
				http_response_code(400); // Bad Request
				return [
					"status" => "error",
					"code" => 400,
					"message" => "El correo electrónico y la contraseña son obligatorios."
				];
			}

			// 3. Buscar el usuario en la base de datos centralizada mediante el modelo
			$user = User::findByEmail($email);

			if (!$user) {
				http_response_code(401); // Unauthorized
				return [
					"status" => "error",
					"code" => 401,
					"message" => "Credenciales inválidas. Verifique su correo o contraseña."
				];
			}

			// 4. Validar el estado del usuario en el sistema (ej. activo = 1)
			if ((int) $user['sys_status'] !== 1) {
				http_response_code(403); // Forbidden
				return [
					"status" => "error",
					"code" => 403,
					"message" => "Su cuenta se encuentra inactiva o suspendida. Contacte al administrador."
				];
			}

			// 5. Verificar la contraseña cifrada (Bcrypt contra 'Password123!')
			if (!Database::verifyPassword($password, $user['password_hash'])) {
				http_response_code(401); // Unauthorized
				return [
					"status" => "error",
					"code" => 401,
					"message" => "Credenciales inválidas. Verifique su correo o contraseña."
				];
			}

			// 6. Consultar las empresas y roles asociados a este usuario (Multi-Tenant)
			$empresas = User::getEmpresasByUserId($user['user_id']);
			$defaultEmpresaId = !empty($empresas) ? $empresas[0]['empresa_id'] : null;

			// 7. Generar el Token JWT seguro utilizando nuestro JwtService
			$jwtService = new JwtService();
			$tokenData = [
				'nombres' => $user['nombres'] ?? 'Usuario',
				'apellidos' => $user['apellidos'] ?? '',
				'is_global_admin' => (bool) $user['is_global_admin'],
				'empresas_asociadas' => $empresas
			];

			$token = $jwtService->generateToken(
				(int) $user['user_id'],
				$user['email'],
				$defaultEmpresaId ? (int) $defaultEmpresaId : null,
				$tokenData
			);

			// 8. Detectar si la petición es una API externa o una llamada asíncrona por cabecera
			$isApiRequest = (str_starts_with($_GET['route'] ?? '', 'api/') || !empty($_SERVER['HTTP_X_REQUESTED_WITH']));

			// 9. Registrar la sesión nativa de PHP para la web local si NO es una API externa
			if (!$isApiRequest) {
				$_SESSION['user_id']    = (int) $user['user_id'];
				$_SESSION['user_email'] = $user['email'];
				$_SESSION['user_name']  = $user['nombres'] ?? 'Usuario';
				$_SESSION['empresa_id'] = $defaultEmpresaId;
				$_SESSION['empresas']   = $empresas;
				$_SESSION['jwt_token']  = $token;

				// En lugar de header("Location: /") que duplica el historial,
				// inyectamos un script JS que hace un replace limpio de la página actual:
//				echo "<script type='text/javascript'>window.location.replace('/');</script>";
//				exit;
			}

			// 10. Respuesta exitosa estructurada en formato JSON puro (Para APIs)
			http_response_code(200); // OK
			return [
				"status" => "success",
				"code" => 200,
				"message" => "¡Inicio de sesión exitoso!",
				"data" => [
					"token" => $token,
					"token_type" => "Bearer",
					"user" => [
						"user_id" => (int) $user['user_id'],
						"email" => $user['email'],
						"nombres" => $user['nombres'] ?? '',
						"apellidos" => $user['apellidos'] ?? '',
						"is_global_admin" => (bool) $user['is_global_admin']
					],
					"empresas" => $empresas
				]
			];

		} catch (Exception $e) {
			// Captura de errores críticos inesperados del servidor
			http_response_code(500); // Internal Server Error
			return [
				"status" => "error",
				"code" => 500,
				"message" => "Error interno al procesar el inicio de sesión.",
				"debug" => $e->getMessage()
			];
		}
	}

	/**
	 * Cierra la sesión activa del usuario.
	 * Destruye la sesión de PHP y limpia las cookies de almacenamiento local.
	 *
	 * @return array Respuesta estructurada confirmando el cierre de sesión.
	 */
	public function logout(): array {
		try {
			// 1. Limpiar todas las variables globales del arreglo de sesión
			$_SESSION = [];

			// 2. Invalidar y expirar la cookie de sesión del navegador si existe
			if (ini_get("session.use_cookies")) {
				$params = session_get_cookie_params();
				setcookie(
					session_name(),
					'',
					time() - 42000,
					$params["path"],
					$params["domain"],
					$params["secure"],
					$params["httponly"]
				);
			}

			// 3. Destruir formalmente la sesión en el servidor
			session_destroy();

			// 4. Retornar respuesta exitosa en JSON o redirección web
			$isApiRequest = (str_starts_with($_GET['route'] ?? '', 'api/'));
			if (!$isApiRequest) {
				header("Location: /");
				exit;
			}

			http_response_code(200);
			return [
				"status" => "success",
				"code" => 200,
				"message" => "Sesión cerrada correctamente."
			];

		} catch (Exception $e) {
			http_response_code(500);
			return [
				"status" => "error",
				"code" => 500,
				"message" => "Error al intentar cerrar la sesión.",
				"debug" => $e->getMessage()
			];
		}
	}
}