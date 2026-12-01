# La Estantería

Aplicación web de club de lectura: permite consultar un catálogo de libros, publicar reseñas y organizar las lecturas, con modo claro y modo oscuro.

## Tecnologías

- PHP (genera las páginas HTML en el servidor)
- MySQL / MariaDB (base de datos relacional)
- HTML, CSS y Bootstrap 5
- JavaScript

## Requisitos y versiones

Para ejecutar el proyecto en local se ha utilizado el siguiente entorno:

- **Servidor local:** [XAMPP v8.2.12](https://www.apachefriends.org/) con **Apache**, **MySQL** y **phpMyAdmin**.
- **PHP:** 8.2.12
- **Base de datos:** MySQL 8.0
- **Navegador:** Google Chrome / Mozilla Firefox

## Instalación

1. **Clona el proyecto** en la carpeta `htdocs` de XAMPP, de modo que quede en `htdocs/la-estanteria/`. El nombre de la carpeta tiene que ser exactamente ese:

   ```bash
   git clone https://github.com/adribarrera/la-estanteria.git
   ```

2. **Arranca los servicios.** En el panel de control de XAMPP pulsa **Start** en **Apache** y en **MySQL**.

3. **Abre phpMyAdmin** en el navegador: <http://localhost/phpmyadmin>

4. **Importa la base de datos y los datos de prueba:**
   - Entra en la pestaña **SQL** (o en **Importar**).
   - Abre `docs/sql/schema.sql` con un editor de texto, copia **todo** su contenido y pégalo en la caja de texto.
   - Pulsa **Continuar**. Este script crea automáticamente la estructura de la base de datos `la_estanteria` junto con los registros de prueba necesarios.

## Configuración

El archivo `config/db.php` viene configurado por defecto para una instalación estándar de XAMPP (`root` sin contraseña):

```php
$host = 'localhost';
$db   = 'la_estanteria';
$user = 'root';
$pass = '';
```

Si tu instalación es distinta (por ejemplo, si tienes contraseña en MySQL, usas otro usuario o cambias el puerto), abre `config/db.php` y modifica estos valores antes de entrar en la aplicación.

## Acceso y comprobación

1. **Abre la aplicación** en el navegador:

   <http://localhost/la-estanteria/index.php>

2. **Registrate en la plataforma:** La base de datos no incluye un usuario de prueba, por lo que tendrás que registrarte en el apartado de "Log In" y podrás experimentar todas las funcionalidades de la página.

3. **Comprueba que funciona:** debería cargarse la página principal con el catálogo de libros, mostrarse tu sesión iniciada en la barra de navegación y permitirte consultar fichas, publicar reseñas y gestionar tus lecturas.

## Solución de problemas

- **"Not Found" (404):** comprueba que la carpeta se llama `la-estanteria` y está ubicada dentro de `htdocs`.
- **Apache no arranca:** el puerto 80 suele estar ocupado por otro programa (Skype, IIS...). Ciérralo o cambia el puerto en XAMPP.
- **Error de conexión con la base de datos:** comprueba que MySQL está en marcha y que los datos de conexión en `config/db.php` (usuario, contraseña y nombre de la base) coinciden con los de tu XAMPP. Por defecto el usuario es `root` y la contraseña va vacía.
- **Error al importar `schema.sql`:** si dice que la base de datos no existe, créala primero a mano en phpMyAdmin (botón **Nueva**) con el nombre `la_estanteria` y vuelve a importar el archivo.

## Documentación

- [`diseno.md`](diseno.md): paleta de colores, tipografías, justificación del público objetivo y wireframes.
- [`multimedia.md`](multimedia.md): recursos multimedia con sus licencias y atribuciones.

## Equipo

Adrian Barrera <br>
Manuel Jesús Arenas Ramírez <br>
Jose Ramón Neira