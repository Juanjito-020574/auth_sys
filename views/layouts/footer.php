<?php
/**
 * views/layouts/footer.php
 * Pie de página global y modal de autenticación
 */
$isLoggedIn = !empty($_SESSION['user_id']) || !empty($isAuthenticated);
?>
		</main>

		<!-- PIE DE PÁGINA GLOBAL -->
		<footer class="app-footer site-footer">
			<span>&copy; <?= date('Y') ?> Libros Andinos - Sistema Multi-Tenant de Autenticación. Todos los derechos reservados.</span>
			<span>Auth-Sys UI</span>
		</footer>
	</div><!-- /.app-workspace -->
</div><!-- /.app-shell -->

<?php if (!$isLoggedIn): ?>
<!-- MODAL GLOBAL DE INICIO DE SESIÓN -->
<div id="modal-login" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modal-login-title">
	<div class="modal-dialog">
		<div class="modal-header">
			<div>
				<h3 id="modal-login-title" class="card-title">Acceso a Auth-Sys</h3>
				<p class="card-subtitle">Ingresa con tus credenciales empresariales</p>
			</div>
			<button type="button" class="btn btn-icon btn-sm" data-modal-close aria-label="Cerrar ventana">✕</button>
		</div>

		<form id="form-login-modal" action="/login" method="POST">
			<div class="modal-body">
				<div class="dynamic-form">
					<div class="form-group col-full">
						<label class="form-label" for="login-tenant">Empresa / Tenant (Opcional)</label>
						<input id="login-tenant" name="tenant" type="text" class="form-input" placeholder="Ej. libros-andinos">
					</div>

					<div class="form-group col-full">
						<label class="form-label" for="login-user">Usuario o Correo <span class="required-mark">*</span></label>
						<input id="login-user" name="username" type="text" class="form-input" placeholder="usuario@empresa.com" required autocomplete="username">
					</div>

					<div class="form-group col-full">
						<label class="form-label" for="login-pass">Contraseña <span class="required-mark">*</span></label>
						<input id="login-pass" name="password" type="password" class="form-input" placeholder="Password123!" required autocomplete="current-password">
					</div>
				</div>
			</div>

			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-modal-close>Cancelar</button>
				<button type="submit" class="btn btn-primary">
					<svg class="ui-icon ui-icon-stroke" viewBox="0 0 24 24" aria-hidden="true">
						<path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
						<polyline points="10 17 15 12 10 7"/>
						<line x1="15" y1="12" x2="3" y2="12"/>
					</svg>
					<span>Ingresar</span>
				</button>
			</div>
		</form>
	</div>
</div>
<?php endif; ?>

<!-- JS de Interfaz -->
<script src="/assets/js/auth-ui.js"></script>

<!-- JS Global de la Aplicación -->
<script src="/assets/js/app.js"></script>

<?php if (!empty($extraJs)): ?>
	<?php foreach ((array) $extraJs as $jsFile): ?>
		<script src="<?= htmlspecialchars($jsFile, ENT_QUOTES, 'UTF-8') ?>"></script>
	<?php endforeach; ?>
<?php endif; ?>

</body>
</html>