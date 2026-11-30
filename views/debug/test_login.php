<?php
/**
 * Script de depuración y prueba rápida de Login
 * Ubicación: views/debug/test_login.php
 */

// Cargamos el autoloader de Composer para tener acceso a las clases, PDO y variables de entorno
require_once __DIR__ . '/../../vendor/autoload.php';

// Cargamos las variables de entorno (.env)
use Dotenv\Dotenv;
$dotenv = Dotenv::createImmutable(__DIR__ . '/../../');
$dotenv->load();

use Config\Database;
use Src\Models\User;
use Src\Services\JwtService;

// Forzamos cabecera HTML para leerlo cómodamente en el navegador
header('Content-Type: text/html; charset=utf-8');

echo "<h1>������ Panel de Pruebas - auth_sys (ERP Libros Andinos)</h1>";
echo "<hr>";

// PRUEBA 1: Verificar Conexión a la Base de Datos
echo "<h3>1. Probando Conexión PDO (Database Singleton)...</h3>";
try {
	$db = Database::getConnection();
	echo "<p style='color: green;'>✅ ¡Conexión a la Base de Datos exitosa!</p>";
} catch (\Exception $e) {
	echo "<p style='color: red;'>❌ Error de conexión: " . $e->getMessage() . "</p>";
	exit;
}

// PRUEBA 2: Buscar un usuario de prueba en la Base de Datos
// Cambia este correo por uno real que tengas registrado en tu tabla 'users_auth'
$correoPrueba = "taller@vallecarp.bo";

echo "<h3>2. Buscando usuario de prueba: <code>{$correoPrueba}</code>...</h3>";
$user = User::findByEmail($correoPrueba);

if ($user) {
	echo "<p style='color: green;'>✅ ¡Usuario encontrado en la BD!</p>";
	echo "<pre>";
	print_r($user);
	echo "</pre>";

	$userId = (int) $user['user_id'];

	// PRUEBA 3: Buscar Empresa Activa (Multi-Tenant)
	echo "<h3>3. Buscando empresa activa para el usuario ID: {$userId}...</h3>";
	$empresaId = User::getFirstEmpresaIdForUser($userId);

	if ($empresaId) {
		echo "<p style='color: green;'>✅ Empresa encontrada. ID de Empresa: <strong>{$empresaId}</strong></p>";
	} else {
		echo "<p style='color: orange;'>⚠️ El usuario existe pero no tiene ninguna empresa activa asignada en 'empresa_usuarios'.</p>";
		$empresaId = 1; // Valor por defecto temporal para la prueba si es necesario
	}

	// PRUEBA 4: Obtener Roles
	echo "<h3>4. Consultando roles del usuario...</h3>";
	$roles = User::getRolesForUserAndEmpresa($userId, $empresaId);
	echo "<p style='color: green;'>✅ Roles obtenidos: " . implode(', ', $roles) . "</p>";

	// PRUEBA 5: Generar Token JWT de prueba
	echo "<h3>5. Generando Token JWT de Acceso...</h3>";
	$token = JwtService::generateToken($userId, $empresaId, $roles);
	echo "<p style='color: green;'>✅ ¡Token generado con éxito!</p>";
	echo "<textarea style='width: 100%; height: 80px; font-family: monospace;'>{$token}</textarea>";

} else {
	echo "<p style='color: red;'>❌ No se encontró ningún usuario con el correo: <code>{$correoPrueba}</code> en la tabla 'users_auth'.</p>";
	echo "<p><em>Sugerencia: Asegúrate de cambiar la variable \$correoPrueba en este archivo por un correo real que tengas en tu base de datos.</em></p>";
}

echo "<hr>";
echo "<p><b>Prueba finalizada.</b> Si todos los pasos anteriores tienen check verde ✅, tu núcleo de autenticación está funcionando al 100%.</p>";