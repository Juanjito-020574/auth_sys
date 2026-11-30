<?php
/**
 * ==============================================================================
 * ARCHIVO: views/layouts/render.php
 * DESCRIPCIÓN: Motor de Renderizado Web (View Dispatcher).
 *              Actúa como receptor de datos procesados por el backend y los
 *              combina con el layout visual (header, contenido de página y footer).
 * ==============================================================================
 */

// 1. SEGURIDAD BÁSICA DEL MOTOR
// Aseguramos que las variables esenciales existan para evitar errores fatales en el HTML
$pageTitle = $pageTitle ?? "Auth Sys - Libros Andinos";
$responsePayload = $responsePayload ?? [];
$viewToRender = $viewToRender ?? 'home.php';

// 2. EXTRACCIÓN DE DATOS DEL PAYLOAD (OPCIONAL)
// Si el controlador envió datos específicos dentro del arreglo, los dejamos disponibles
// para que la vista los pueda usar limpiamente como variables nativas de PHP.
$viewData = $responsePayload['data'] ?? [];


// 3. INCLUSIÓN DEL ENCABEZADO GLOBAL (HEADER)
// Contiene el <head>, estilos, menú lateral (sidebar) y barra superior.
include_once __DIR__ . '/header.php';


// 4. CARGA DINÁMICA DE LA PÁGINA ESPECÍFICA (CONTENT)
// Verificamos si la vista solicitada existe físicamente dentro de la carpeta 'views/pages/'
$viewFullPath = __DIR__ . '/../pages/' . $viewToRender;

if (file_exists($viewFullPath)) {
	// Incluimos la página solicitada (ej. home.php, test_db.php, etc.)
	// Las variables $responsePayload y $viewData viajan heredadas y listas para usarse.
	include_once $viewFullPath;
} else {
	// Si la vista solicitada no existe físicamente, mostramos un aviso visual limpio controlado
	echo "<div class='container my-5 text-center'>";
	echo "<h3 class='text-danger'>⚠️ Vista no encontrada. <br/>puede que no se acceda a nada mas a partir de ahora!!! eso es todo</h3>";
	echo "<p class='text-muted'>El archivo de vista <code>" . htmlspecialchars($viewToRender) . "</code> no existe en el servidor.</p>";
	echo "<a href='/' class='btn btn-secondary mt-3'>Regresar al Inicio</a>";
	echo "</div>";
}


// 5. INCLUSIÓN DEL PIE DE PÁGINA GLOBAL (FOOTER)
// Contiene el cierre de contenedores, scripts globales (como auth-ui.js) y modales.
include_once __DIR__ . '/footer.php';