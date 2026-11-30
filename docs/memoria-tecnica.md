# Memoria técnica de La Estantería

1. [Arquitectura general](#1-arquitectura-general)
2. [Servidor: PHP y Apache](#2-servidor-php-y-apache)
3. [Acceso a datos y seguridad](#3-acceso-a-datos-y-seguridad)
4. [Cliente: JavaScript](#4-cliente-javascript)
5. [Herramientas](#5-herramientas)
6. [Decisiones principales y limitaciones](#6-decisiones-principales-y-limitaciones)

## 1. Arquitectura general

La Estantería es una aplicación web **cliente-servidor tradicional**. El servidor (Apache con PHP) genera cada página HTML con los datos de la base de datos (MySQL) y el navegador la muestra. JavaScript y CSS solo mejoran lo que ya llega del servidor: no hay API ni `fetch()`, todo funciona con páginas, enlaces y formularios normales.

### Qué se ejecuta en cada lado

| Servidor (PHP + MySQL) | Cliente (navegador) |
|---|---|
| Consultar y guardar los datos en la base de datos | Mostrar el HTML que llega del servidor |
| Validar los formularios (la validación que cuenta) | Validar los formularios antes de enviarlos, para avisar antes |
| Gestionar la sesión: login, registro y permisos | Aplicar los estilos y el tema claro u oscuro |
| Subir y comprobar las portadas y los audios | Buscador en vivo, slider de portadas y favoritos |
| Redirigir después de cada formulario | Pedir confirmación antes de borrar |

La validación se hace en los dos lados a propósito: la del cliente es más cómoda porque avisa sin recargar, pero se puede saltar (desactivando JavaScript, por ejemplo), así que el servidor vuelve a comprobarlo todo.

### Recorrido de una petición: publicar una reseña

```mermaid
sequenceDiagram
    participant U as Usuario
    participant N as Navegador
    participant A as Apache + PHP
    participant B as MariaDB

    U->>N: Rellena la reseña y pulsa Publicar
    N->>N: validaciones.js comprueba los campos
    N->>A: POST detalle.php?id=1 (accion=crear_resena)
    A->>A: Comprueba la sesión y vuelve a validar
    A->>B: INSERT con consulta preparada
    B-->>A: Reseña guardada
    A-->>N: Redirección a detalle.php?id=1&msg=resena_creada
    N->>A: GET detalle.php?id=1&msg=resena_creada
    A->>B: SELECT del libro y sus reseñas
    B-->>A: Datos
    A-->>N: Página HTML completa
    N->>N: Se cargan el CSS y app.js
```

1. Antes de enviar, `validaciones.js` revisa la puntuación y el comentario. Si hay errores, cancela el envío y los muestra.
2. El navegador envía el formulario por **POST**. El campo oculto `accion` le dice a PHP qué formulario es, porque en el detalle hay varios.
3. PHP comprueba que hay sesión, vuelve a validar los datos y guarda la reseña con una **consulta preparada**.
4. Después de guardar, PHP **redirige** con `header("Location: ...")`. Así, si el usuario recarga la página, la reseña no se publica dos veces.
5. El navegador pide la página de nuevo por **GET**. PHP consulta el libro y sus reseñas y genera el HTML con el aviso «Tu reseña se ha publicado correctamente».
6. Por último, el navegador aplica el CSS y `app.js` arranca los módulos de JavaScript.

### Estructura del proyecto

```
la-estanteria/
├── index.php, detalle.php, formulario.php,
│   login.php, logout.php, sobre-nosotros.php   → páginas
├── includes/
│   ├── conexion.php     → conexión PDO, sesión y escapar()
│   ├── header.php       → cabecera y navegación comunes
│   └── footer.php       → pie y carga de los scripts
├── config/
│   ├── db.php           → datos de conexión (fuera de Git)
│   └── db_example.php   → plantilla sin datos reales
├── assets/
│   ├── css/             → components, styles, responsive y dark-theme
│   ├── js/app.js        → punto de entrada de JavaScript
│   ├── js/modulos/      → interfaz, validaciones, club y slider
│   └── media/           → portadas, audio, vídeo, animación y logo
└── docs/                → documentación y sql/schema.sql
```

Todas las páginas comparten la cabecera, la navegación y el pie, que se escriben una sola vez en `includes/`. El orden que sigue cada página está en el [apartado 2](#2-servidor-php-y-apache).


## 2. Servidor: PHP y Apache

### Cómo se ejecuta PHP

Apache es el servidor web. Recibe las peticiones del navegador y responde. En XAMPP, PHP va integrado en Apache como un módulo.

- Si se pide un archivo `.php`, Apache se lo pasa a PHP. PHP ejecuta el código y devuelve HTML, y ese HTML es lo que recibe el navegador.
- Si se pide un archivo `.css`, `.js` o una imagen, Apache lo envía tal cual, sin pasar por PHP.

El navegador **nunca ve el código PHP**, solo el resultado. Por eso las páginas son **dinámicas**, porque el mismo `detalle.php` genera una ficha distinta para cada libro, según el `id` que recibe y lo que hay en la base de datos.

### Por qué en el servidor y no solo en el cliente

| En el servidor (PHP) | Si se hiciera solo en el cliente (JavaScript) |
|---|---|
| Los datos de conexión y las contraseñas no salen nunca del servidor | Habría que exponer la base de datos o una API al navegador |
| La validación no se puede saltar | Basta con desactivar JavaScript o modificar la página para saltársela |
| Los datos son los mismos para todos los usuarios | Cada navegador tendría su propia copia |
| La página funciona aunque JavaScript esté desactivado | Sin JavaScript no habría contenido |

Por eso, todo lo que guarda datos o decide quién puede hacer qué está en PHP. JavaScript solo hace la web más cómoda. Avisa de los errores antes de enviar, filtra el catálogo mientras escribes y recuerda preferencias.

### Estructura de cada página

Todas las páginas siguen el mismo orden:

1. `declare(strict_types=1)` y `require_once "includes/conexion.php"`, que abre la conexión PDO y carga las funciones comunes.
2. `iniciarSesionSegura()`, que arranca la sesión si no estaba iniciada.
3. Si la página pide sesión y no la hay, redirige a `login.php` o al catálogo.
4. Si llega un formulario por POST, se valida y se guarda, y después se redirige.
5. Consultas para pintar la página.
6. Se incluye `header.php`, se pinta el contenido y se termina con `footer.php`.

Antes de incluir `header.php`, cada página define `$tituloPagina` (el título de la pestaña) y `$paginaActiva` (qué enlace del menú se marca). `header.php` puede usarlas porque `require_once` mete su código dentro de la página, como si estuviera escrito ahí mismo.


### PHP dentro del HTML

El HTML se genera mezclando etiquetas normales con trozos de PHP:

- `<?= escapar($libro["titulo"]) ?>` escribe un dato en la página, ya protegido (ver [apartado 3](#3-acceso-a-datos-y-seguridad)).
- `foreach` repite un bloque por cada elemento: una portada por libro, una reseña por cada reseña…
- `if` / `else` decide qué se muestra. Por ejemplo, el formulario de reseña solo sale si hay sesión.

### Datos que llegan por GET y por POST

- **GET** va en la URL (`detalle.php?id=4`). Lo usamos para lo que **solo consulta**: qué libro ver, qué buscar o qué aviso mostrar. Se puede guardar como enlace.
- **POST** va oculto dentro de la petición. Lo usamos para todo lo que **cambia datos**: iniciar sesión, guardar un libro, publicar una reseña, borrar…

| Método | Dónde | Para qué |
|---|---|---|
| GET | `index.php?q=...` | Buscar libros desde otras páginas |
| GET | `detalle.php?id=N`, `formulario.php?id=N` | Qué libro mostrar o editar. Se comprueba que el `id` sea un número |
| GET | `detalle.php?id=N&msg=...` | Qué aviso mostrar después de una acción |
| POST | `login.php` | Iniciar sesión o registrarse |
| POST | `formulario.php` | Añadir o editar un libro, con la portada y el audio |
| POST | `detalle.php` | Publicar o borrar reseñas, cambiar el estado o borrar el libro |

En la ficha del libro hay varios formularios. Para que PHP sepa cuál se ha enviado, cada uno lleva un campo oculto llamado `accion` (por ejemplo, `accion=crear_resena`).

### Redirección después de cada formulario

Si después de guardar PHP mostrara la página directamente, al recargarla el navegador volvería a enviar el formulario y, por ejemplo, la reseña se publicaría dos veces.

Para evitarlo, después de guardar PHP **redirige** con `header("Location: ...")`. El navegador pide la página de nuevo, esta vez por GET, y recargar ya no repite nada. El aviso de que todo ha ido bien («Tu reseña se ha publicado correctamente») viaja en la URL con el parámetro `msg`.

### Funciones y arrays

- **Funciones propias** (en `includes/conexion.php`):
  - `escapar()`: pasa cualquier texto por `htmlspecialchars` antes de imprimirlo.
  - `iniciarSesionSegura()`: solo llama a `session_start()` si la sesión no estaba ya activa.
- **Arrays con datos de la aplicación:**
  - `$librosPorGenero` agrupa el resultado de la consulta por género para pintar una fila de portadas por cada uno.
  - `$errores[]` acumula los errores de validación para mostrarlos todos juntos.
  - `$estadosValidos` es la lista de estados permitidos, que sirve para validar y para rellenar el desplegable.

### Sesiones

La sesión es la forma que tiene PHP de recordar quién ha iniciado sesión mientras navega por la web.

- **Al iniciar sesión**, PHP guarda en `$_SESSION` tres datos del usuario: su id, su nombre de usuario y su nombre completo. Estos datos se quedan en el servidor; el navegador solo guarda una cookie con un código para identificar su sesión.
- **Por seguridad**, en ese momento se cambia ese código con `session_regenerate_id(true)`. Así, si alguien hubiera conseguido el código de antes, ya no le sirve.
- **Antes de cualquier acción que cambia datos** (añadir un libro, publicar una reseña, borrar…), PHP comprueba que hay un usuario en `$_SESSION`. Aunque a quien no ha iniciado sesión ya no le salen esos botones, la comprobación se hace igualmente en el servidor, porque alguien podría enviar el formulario sin pasar por el botón.
- **Al cerrar sesión**, `logout.php` borra los datos de `$_SESSION`, elimina la cookie del navegador y destruye la sesión en el servidor.

## 3. Acceso a datos y seguridad

Las tablas, sus relaciones y sus restricciones están en el [modelo de datos](modelo-datos.md). Aquí se explica cómo habla PHP con la base de datos y cómo se protege la información.

### Cómo se conecta PHP con la base de datos

Usamos **PDO**, la herramienta de PHP para trabajar con bases de datos. La elegimos porque nos permite hacer **consultas preparadas**, que es la forma segura de usar datos que escribe el usuario y porque cuando algo falla, lanza una **excepción** que podemos capturar con `try` / `catch`.

La conexión se abre **una sola vez**, en `includes/conexion.php`, y todas las páginas la usan con la variable `$pdo`. Se configura con tres opciones:

| Opción | Qué hace |
|---|---|
| `ERRMODE_EXCEPTION` | Si una consulta falla, avisa con una excepción en vez de seguir como si nada |
| `EMULATE_PREPARES => false` | Las consultas preparadas las hace la propia base de datos, que es lo más seguro |
| `DEFAULT_FETCH_MODE => FETCH_ASSOC` | Cada fila llega como un array con el nombre de las columnas, así se escribe `$libro["titulo"]` |

El usuario y la contraseña de la base de datos están en `config/db.php`, que no se sube a GitHub (ver [instalación](instalacion.md)).

### Consultas preparadas

Una consulta preparada se hace en dos pasos:

1. **`prepare()`**: se envía la consulta con huecos en lugar de los datos. Por ejemplo: `SELECT ... FROM libros WHERE id_libro = :id_libro`.
2. **`execute()`**: se envían los datos por separado para rellenar esos huecos.

Como la consulta y los datos viajan por separado, aunque alguien escriba código SQL en un formulario, la base de datos lo trata como texto normal y nunca lo ejecuta. Esto evita la **inyección SQL**.

Para leer los resultados se usa `fetch()` si esperamos una sola fila (un libro) o `fetchAll()` si esperamos varias (el catálogo).

### Operaciones

| Qué hace | Dónde | Consulta |
|---|---|---|
| Mostrar el catálogo (con o sin búsqueda) | `index.php` | `SELECT`, con `LIKE` para buscar en el título y el autor |
| Mostrar las reseñas recientes | `index.php` | `SELECT` que une reseñas, usuarios y libros (`INNER JOIN`) y coge las 3 últimas |
| Ver un libro y sus reseñas | `detalle.php` | Un `SELECT` del libro y otro de sus reseñas con el nombre de quien las escribió |
| Añadir un libro | `formulario.php` | `INSERT` |
| Editar un libro | `formulario.php?id=N` | `UPDATE` |
| Cambiar el estado de lectura | `detalle.php` | `UPDATE` solo del campo `estado` |
| Eliminar un libro | `detalle.php` | `DELETE`. Sus reseñas se borran solas gracias al borrado en cascada |
| Publicar una reseña | `detalle.php` | `INSERT` |
| Borrar una reseña | `detalle.php` | `DELETE` que comprueba el id de la reseña **y** que sea del usuario |
| Registrarse | `login.php` | `SELECT` para ver si el usuario o el correo ya existen, y después `INSERT` |
| Iniciar sesión | `login.php` | `SELECT` por correo o por nombre de usuario |

### Qué se hace con los datos al recibirlos

- **Catálogo:** la consulta devuelve todos los libros ordenados por género. Un `foreach` los reparte en `$librosPorGenero`, una lista por género, para pintar una fila de portadas por cada uno.
- **Valoración media:** se suman las puntuaciones de las reseñas y se divide entre cuántas hay. Con `round()` se redondea para pintar las estrellas, y con `number_format()` se escribe con coma decimal (por ejemplo, «4,5»).
- **Después de crear algo:** `lastInsertId()` devuelve el id que la base de datos acaba de asignar. Con él se abre la ficha del libro nuevo o se inicia la sesión del usuario recién registrado.

### Seguridad

| Riesgo | Qué es | Cómo lo evitamos |
|---|---|---|
| Inyección SQL | Escribir SQL en un formulario para manipular la base de datos | Consultas preparadas en todas las operaciones |
| XSS | Escribir HTML o JavaScript en un campo (por ejemplo, en una reseña) para que se ejecute al mostrarlo | Todo se escribe en la página con `escapar()`, que convierte `<` y `>` en texto normal |
| Contraseñas robadas | Que alguien vea la base de datos y lea las contraseñas | Se guardan cifradas con `password_hash()` y se comprueban con `password_verify()`. Nunca se guarda la contraseña real |
| Robo de la sesión | Que alguien use el código de sesión de otra persona | El código cambia al iniciar sesión (`session_regenerate_id`) |
| Acciones sin permiso | Enviar un formulario sin haber iniciado sesión, o borrar la reseña de otro | El servidor comprueba la sesión en cada acción. El `DELETE` de reseñas solo borra si el usuario es el autor |
| URL manipuladas | Cambiar el `id` de la URL por algo que no es un número | Se comprueba con `filter_input(..., FILTER_VALIDATE_INT)`. Si no vale o el libro no existe, vuelve al catálogo |
| Archivos peligrosos | Subir un programa o un archivo enorme con la extensión cambiada a `.jpg` | Se mira el tipo real del archivo con `finfo` (no la extensión), se limita el tamaño (5 MB la portada y 15 MB el audio) y se guarda con un nombre nuevo generado con `uniqid()` |
| Errores que dan pistas | Que un error muestre detalles internos de la base de datos | Los errores se capturan con `try` / `catch`: el usuario ve un mensaje general y el detalle se guarda en el registro del servidor con `error_log()` |

### Integridad de los datos

Los datos se comprueban **tres veces** antes de guardarse:

1. **En el navegador**, con JavaScript, para avisar rápido.
2. **En el servidor**, con PHP, porque lo del navegador se puede saltar.
3. **En la base de datos**, con sus restricciones (claves foráneas, valores únicos, listas cerradas, rangos…), como última barrera. Están explicadas en el [modelo de datos](modelo-datos.md#restricciones).

Las operaciones sobre la base de datos están probadas en el [registro de pruebas](pruebas.md) (pruebas B-01 a B-03).

## 4. Cliente: JavaScript

El JavaScript está organizado en **módulos** (`import` / `export`): cada archivo de `assets/js/modulos/` se encarga de una parte de la web, y `app.js` los arranca todos cuando la página termina de cargar. En el patrón módulo cada parte guarda su propio código y solo comparte lo que los demás necesitan usar.

| Módulo | Qué hace |
|---|---|
| `interfaz.js` | Tema claro u oscuro guardado en una cookie, pestañas de iniciar sesión y registrarse, confirmación antes de borrar, y el `logger` para los mensajes de depuración |
| `validaciones.js` | Comprueba los formularios de libro y de reseña con expresiones regulares, al salir de cada campo y al enviar, y muestra los errores junto a cada campo y en un resumen |
| `club.js` | Clase `LectorClub` con los favoritos y la última lectura, guardados en cookies y mostrados en el catálogo; botón de favoritos de la ficha y buscador en vivo por título y autor |
| `slider.js` | Flechas para desplazar las filas de portadas del catálogo |

### Interfaz y validación

Al final de `includes/footer.php` cargamos Bootstrap y después nuestro punto de entrada con `<script type="module" src="assets/js/app.js"></script>`. Cargar Bootstrap antes asegura que sus componentes ya estén listos, y `type="module"` permite dividir el código en archivos con `import` y `export`. Todo arranca cuando termina de cargarse el HTML (`DOMContentLoaded`), momento en que `app.js` inicia cada módulo y los conecta con la página mediante atributos personalizados:

- **Validación (`data-validar`):** marca los formularios de libro y reseña que revisa el validador.
- **Pestañas (`data-panel`):** indica qué panel mostrar en `login.php`.
- **Confirmaciones (`data-confirmar`):** guarda el mensaje de aviso en los formularios de borrado.

El módulo `interfaz.js` exporta los objetos **Interfaz** y **logger**. Al iniciar, lee la cookie del tema (reutilizando las funciones de `club.js`) o, si no existe, la preferencia del sistema con `window.matchMedia`; al pulsar el botón, alterna entre claro y oscuro y guarda la cookie 365 días, que PHP lee al recargar para aplicar el tema desde el inicio (ver [decisiones](#decisiones)). En `login.php`, `mostrarPanel` oculta las secciones inactivas con `d-none` y marca la pestaña activa, mientras que en los borrados se lanza `window.confirm()` y se frena el envío con `preventDefault()` si se cancela. Además, `logger` es una función autoejecutable (**IIFE**) que oculta una variable de depuración para mostrar trazas en consola solo al probar, dejando los errores siempre visibles.

El módulo `validaciones.js` centraliza la comprobación en el objeto **Validador**, donde cada campo define si es obligatorio, su **expresión regular** (plantilla de formato) y su mensaje de error, añadiendo en el año una comprobación extra entre 1000 y el actual. Los formularios llevan `novalidate` para ocultar los avisos por defecto del navegador y mostrar los nuestros: al salir del campo (`blur` y `change`) se valida y aparece el error debajo si falla; al enviar (`submit`) se muestra arriba un resumen y se bloquea el envío con `preventDefault()` si hay errores.

Para depurar usamos las herramientas del navegador (F12): la consola con `logger`, *Application* para las cookies y **puntos de interrupción** en *Sources* para pausar el código e inspeccionar variables (prueba [D-01](pruebas.md#6-depuración)). En estos módulos usamos constantes `const` y variables `let`, operadores lógicos y de comparación estricta, conversión a número con `Number()` para el año, condicionales `if / else` y bucles `.forEach()` sobre nodos del HTML.

### Club: favoritos, última lectura y buscador

`club.js` guarda lo que la web recuerda de cada lector **sin necesidad de iniciar sesión**: el último libro que ha consultado y sus favoritos. También se encarga del buscador en vivo del catálogo. Las funciones que muestran algo comprueban primero si están en la ficha del libro o en el catálogo y, si no, no hacen nada.

**La clase `LectorClub`** es el objeto propio de la aplicación. Junta los datos del lector y lo que se hace con ellos, en lugar de tenerlos en variables sueltas:

| | Qué es |
|---|---|
| `ultimoLibro` | Título del último libro abierto, o `null` |
| `favoritos` | Array con los títulos marcados, del más antiguo al más reciente |
| `registrarVisita(titulo)` | Guarda el libro que se está viendo |
| `toggleFavorito(titulo)` | Si el libro no está en favoritos lo añade y si ya estaba lo quita. Devuelve `true` o `false` según cómo queda |

El objeto se crea una vez por página con lo que había guardado en las cookies, y se pasa como parámetro a las funciones que lo necesitan.

**Cookies.** Como el lector puede no haber iniciado sesión, estos datos van en dos cookies del navegador (`ultimoLibro` y `favoritos`) que duran 30 días:

- `setCookie()` calcula la fecha de caducidad y guarda el valor con `encodeURIComponent()`, para que las tildes, los espacios o el signo `=` de un título no rompan la cookie. Con `path=/` la cookie vale para toda la web.
- `getCookie()` comprueba que el navegador acepte cookies (`navigator.cookieEnabled`), separa `document.cookie` en cookies sueltas y devuelve el valor descodificado del nombre que se busca.
- **No son datos sensibles:** solo guardan títulos de libros, que son públicos. Lo que identifica al usuario (la sesión) lo gestiona PHP en el servidor.

**Favoritos.** Se manejan como un array:
- `toggleFavorito()` usa `indexOf()` para ver si el libro ya está, `push()` para añadirlo y `splice()` para quitarlo. `includes()` decide el texto del botón.
- Como una cookie solo guarda texto, al guardar se codifica cada título con `map()` y se unen con `join(',')`; al leer, se separan con `split(',')` y se descodifican. Al codificarlos, una coma dentro de un título pasa a ser `%2C` y no se confunde con la que separa un título de otro.
- El botón de favoritos lo crea JavaScript con `createElement` y lo coloca junto al estado de lectura.

**En el catálogo** se muestran la última lectura y los 5 últimos favoritos, con cada título como enlace a su ficha:
- Los favoritos se recorren hacia atrás, porque `push()` añade al final y los más recientes son los últimos. `Math.max(0, longitud - 5)` evita un índice negativo si hay menos de 5.
- Como la cookie solo guarda el título, `crearEnlaceLibro()` busca en el catálogo la tarjeta con ese título y copia su enlace. Si el libro ya no existe, deja el título sin enlace.
- Todo el texto se escribe con `textContent` y no con `innerHTML`, para que aunque alguien manipule la cookie nunca se interprete como HTML.

**Buscador en vivo.** Filtra los libros que ya están en la página, sin recargar ni pedir nada al servidor:
1. Con cada letra (evento `input`), el texto pasa por `normalizarTexto()`: lo convierte a minúsculas, separa las tildes con `normalize("NFD")` y las borra con la expresión regular `/[\u0300-\u036f]/g`. Así «dracula» encuentra «Drácula».
2. Cada tarjeta se muestra u oculta según su título o su autor (atributo `data-autor`, que escribe PHP) contenga lo escrito.
3. Los géneros que se quedan sin libros se ocultan y, si no queda ninguno, aparece el aviso de sin resultados.
4. Al final se llama a `Slider.actualizarTodos()`, porque una fila con menos libros puede dejar de necesitar flechas.

### Slider del catálogo

Cada género tiene una fila de portadas que se puede desplazar hacia los lados. `slider.js` añade a cada fila dos flechas, **<** y **>**, junto al nombre del género. Las flechas no están en el HTML: las crea JavaScript con `createElement`, porque sin JavaScript no harían nada (la fila se sigue pudiendo desplazar con el ratón o con el dedo).

Está hecho como un **objeto literal**, `Slider`, igual que `Interfaz` y `Validador`:

- **`filas`**: un array con cada fila, sus flechas y su contenedor.
- **`iniciar()`**: busca los géneros, crea las flechas y les asigna los eventos.
- **`actualizar(fila)`**: decide si se muestran las flechas y cuáles se desactivan.
- **`actualizarTodos()`**: actualiza todas las filas a la vez.

Cómo sabe qué hacer:

- **¿Hacen falta flechas?** Resta lo que mide la fila entera (`scrollWidth`) menos lo que se ve (`clientWidth`). Si sobra algo, hay portadas escondidas y se muestran las flechas. Si no, se ocultan.
- **¿Qué flecha se desactiva?** `scrollLeft` dice cuánto se ha desplazado ya la fila. A 0 está al principio, así que se desactiva **<**; si ha llegado al final, se desactiva **>**.
- **Al pulsar una flecha**, la fila se desplaza lo que mide su parte visible con `scrollBy`, de forma suave.

Las flechas se vuelven a calcular cuando cambia lo que se ve:
- al desplazar la fila (evento `scroll`);
- al cambiar el tamaño de la ventana (evento `resize` de `window`), porque caben más o menos portadas;
- al filtrar con el buscador, porque `club.js` llama a `Slider.actualizarTodos()` y una fila con menos libros puede dejar de necesitar flechas.

Cada flecha tiene un `aria-label` («Ver libros siguientes»), para que un lector de pantalla no lea solo «<» o «>».

### Estilos

La organización del CSS, Bootstrap, los puntos de corte y el tema oscuro están explicados en el [documento de diseño](diseno.md#6-implementación-de-los-estilos).

## 5. Herramientas

Las versiones de XAMPP, Apache, PHP y MariaDB están en [instalación](instalacion.md#requisitos-y-versiones).

| Herramienta | Para qué la hemos usado |
|---|---|
| **XAMPP** (Apache, PHP y MariaDB) | Servidor local para ejecutar la web en nuestro ordenador, como si estuviera en internet |
| **phpMyAdmin** | Crear la base de datos, importar `schema.sql`, comprobar los datos después de cada prueba y sacar el diagrama de la base de datos |
| **Antigravity** | Editor para escribir el código y la documentación |
| **Git y GitHub** | Control de versiones: una rama por issue (salvo en algunas ocasiones), *pull requests* revisadas por un compañero, sin commits directos a `develop` ni a `main` y tablero de GitHub Projects |
| **Herramientas del navegador** (F12) | Probar y depurar: consola para ver errores y mensajes, puntos de interrupción en el JavaScript, ver las cookies y probar la web a distintos tamaños de pantalla |
| **Validador CSS del W3C** | Comprobar que las hojas de estilo no tienen errores |
| <!-- Manuel: Figma (wireframes) --> | |
| <!-- Neira: herramientas de las portadas y multimedia (ver multimedia.md) --> | |

## 6. Decisiones principales y limitaciones

### Decisiones

| Decisión | Por qué |
|---|---|
| **Redirigir después de cada formulario** | Al recargar no se repite la acción (ver [apartado 2](#redirección-después-de-cada-formulario)) |
| **Validar en el navegador y en el servidor** | El navegador avisa rápido y el servidor es el que garantiza que los datos son correctos |
| **Refactorizar el CSS con Bootstrap** | La hoja original tenía más de 1.300 líneas y estilos repetidos. La dividimos en cuatro archivos, usamos Bootstrap para la estructura y el menú, y unificamos los componentes repetidos, manteniendo el mismo aspecto. Capturas del antes y el después en [`img/refactor-css/`](img/refactor-css/) |
| **Slider por género en lugar de cuadrícula** | Con 46 libros, la cuadrícula obligaba a bajar mucho para llegar al último género |
| **Aplicar el tema desde PHP** | PHP lee la cookie del tema y genera la página ya en oscuro. Si lo hiciera solo JavaScript, la página se vería un instante en claro antes de cambiar |
| **Archivo de configuración de ejemplo** | `config/db.php` tiene los datos de conexión y no se sube a GitHub. En su lugar se sube `db_example.php`, sin datos reales |
| **`SET NAMES utf8mb4` en `schema.sql`** | Asegura que las tildes se importan bien aunque se elija otra codificación al importar. Sin él, los géneros con tilde quedaban mal guardados y no se podían añadir libros de esos géneros |
| **Borrar los archivos subidos si falla el guardado** | Si la base de datos falla después de subir la portada, se borra para no dejar archivos sin libro |
| <!-- Manuel y Neira: añadid vuestras decisiones --> | |

### Limitaciones

- **El catálogo es compartido.** Cualquier usuario con sesión puede editar o borrar cualquier libro, y el estado de lectura es el mismo para todos. Para un club pequeño es suficiente; en uno grande habría que añadir roles (por ejemplo, un administrador).
- **Los favoritos y la última lectura se guardan en cookies del navegador.** No se comparten entre dispositivos y se pierden si se borran las cookies. Guardarlos en la base de datos lo solucionaría. Lo hemos hecho así a propósito, para trabajar con cookies en el cliente.
- **Figma**  Diseñar los wireframes de las vistas principales en versión escritorio y móvil antes de maquetar (ver [documento de diseño](diseno.md#4-wireframes)).
- **Centralizar la validación en un objeto de reglas**  Separar las expresiones regulares y mensajes en `Validador.reglas` permite añadir o cambiar normas sin tocar la lógica que pinta los errores.
- **Conectar HTML y JS con atributos `data-*`**  `data-validar`, `data-panel` y `data-confirmar` evitan mezclar código JavaScript dentro de las etiquetas HTML y hacen que el mismo script sirva para varios formularios.
- **Detectar el tema del sistema con `matchMedia`**  Si es la primera visita y no hay cookie guardada, la web respeta automáticamente si el usuario tiene el modo oscuro activado en su sistema operativo.
- **Respetar `prefers-reduced-motion` en el banner**  En «Sobre nosotros», si el usuario tiene activada la reducción de movimiento en su sistema, se muestra una imagen fija en lugar de la animación.
