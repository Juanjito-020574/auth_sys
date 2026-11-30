<?php
// Comprobación rápida del .env
// Cargar el autoloader de Composer
require_once __DIR__ . '/../vendor/autoload.php';

// Cargar la configuración de la Base de Datos
require_once __DIR__ .'/../config/Database.php';

Database::test();

echo "<h3>Diagnóstico del .env:</h3>";
echo "DB_HOST: " . ($_ENV['DB_HOST'] ?? 'NO LEÍDO') . "<br>";
echo "DB_NAME: " . ($_ENV['DB_NAME'] ?? 'NO LEÍDO') . "<br>";
echo "DB_USER: " . ($_ENV['DB_USER'] ?? 'NO LEÍDO') . "<br>";
// public/test_db.php - Diagnóstico directo de PDO
ini_set('display_errors', 1);
error_reporting(E_ALL);

echo "<h1>Diagnóstico de Conexión a Base de Datos</h1>";

// ⚠️ PRUEBA CAMBIAR ESTOS 4 DATOS POR LOS REALES DE TU CPANEL (incluyendo prefijos si los usa tu hosting)
$host = '127.0.0.1';
$db   = 'librosandinos_auth_sys'; // ¿Lleva prefijo tipo cpanel_librosandinos_auth_sys?
$user = 'librosandinos_mysql';	// ¿Lleva prefijo tipo cpanel_librosandinos_mysql?
$pass = 'mysql_2019';

try {
	$dsn = "mysql:host=$host;dbname=$db;charset=utf8mb4";
	$options = [
		PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
		PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
	];

	$pdo = new PDO($dsn, $user, $pass, $options);
	echo "<p style='color:green; font-weight:bold;'>¡CONEXIÓN EXITOSA A MYSQL!</p>";

	// Intentar consultar la tabla users_auth
	$stmt = $pdo->query("SELECT user_id, email FROM users_auth LIMIT 1");
	$usuario = $stmt->fetch();

	if ($usuario) {
		echo "<p>Primer usuario encontrado en la tabla <code>users_auth</code>:</p>";
		echo "<pre>" . print_r($usuario, true) . "</pre>";
	} else {
		echo "<p style='color:orange;'>La conexión fue exitosa, pero la tabla <code>users_auth</code> está vacía.</p>";
	}

} catch (\PDOException $e) {
	echo "<p style='color:red; font-weight:bold;'>ERROR DE CONEXIÓN PDO:</p>";
	echo "<pre>" . $e->getMessage() . "</pre>";
}