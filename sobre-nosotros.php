<?php
declare(strict_types=1);

require_once __DIR__ . "/includes/conexion.php";

iniciarSesionSegura();

$tituloPagina = "Sobre nosotros";
$paginaActiva = "sobre-nosotros";
require_once __DIR__ . "/includes/header.php";
?>
    <main>
        <section class="seccion">
            <div class="encabezado-seccion">
                <h1>Sobre nosotros</h1>
                <p>Conoce el club y cómo nació La Estantería.</p>
            </div>

            <!-- Si el usuario tiene activado "reducir movimiento" se muestra la imagen fija final -->
            <figure class="sobre-banner">
                <picture>
                    <source media="(prefers-reduced-motion: reduce)"
                        srcset="assets/media/animacion/banner_firma_final.webp" type="image/webp">
                    <img src="assets/media/animacion/banner_firma.webp" width="1200" height="300"
                        alt="Una pluma de ave firma «La Estantería» en letra caligráfica y debajo aparece «Club de lectura»">
                </picture>
            </figure>
        </section>

        <section class="seccion seccion-alterna">
            <div class="encabezado-seccion">
                <h2>El club</h2>
                <p>Una estantería compartida para leer mejor.</p>
            </div>

            <div class="row g-3">
                <div class="col-md-6">
                    <article class="caja-resumen sobre-tarjeta">
                        <h3>¿Qué es La Estantería?</h3>
                        <p>
                            Es un club de lectura online donde reunimos en un solo lugar lo que leemos:
                            un catálogo de libros por géneros, reseñas de los socios y tu propia estantería,
                            con lo que quieres leer, lo que estás leyendo y lo que ya has terminado.
                        </p>
                    </article>
                </div>
                <div class="col-md-6">
                    <article class="caja-resumen sobre-tarjeta">
                        <h3>¿Para quién es?</h3>
                        <p>
                            Para cualquiera que disfrute leyendo, tenga ya mil libros apuntados o se pregunte
                            "¿y ahora qué leo?". Aquí puedes descubrir lecturas, compartir lo que sientes con
                            una reseña y añadir los libros que echas de menos en el catálogo.
                        </p>
                    </article>
                </div>
            </div>
        </section>

        <section class="seccion" id="booktrailer">
            <div class="encabezado-seccion">
                <h2>Booktrailer</h2>
                <p>24 segundos para conocer La Estantería.</p>
            </div>

            <figure class="booktrailer">
                <!-- Tiene sonido, así que va con controles y sin reproducción automática -->
                <video controls preload="metadata" playsinline width="1280" height="720"
                    poster="assets/media/video/booktrailer_poster.webp"
                    aria-describedby="booktrailer-descripcion">
                    <source src="assets/media/video/booktrailer.mp4" type="video/mp4">
                    Tu navegador no puede reproducir el vídeo.
                    <a href="assets/media/video/booktrailer.mp4">Descárgalo aquí</a>.
                </video>
                <figcaption id="booktrailer-descripcion">
                    Anuncio de la app: una mano recorre la estantería, se guardan y se leen libros, se comparte
                    una reseña con cinco estrellas y el vídeo termina invitando a empezar tu propia estantería.
                </figcaption>
            </figure>
        </section>
    </main>

<?php require_once __DIR__ . "/includes/footer.php"; ?>