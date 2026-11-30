<?php
/**
 * views/pages/test_jwt.php
 * Script de prueba y diagnóstico para verificar el funcionamiento de JwtService
 * (Generación, Validación y Resistencia a manipulación de Tokens).
 */

// Mostrar errores solo en entorno de desarrollo (puedes controlarlo con APP_DEBUG en .env)
ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL);

// 1. Cargar autoloader desde la raíz del proyecto (sube 2 niveles desde views/pages/)
$autoloadPath = dirname(__DIR__, 2) . '/vendor/autoload.php';
if (file_exists($autoloadPath)) {
	require_once $autoloadPath;
}

// 2. Cargar variables de entorno (.env) de forma segura si aún no están cargadas
if (class_exists(\Dotenv\Dotenv::class) && file_exists(dirname(__DIR__, 2) . '/.env')) {
	\Dotenv\Dotenv::createImmutable(dirname(__DIR__, 2))->safeLoad();
}

// 3. Namespace corregido según composer.json ("Src\\": "src/")
use Src\Services\JwtService;

// Helper local para escapar texto HTML de forma segura
$e = static fn($val): string => htmlspecialchars((string) $val, ENT_QUOTES, 'UTF-8');

/*
 * NOTA SOBRE LAYOUT:
 * Si tu router (index.php) NO incluye automáticamente header.php y footer.php
 * antes/después de esta vista, descomenta las siguientes líneas de header y footer.
 */
// $pageTitle = 'Test JWT - Auth Sys';
// require_once dirname(__DIR__) . '/layouts/header.php';
?>

<div class="page-header">
	<div>
		<h1 class="page-title">Diagnóstico del Servicio JWT</h1>
		<div class="breadcrumb">Sistema / Diagnóstico / Test JWT</div>
	</div>
	<a href="/test-jwt" class="btn btn-secondary">
		<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
			<polyline points="23 4 23 10 17 10"/>
			<path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
		</svg>
		<span>Ejecutar Prueba de Nuevo</span>
	</a>
</div>

<?php
try {
	// 1. Instanciar el servicio JWT
	$jwtService = new JwtService();
	?>
	<div class="alert alert-success" role="status">
		<span><strong>[OK]</strong> <code>Src\Services\JwtService</code> instanciado correctamente.</span>
		<span class="badge badge-success">Servicio Activo</span>
	</div>

	<?php
	// 2. Simular datos de un usuario de prueba (Multi-Tenant)
	$userId = 15;
	$email = "gerente@empresa-test.com";
	$empresaId = 3;
	$permissions = ["invoices.create", "invoices.read", "reports.finance"];

	// 3. Generar el Token
	$token = $jwtService->generateToken($userId, $email, $empresaId, $permissions);
	?>
	<section class="ui-card">
		<div class="card-header">
			<div>
				<h3 class="card-title">1. Generación de Token JWT</h3>
				<p class="card-subtitle">Token firmado con los metadatos Multi-Tenant del usuario de prueba</p>
			</div>
			<span class="badge badge-success">Generado</span>
		</div>

		<p class="form-label">Token JWT resultante:</p>
		<code class="code-box"><?= $e($token) ?></code>
	</section>

	<?php
	// 4. Validar y Decodificar el Token recién creado
	$payloadData = $jwtService->validateToken($token);
	$aclList = is_array($payloadData['acl'] ?? null) ? $payloadData['acl'] : [];
	?>
	<section class="ui-card">
		<div class="card-header">
			<div>
				<h3 class="card-title">2. Validación y Datos del Payload</h3>
				<p class="card-subtitle">Información decodificada tras verificar la firma criptográfica</p>
			</div>
			<span class="badge badge-success">Válido</span>
		</div>

		<div class="dynamic-table-container">
			<table class="dynamic-table">
				<thead>
					<tr>
						<th>Campo del Payload</th>
						<th>Valor Decodificado</th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td><strong>User ID</strong></td>
						<td class="font-mono"><?= $e($payloadData['user_id'] ?? '-') ?></td>
					</tr>
					<tr>
						<td><strong>Email</strong></td>
						<td><?= $e($payloadData['email'] ?? '-') ?></td>
					</tr>
					<tr>
						<td><strong>Empresa ID (Tenant)</strong></td>
						<td class="font-mono"><?= $e($payloadData['empresa_id'] ?? '-') ?></td>
					</tr>
					<tr>
						<td><strong>Permisos (ACL)</strong></td>
						<td>
							<?php if (!empty($aclList)): ?>
								<?php foreach ($aclList as $permiso): ?>
									<span class="badge badge-success"><?= $e($permiso) ?></span>
								<?php endforeach; ?>
							<?php else: ?>
								<span class="badge badge-warning">Sin permisos</span>
							<?php endif; ?>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
	</section>

	<?php
	// 5. Prueba de seguridad extra: Token alterado o inválido
	$tokenFalso = $token . "modificacion_falsa";
	$seguridadOk = false;
	$mensajeExcepcion = '';

	try {
		$jwtService->validateToken($tokenFalso);
	} catch (\Throwable $ex) {
		$seguridadOk = true;
		$mensajeExcepcion = $ex->getMessage();
	}
	?>
	<section class="ui-card">
		<div class="card-header">
			<div>
				<h3 class="card-title">3. Prueba de Seguridad (Token Alterado)</h3>
				<p class="card-subtitle">Verificación de rechazo ante modificación maliciosa de la firma</p>
			</div>
			<?php if ($seguridadOk): ?>
				<span class="badge badge-success">Protegido</span>
			<?php else: ?>
				<span class="badge badge-danger">Vulnerable</span>
			<?php endif; ?>
		</div>

		<?php if ($seguridadOk): ?>
			<div class="alert alert-success">
				<span>
					<strong>[OK] La seguridad funcionó correctamente.</strong><br>
					Excepción capturada con éxito: <em><?= $e($mensajeExcepcion) ?></em>
				</span>
			</div>
		<?php else: ?>
			<div class="alert alert-danger">
				<span><strong>[FALLO DE SEGURIDAD]</strong> El token falso pasó la validación (revisar <code>validateToken</code>).</span>
			</div>
		<?php endif; ?>
	</section>

	<?php
} catch (\Throwable $ex) {
	?>
	<div class="alert alert-danger" role="alert">
		<span>
			<strong>[ERROR CRÍTICO]</strong> <?= $e($ex->getMessage()) ?><br>
			<small class="font-mono">Archivo: <?= $e($ex->getFile()) ?> (Línea <?= $e($ex->getLine()) ?>)</small>
		</span>
	</div>
	<?php
}

// Descomenta esta línea solo si esta vista se carga de forma independiente sin router:
// require_once dirname(__DIR__) . '/layouts/footer.php';