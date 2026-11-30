<?php
/**
 * src/Services/JwtService.php
 * Servicio encargado de la emisión, firma criptográfica, decodificación
 * y validación de JSON Web Tokens (JWT) para la autenticación stateless.
 */

namespace Src\Services;

use Firebase\JWT\JWT;
use Firebase\JWT\Key;
use Firebase\JWT\ExpiredException;
use Exception;

class JwtService {
	private string $secretKey;
	private string $issuer;
	private int $expirationTime;

	/**
	 * Inicializa las configuraciones de seguridad del token leyendo el entorno (.env).
	 */
	public function __construct() {
		// Llave secreta robusta almacenada en el entorno (nunca hardcodeada)
		$this->secretKey = $_ENV['JWT_SECRET'] ?? 'clave_secreta_por_defecto_muy_insegura_cambiar_en_env';

		// Identificador del emisor (tu microservicio auth_sys)
		$this->issuer = $_ENV['JWT_ISSUER'] ?? 'librosandinos_auth_sys';

		// Tiempo de vida del token en segundos (por defecto 8 horas = 28800s)
		$this->expirationTime = (int) ($_ENV['JWT_EXPIRATION'] ?? 28800);
	}

	/**
	 * Genera y firma un nuevo JWT para un usuario autenticado.
	 *
	 * @param int $userId ID único del usuario (`users_auth`)
	 * @param string $email Correo electrónico del usuario
	 * @param int|null $empresaId ID de la empresa activa seleccionada en la sesión (Multi-Tenant)
	 * @param array $rolesAndPermissions Arreglo con roles y permisos efectivos para el contexto
	 * @return string Token JWT firmado en formato Base64URL
	 */
	public function generateToken(int $userId, string $email, ?int $empresaId = null, array $rolesAndPermissions = []): string {
		$issuedAt = time();
		$expire = $issuedAt + $this->expirationTime;

		$payload = [
			'iss' => $this->issuer,		  // Emisor del token
			'iat' => $issuedAt,			  // Hora en que fue emitido (Issued At)
			'nbf' => $issuedAt,			  // No activo antes de (Not Before)
			'exp' => $expire,				// Expiración del token (Expiration Time)
			'data' => [
				'user_id' => $userId,
				'email' => $email,
				'empresa_id' => $empresaId,
				'acl' => $rolesAndPermissions // Lista rápida de permisos para autorizaciones en frontend/backend
			]
		];

		// Se firma utilizando el algoritmo estándar HMAC con SHA-256 (HS256)
		return JWT::encode($payload, $this->secretKey, 'HS256');
	}

	/**
	 * Valida, decodifica y retorna el payload de un token JWT.
	 * Lanza excepciones detalladas si el token expiró, fue alterado o es inválido.
	 *
	 * @param string $jwt Token enviado por el cliente (típicamente en la cabecera Authorization Bearer)
	 * @return array Datos internos (payload->data) del usuario si el token es legítimo
	 * @throws Exception Si el token es inválido, manipulado o expiró
	 */
	public function validateToken(string $jwt): array {
		try {
			if (empty($jwt)) {
				throw new Exception("El token JWT no puede estar vacío.");
			}

			// Decodificamos y validamos la firma criptográfica con la llave secreta
			$decoded = JWT::decode($jwt, new Key($this->secretKey, 'HS256'));

			// Validamos que el emisor coincida con nuestro sistema
			if ($decoded->iss !== $this->issuer) {
				throw new Exception("El emisor (iss) del token no es válido.");
			}

			// Retornamos los datos internos casteados a un array asociativo
			return (array) $decoded->data;

		} catch (ExpiredException $e) {
			throw new Exception("El token de acceso ha expirado. Por favor, inicie sesión nuevamente.");
		} catch (\Firebase\JWT\SignatureInvalidException $e) {
			throw new Exception("La firma del token JWT es inválida o fue alterada.");
		} catch (Exception $e) {
			throw new Exception("Error de autenticación del token: " . $e->getMessage());
		}
	}

	/**
	 * Extrae de forma limpia el token JWT de la cabecera HTTP "Authorization: Bearer <token>".
	 *
	 * @return string|null Retorna el token limpio o null si no viene presente en la petición
	 */
	public static function extractBearerToken(): ?string {
		$headers = null;

		if (isset($_SERVER['Authorization'])) {
			$headers = trim($_SERVER['Authorization']);
		} elseif (isset($_SERVER['HTTP_AUTHORIZATION'])) { // Nginx o Apache en configuraciones específicas
			$headers = trim($_SERVER['HTTP_AUTHORIZATION']);
		} elseif (function_exists('apache_request_headers')) {
			$requestHeaders = apache_request_headers();
			$requestHeaders = array_combine(array_map('ucwords', array_keys($requestHeaders)), array_values($requestHeaders));
			if (isset($requestHeaders['Authorization'])) {
				$headers = trim($requestHeaders['Authorization']);
			}
		}

		if (!empty($headers)) {
			if (preg_match('/Bearer\s(\S+)/', $headers, $matches)) {
				return $matches[1];
			}
		}

		return null;
	}
}