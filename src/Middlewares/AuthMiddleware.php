<?php

namespace Src\Middlewares;

// Importamos el servicio JWT que creamos antes para poder validar el token
use Src\Services\JwtService;

class AuthMiddleware {

	/**
	 * Intercepta la petición HTTP, busca el token Bearer en los Headers,
	 * lo valida criptográficamente y retorna los datos del usuario si es correcto.
	 *
	 * @return array|null Retorna el payload del token si es válido, de lo contrario corta la ejecución (401).
	 */
	public static function handle(): ?array {

		// 1. Forzamos que la respuesta del middleware sea siempre en formato JSON
		header('Content-Type: application/json; charset=utf-8');

		$authHeader = '';

		// 2. Intentamos capturar la cabecera 'Authorization' usando la variable global de servidor ($_SERVER)
		// Es la forma más directa y compatible con la mayoría de servidores web (Apache, Nginx, etc.)
		if (isset($_SERVER['HTTP_AUTHORIZATION'])) {
			$authHeader = trim($_SERVER['HTTP_AUTHORIZATION']);
		}
		// 3. Si no está en $_SERVER, recurrimos a apache_request_headers() como método alternativo
		elseif (function_exists('apache_request_headers')) {
			$headers = apache_request_headers();
			$authHeader = $headers['Authorization'] ?? $headers['authorization'] ?? '';
		}

		// 4. Validamos si la cabecera está vacía o si no cumple con el formato estándar 'Bearer <token>'
		// Usamos una expresión regular (preg_match) para asegurar que comience exactamente con la palabra 'Bearer '
		if (empty($authHeader) || !preg_match('/^Bearer\s+(\S+)$/i', $authHeader, $matches)) {
			http_response_code(401); // Código HTTP 401: No autorizado (Unauthorized)
			echo json_encode([
				"status"  => "error",
				"message" => "Token de acceso no proporcionado o formato de cabecera incorrecto."
			]);
			exit; // Detenemos la ejecución de manera fulminante
		}

		// 5. Extraemos únicamente el token limpio de la coincidencia de la expresión regular
		$jwt = $matches[1];

		// 6. Llamamos al servicio JWT para que verifique la firma secreta y la fecha de expiración
		$userData = JwtService::validateToken($jwt);

		// 7. Si el método validateToken retorna null, significa que el token es falso, fue alterado o ya expiró
		if (!$userData) {
			http_response_code(401); // No autorizado
			echo json_encode([
				"status"  => "error",
				"message" => "Token inválido, alterado o expirado."
			]);
			exit; // Detenemos la ejecución
		}

		// 8. Si todo sale bien, el token es legítimo. Retornamos los datos internos
		// (user_id, empresa_id, roles) para que la ruta o controlador pueda usarlos si lo necesita.
		return $userData;
	}
}