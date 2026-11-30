<?php
/**
 * views/pages/test_db.php
 * Diagnóstico de conectividad a Base de Datos Multi-Tenant y conteo base
 */

use Config\Database;

$testResult = null;
$errorDetails = null;
$totalEmpresas = 0;
$totalUsers = 0;
$totalMeta = 0;

try {
	// Invocamos la instancia Singleton de la base de datos
	$dbInstance = Database::getInstance();
	$testResult = $dbInstance->testConnection();

	if (($testResult['status'] ?? '') === 'success') {
		$pdo = $dbInstance->getConnection();

		$totalEmpresas = (int) $pdo->query("SELECT COUNT(*) FROM empresas WHERE deleted_at IS NULL")->fetchColumn();
		$totalUsers	= (int) $pdo->query("SELECT COUNT(*) FROM users_auth WHERE deleted_at IS NULL")->fetchColumn();
		$totalMeta	 = (int) $pdo->query("SELECT COUNT(*) FROM sys_meta")->fetchColumn();
	} else {
		$errorDetails = $testResult['details'] ?? null;
	}
} catch (\Throwable $e) {
	$testResult = [
		'status'  => 'error',
		'message' => 'No se pudo establecer comunicación con la base de datos.'
	];
	$errorDetails = $e->getMessage();
}

$e = static fn($val): string => htmlspecialchars((string) $val, ENT_QUOTES, 'UTF-8');
$isSuccess = ($testResult['status'] ?? '') === 'success';
?>

<!-- ENCABEZADO DE PÁGINA -->
<div class="page-header">
	<div>
		<h1 class="page-title">Diagnóstico de Base de Datos</h1>
		<div class="breadcrumb">Sistema / Diagnóstico / Test DB Multi-Tenant</div>
	</div>

	<div class="hero-actions">
		<a href="/" class="btn btn-secondary">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<line x1="19" y1="12" x2="5" y2="12"/>
				<polyline points="12 19 5 12 12 5"/>
			</svg>
			<span>Volver al Inicio</span>
		</a>
		<a href="/test-db" class="btn btn-primary">
			<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
				<polyline points="23 4 23 10 17 10"/>
				<path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
			</svg>
			<span>Reintentar Diagnóstico</span>
		</a>
	</div>
</div>

<!-- TARJETA PRINCIPAL DE DIAGNÓSTICO -->
<section class="ui-card">
	<div class="card-header">
		<div>
			<h3 class="card-title">Estado de Conectividad: <span class="font-mono">auth_sys</span></h3>
			<p class="card-subtitle">Módulo de verificación de conexión PDO y tablas principales</p>
		</div>
		<?php if ($isSuccess): ?>
			<span class="badge badge-success">En Línea</span>
		<?php else: ?>
			<span class="badge badge-danger">Sin Conexión</span>
		<?php endif; ?>
	</div>

	<?php if ($isSuccess): ?>
		<!-- CASO A: CONEXIÓN EXITOSA -->
		<div class="alert alert-success" role="status">
			<span>
				<strong>[OK] Conexión establecida correctamente.</strong><br>
				<?= $e($testResult['message'] ?? '') ?>
			</span>
		</div>

		<!-- FICHAS TÉCNICAS DE CONEXIÓN -->
		<div class="stats-grid">
			<div class="stat-box">
				<span class="stat-label">Base de Datos</span>
				<span class="stat-value"><?= $e($testResult['database'] ?? '-') ?></span>
			</div>

			<div class="stat-box">
				<span class="stat-label">Servidor Host</span>
				<span class="stat-value"><?= $e($testResult['host'] ?? '-') ?></span>
			</div>

			<div class="stat-box">
				<span class="stat-label">Motor MySQL</span>
				<span class="stat-value"><?= $e($testResult['mysql_version'] ?? '-') ?></span>
			</div>
		</div>

		<!-- TABLA DE MÉTRICAS (Roboto Condensed) -->
		<h4 class="card-title" style="margin-bottom: 0.75rem;">Estado Actual de Tablas y Seeders</h4>
		<div class="dynamic-table-container">
			<table class="dynamic-table">
				<thead>
					<tr>
						<th>Entidad / Tabla</th>
						<th>Descripción</th>
						<th class="text-right">Registros Activos</th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td class="font-mono">empresas</td>
						<td>Empresas Registradas (Tenants Activos)</td>
						<td class="text-right">
							<span class="badge badge-primary"><?= $totalEmpresas ?> Empresas</span>
						</td>
					</tr>
					<tr>
						<td class="font-mono">users_auth</td>
						<td>Usuarios Totales en el Sistema</td>
						<td class="text-right">
							<span class="badge badge-success"><?= $totalUsers ?> Usuarios</span>
						</td>
					</tr>
					<tr>
						<td class="font-mono">sys_meta</td>
						<td>Metadatos UI Registrados</td>
						<td class="text-right">
							<span class="badge badge-info"><?= $totalMeta ?> Propiedades</span>
						</td>
					</tr>
				</tbody>
			</table>
		</div>

	<?php else: ?>
		<!-- CASO B: ERROR DE CONEXIÓN -->
		<div class="alert alert-danger" role="alert">
			<span>
				<strong>[ERROR DE CONEXIÓN]</strong>
				<?= $e($testResult['message'] ?? 'Ocurrió un error desconocido.') ?>
			</span>
		</div>

		<?php if (!empty($errorDetails)): ?>
			<p class="form-label">Detalle técnico del error:</p>
			<code class="code-box"><?= $e($errorDetails) ?></code>
		<?php endif; ?>
	<?php endif; ?>
</section>