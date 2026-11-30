<?php
// Configuración de ejemplo. Copia este archivo como config/db.php y pon los datos de tu MySQL
// (con XAMPP por defecto: usuario root y contraseña vacía)
define("DB_HOST", "localhost");
define("DB_NAME", "la_estanteria");
define("DB_USER", "tu_usuario");
define("DB_PASS", "tu_contraseña");
define("DB_CHARSET", "utf8mb4");

define("DB_DSN", "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=" . DB_CHARSET);
