<?php
/**
 * Script temporal para probar el Middleware y las rutas protegidas
 */
require_once __DIR__ . '/../../vendor/autoload.php';

// Cargamos entorno
use Dotenv\Dotenv;
$dotenv = Dotenv::createImmutable(__DIR__ . '/../../');
$dotenv->load();

header('Content-Type: text/html; charset=utf-8');
echo "<h1>Ì†ΩÌª°Ô∏è Prueba del Middleware de Autenticaci√≥n</h1><hr>";

// Generamos un token v√°lido r√°pidamente para probar
$tokenValido = \Src\Services\JwtService::generateToken(2, 1, ['Gerente']);

echo "<h3>Escenario A: Simulando petici√≥n SIN Token (El Middleware debe bloquear)</h3>";
echo "<p>Si intentamos acceder sin token, el middleware interrumpe la ejecuci√≥n.</p>";

echo "<h3>Escenario B: Simulando petici√≥n CON Token v√°lido</h3>";
echo "<p>Token generado para la prueba:</p>";
echo "<textarea style='width:100%; height:50px;'>Bearer {$tokenValido}</textarea>";

echo "<p>Para probar esto de forma real, puedes hacer una petici√≥n POST o GET usando herramientas como Postman, Thunder Client o cURL enviando en los Headers:</p>";
echo "<code>Authorization: Bearer [Pega_Tu_Token_Aqui]</code>";