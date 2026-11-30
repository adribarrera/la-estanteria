# Modelo de datos

La Estantería guarda su información en una base de datos MySQL (MariaDB en XAMPP) llamada `la_estanteria`, con codificación `utf8mb4` para que las tildes, la ñ y cualquier carácter especial se guarden sin problemas. Todas las tablas usan el motor InnoDB, que es el que permite claves foráneas y borrado en cascada.

La estructura y los datos de prueba están en un único script: `docs/sql/schema.sql`.

## Diagrama

![Diagrama de la base de datos exportado desde el Diseñador de phpMyAdmin](img/diagrama-bbdd.png)

El diagrama está sacado de la pestaña **Diseñador** de phpMyAdmin. Hay tres tablas: `usuarios` y `libros` son independientes, y `resenas` las une a las dos.

## Tablas

### `usuarios`

Guarda las cuentas de las personas registradas en el club. Solo los usuarios registrados pueden añadir, editar y borrar libros, cambiar su estado de lectura y escribir reseñas.

| Campo | Tipo | Restricciones | Para qué sirve |
|---|---|---|---|
| `id_usuario` | INT | PK, AUTO_INCREMENT | Identificador único de cada usuario |
| `nombre_completo` | VARCHAR(120) | NOT NULL | Nombre y apellidos que se muestran en la web |
| `nombre_usuario` | VARCHAR(20) | NOT NULL, UNIQUE | Nombre para iniciar sesión (entre 3 y 20 caracteres) |
| `email` | VARCHAR(150) | NOT NULL, UNIQUE | Correo; también sirve para iniciar sesión |
| `password_hash` | VARCHAR(255) | NOT NULL | Contraseña cifrada con `password_hash()` de PHP. Nunca se guarda en texto plano |
| `fecha_registro` | DATETIME | NOT NULL, por defecto la fecha actual | Cuándo se creó la cuenta |

`password_hash` mide 255 caracteres porque es la longitud que recomienda PHP para que quepan los algoritmos de cifrado actuales y los que puedan venir.

### `libros`

Es el catálogo del club: cada fila es un libro con sus datos, su portada y su estado de lectura.

| Campo | Tipo | Restricciones | Para qué sirve |
|---|---|---|---|
| `id_libro` | INT | PK, AUTO_INCREMENT | Identificador único de cada libro |
| `titulo` | VARCHAR(150) | NOT NULL | Título del libro |
| `autor` | VARCHAR(100) | NOT NULL | Autor o autora |
| `genero` | ENUM | NOT NULL | Uno de estos ocho: Ciencia ficción, Fantasía, Clásico, Terror, Misterio, Romance, Aventura o Poesía. El catálogo agrupa los libros por este campo |
| `anio_publicacion` | INT | NOT NULL | Año en que se publicó |
| `estado` | ENUM('pendiente', 'leyendo', 'leido') | NOT NULL, por defecto `pendiente` | Estado de lectura que se muestra en la ficha |
| `sinopsis` | TEXT | NOT NULL | Resumen que aparece en la ficha del libro |
| `portada` | VARCHAR(255) | NOT NULL, por defecto `default_portada.webp` | Nombre del archivo de la portada, que está en `assets/media/img/portadas/` |
| `audio` | VARCHAR(255) | Puede ser NULL | Nombre del fragmento de audiolibro, si lo tiene. Ahora solo lo tienen *Frankenstein* y *Orgullo y prejuicio* |
| `fecha_registro` | DATETIME | NOT NULL, por defecto la fecha actual | Cuándo se añadió al catálogo |

En la base de datos solo se guarda el **nombre** del archivo de la portada y del audio, no el archivo en sí. Los archivos están en las carpetas de `assets/media/`, y la web construye la ruta completa al mostrarlos.

### `resenas`

Guarda las opiniones que los usuarios escriben sobre los libros, con una puntuación del 1 al 5.

| Campo | Tipo | Restricciones | Para qué sirve |
|---|---|---|---|
| `id_resena` | INT | PK, AUTO_INCREMENT | Identificador único de cada reseña |
| `id_libro` | INT | NOT NULL, FK a `libros` | Libro al que se refiere la reseña |
| `id_usuario` | INT | NOT NULL, FK a `usuarios` | Usuario que la ha escrito |
| `puntuacion` | TINYINT | NOT NULL, CHECK entre 1 y 5 | Número de estrellas |
| `comentario` | TEXT | NOT NULL | Texto de la reseña |
| `fecha_creacion` | DATETIME | NOT NULL, por defecto la fecha actual | Cuándo se publicó |

## Relaciones

| Relación | Tipo | Cómo se implementa |
|---|---|---|
| Un usuario escribe muchas reseñas | 1 a N | `resenas.id_usuario` apunta a `usuarios.id_usuario` |
| Un libro tiene muchas reseñas | 1 a N | `resenas.id_libro` apunta a `libros.id_libro` |

Cada reseña pertenece siempre a un solo libro y a un solo usuario. Por eso `resenas` es la tabla que une a las otras dos: gracias a ella se pueden mostrar en la ficha de un libro todas sus reseñas con el nombre de quien las escribió.

## Restricciones

| Restricción | Dónde | Qué garantiza |
|---|---|---|
| Clave primaria (PRIMARY KEY) con AUTO_INCREMENT | `id_usuario`, `id_libro`, `id_resena` | Cada fila tiene un identificador único que MySQL asigna solo |
| Clave foránea (FOREIGN KEY) | `resenas.id_libro` y `resenas.id_usuario` | No puede existir una reseña de un libro o de un usuario que no existan |
| Borrado en cascada (ON DELETE CASCADE) | Las dos claves foráneas de `resenas` | Si se borra un libro, se borran solas sus reseñas. Si se borra un usuario, también las suyas. Así no quedan reseñas huérfanas |
| UNIQUE | `usuarios.nombre_usuario` y `usuarios.email` | No puede haber dos cuentas con el mismo nombre de usuario ni con el mismo correo |
| NOT NULL | Casi todos los campos | Los datos obligatorios no se pueden quedar vacíos |
| ENUM | `libros.genero` y `libros.estado` | Solo se admiten los valores de la lista. Un género o un estado mal escrito no llega a guardarse |
| CHECK | `resenas.puntuacion` | La puntuación tiene que estar entre 1 y 5 |
| DEFAULT | `estado`, `portada` y las fechas | Si no se indica un valor, MySQL pone uno por defecto |

Estas restricciones son la última barrera. Antes de llegar a la base de datos, los datos ya se validan en el navegador (JavaScript) y en el servidor (PHP). Pero si algo se escapara, MySQL tampoco lo aceptaría.

## Datos de prueba

`schema.sql` crea primero las tablas y después inserta datos de prueba para poder usar la web desde el principio:

| Tabla | Filas |
|---|---|
| `usuarios` | 7 |
| `libros` | 46 (10 de Terror, 10 de Aventura, 10 de Misterio y el resto repartido entre los otros cinco géneros) |
| `resenas` | 7 |

Las tablas se crean en este orden (`usuarios`, `libros` y por último `resenas`) y se borran al revés, porque `resenas` depende de las otras dos y MySQL no deja borrar una tabla a la que apunta una clave foránea.
