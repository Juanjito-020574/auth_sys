<?php
/**
 * src/Models/User.php
 * Modelo encargado de interactuar con las tablas de autenticación y perfiles,
 * realizando consultas seguras mediante PDO.
 */

namespace Src\Models;

use Config\Database;
use PDO;
use Exception;

class User {

	/**
	 * Busca un usuario activo por su correo electrónico en la tabla users_auth
	 * y opcionalmente une su información de perfil.
	 *
	 * @param string $email
	 * @return array|null Retorna el arreglo asociativo con los datos del usuario o null si no existe
	 */
	public static function findByEmail(string $email): ?array {
		try {
			$db = Database::getInstance()->getConnection();

			$sql = "SELECT u.user_id, u.email, u.password_hash, u.is_global_admin, u.sys_status,
						   p.nombres, p.apellidos, p.telefono, p.avatar_url
					FROM users_auth u
					LEFT JOIN users_profile p ON u.user_id = p.user_id
					WHERE u.email = :email AND u.deleted_at IS NULL
					LIMIT 1";

			$stmt = $db->prepare($sql);
			$stmt->execute(['email' => $email]);
			$user = $stmt->fetch(PDO::FETCH_ASSOC);

			return $user ? $user : null;

		} catch (Exception $e) {
			throw new Exception("Error al consultar el usuario en la base de datos: " . $e->getMessage());
		}
	}

	/**
	 * Obtiene las empresas y roles asociados a un usuario (Soporte Multi-Tenant).
	 *
	 * @param int $userId
	 * @return array
	 */
	public static function getEmpresasByUserId(int $userId): array {
		try {
			$db = Database::getInstance()->getConnection();

			$sql = "SELECT eu.empresa_id, e.razon_social, e.nombre_comercial, eu.rol_id, r.nombre_rol, eu.puesto_personalizado
					FROM empresa_usuarios eu
					INNER JOIN empresas e ON eu.empresa_id = e.empresa_id
					INNER JOIN roles r ON eu.rol_id = r.rol_id
					WHERE eu.user_id = :user_id AND eu.sys_status = 'ACTIVE' AND e.deleted_at IS NULL";

			$stmt = $db->prepare($sql);
			$stmt->execute(['user_id' => $userId]);
			return $stmt->fetchAll(PDO::FETCH_ASSOC);

		} catch (Exception $e) {
			throw new Exception("Error al consultar las empresas del usuario: " . $e->getMessage());
		}
	}
}