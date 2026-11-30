<?php
 /** config/database.php
 * Conexión PDO centralizada bajo Patrón Singleton, segura,
 * con soporte para Dotenv, control de instancia única y utilidades de criptografía.
 */

namespace Config; // <--- ESTO ES LO QUE FALTABA SEGÚN TU COMPOSER.JSON

// Importamos las clases globales necesarias correctamente
use PDO;
use PDOException;
use Exception;
use Dotenv\Dotenv; // <--- Importamos Dotenv desde el espacio global de proveedores externos


require_once __DIR__ . '/../vendor/autoload.php';

// Cargamos las variables de entorno desde la raíz del proyecto
$dotenv = Dotenv::createImmutable(__DIR__ . '/../');
$dotenv->safeLoad();

class Database {
	private static ?Database $instance = null;
	private ?PDO $connection = null;

	private string $host;
	private string $db_name;
	private string $username;
	private string $password;
	private string $port;
	private string $charset;

	/**
	 * Constructor privado para evitar la instanciación directa (Patrón Singleton).
	 * Lee las credenciales del .env y prueba la conexión de inmediato.
	 */
	private function __construct() {
		$this->host = $_ENV['DB_HOST'] ?? '127.0.0.1';
		$this->db_name = $_ENV['DB_NAME'] ?? '';
		$this->username = $_ENV['DB_USER'] ?? '';
		$this->password = $_ENV['DB_PASS'] ?? '';
		$this->port = $_ENV['DB_PORT'] ?? '3306';
		$this->charset = $_ENV['DB_CHARSET'] ?? 'utf8mb4';

		$this->connect();
	}

	/**
	 * Ejecuta la conexión PDO y valida la integridad de las credenciales.
	 */
	private function connect(): void {
		try {
			$dsn = "mysql:host={$this->host};port={$this->port};dbname={$this->db_name};charset={$this->charset}";

			$options = [
				PDO::ATTR_ERRMODE			=> PDO::ERRMODE_EXCEPTION,
				PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
				PDO::ATTR_EMULATE_PREPARES   => false, // Máxima seguridad contra SQL Injection
			];

			$this->connection = new PDO($dsn, $this->username, $this->password, $options);

		} catch (PDOException $e) {
			// En producción, evita mostrar detalles finos de la conexión por seguridad
			throw new Exception("Error crítico de conexión a la Base de Datos: " . $e->getMessage());
		}
	}

	/**
	 * Método público estático para obtener la única instancia de la clase (Singleton).
	 * Garantiza que nunca se abran múltiples conexiones concurrentes innecesarias.
	 */
	public static function getInstance(): Database {
		if (self::$instance === null) {
			self::$instance = new Database();
		}
		return self::$instance;
	}

	/**
	 * Retorna el objeto PDO activo para realizar consultas preparadas.
	 */
	public function getConnection(): PDO {
		return $this->connection;
	}

	/**
	 * Método de test explícito para verificar que las credenciales del .env
	 * y la conectividad con el servidor responden correctamente.
	 */
	public function testConnection(): array {
		try {
			$stmt = $this->connection->query("SELECT VERSION() as version, DATABASE() as current_db");
			$result = $stmt->fetch();

			return [
				"status" => "success",
				"message" => "¡Conexión exitosa a la base de datos `librosandinos_auth_sys`!",
				"database" => $result['current_db'],
				"mysql_version" => $result['version'],
				"host" => $this->host
			];
		} catch (Exception $e) {
			return [
				"status" => "error",
				"message" => "Fallo en la prueba de conexión: " . $e->getMessage()
			];
		}
	}

	/**
	 * Encripta una contraseña de forma segura usando el algoritmo nativo por defecto (Bcrypt / Argon2).
	 * Esta cadena es irreversible por diseño de seguridad (ideal para contraseñas de usuarios).
	 */
	public static function hashPassword(string $password): string {
		return password_hash($password, PASSWORD_DEFAULT);
	}

	/**
	 * Verifica si una contraseña en texto plano coincide con su respectivo hash almacenado.
	 */
	public static function verifyPassword(string $password, string $hash): bool {
		return password_verify($password, $hash);
	}

	/**
	 * Evita la clonación del objeto (Protección Singleton).
	 */
	private function __clone() {}

	/**
	 * Evita la deserialización del objeto (Protección Singleton).
	 */
	public function __wakeup() {
		throw new Exception("No se permite deserializar una instancia de Singleton.");
	}
}