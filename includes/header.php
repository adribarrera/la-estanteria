<?php
// Nos aseguramos que la sesión esta iniciada antes de enviar HTML
if (function_exists("iniciarSesionSegura")) {
    iniciarSesionSegura();
} elseif (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Si la página tiene un título propio lo usamos y si no ponemos el genérico
$tituloFinal = isset($tituloPagina) ? escapar($tituloPagina) . " · La Estantería" : "La Estantería · Club de lectura";

// Valores por defecto para evitar avisos si la página no los define
$paginaActiva = $paginaActiva ?? "";
$busquedaActual = $_GET["q"] ?? "";

// Leemos la cookie del tema para que la página salga ya en oscuro y no parpadee
$temaOscuro = ($_COOKIE["tema"] ?? "") === "oscuro";
?>

<!DOCTYPE html>
<html lang="es" <?= $temaOscuro ? 'data-tema="oscuro"' : '' ?>>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $tituloFinal ?></title>
    <link rel="icon" type="image/svg+xml" href="assets/media/logo/favicon.svg">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="assets/css/components.css">
    <link rel="stylesheet" href="assets/css/styles.css">
    <link rel="stylesheet" href="assets/css/responsive.css">
    <link rel="stylesheet" href="assets/css/dark-theme.css">
</head>

<body>
    <div class="cabecera-fija">
        <!-- Fila 1. Logo + acciones -->
        <header class="cabecera navbar navbar-expand-md">
            <a href="index.php" class="marca">
                <!-- Logo in line para que sus colores cambien con el tema -->
                <span class="marca-icono" aria-hidden="true">
                    <?php readfile(__DIR__ . "/../assets/media/logo/la-estanteria-libro.svg"); ?>
                </span>
                <span>La Estantería</span>
            </a>

            <!-- Botón hamburguesa: abre los dos bloques .menu-principal -->
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target=".menu-principal"
                aria-controls="menu-acciones menu-enlaces" aria-expanded="false" aria-label="Abrir menú">
                <span aria-hidden="true">☰</span>
            </button>

            <div class="collapse navbar-collapse justify-content-end menu-principal" id="menu-acciones">
                <div class="cabecera-acciones">
                    <!-- Al enviar manda ?q=... a index.php manteniendo lo que ha escrito el usuario -->
                    <form action="index.php" method="get" class="buscador">
                        <label for="buscador-catalogo" class="visually-hidden">Buscar</label>
                        <input type="search" id="buscador-catalogo" name="q" value="<?= escapar($busquedaActual) ?>" placeholder="Buscar...">
                        <span aria-hidden="true">⌕</span>
                    </form>

                    <button type="button" class="chip btn-tema" aria-pressed="<?= $temaOscuro ? 'true' : 'false' ?>">
                        <span class="punto" aria-hidden="true"></span>
                        <span class="texto"><?= $temaOscuro ? 'Tema claro' : 'Tema oscuro' ?></span>
                    </button>

                    <!-- Si hay sesión iniciada mostramos su usuario y Salir. Si no, el botón de Login -->
                    <?php if (isset($_SESSION["id_usuario"])): ?>
                        <span class="chip" title="<?= escapar($_SESSION["nombre_completo"] ?? "") ?>">
                            @<?= escapar($_SESSION["nombre_usuario"]) ?>
                        </span>

                        <a href="logout.php" class="btn btn-primario btn-cabecera" aria-label="Cerrar sesión">
                            <span>Salir</span>
                        </a>
                    <?php else: ?>
                        <a href="login.php" class="btn btn-primario btn-cabecera" aria-label="Iniciar Sesión o registrarse">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                <circle cx="12" cy="7" r="4"></circle>
                            </svg>
                            <span>Login</span>
                        </a>
                    <?php endif; ?>
                </div>
            </div>
        </header>

        <!-- Fila 2. Enlaces. Marcamos con "activo" la pestaña de la página actual -->
        <nav class="barra-enlaces navbar navbar-expand-md" aria-label="Navegación principal">
            <div class="collapse navbar-collapse menu-principal" id="menu-enlaces">
                <div class="navbar-nav">
                    <a href="index.php" <?= $paginaActiva === 'catalogo' ? 'class="activo" aria-current="page"' : '' ?>>Catálogo</a>
                    <a href="index.php#resenas-destacadas">Reseñas recientes</a>
                    <a href="sobre-nosotros.php" <?= $paginaActiva === 'sobre-nosotros' ? 'class="activo" aria-current="page"' : '' ?>>Sobre nosotros</a>
                </div>

                <!-- Añadir libro va aparte como botón, a la derecha -->
                <a href="formulario.php" class="btn btn-primario btn-cabecera ms-auto" <?= $paginaActiva === 'formulario' ? 'aria-current="page"' : '' ?>>
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                        stroke-linecap="round" aria-hidden="true">
                        <path d="M12 5v14M5 12h14"></path>
                    </svg>
                    <span>Añadir libro</span>
                </a>
            </div>
        </nav>
    </div>