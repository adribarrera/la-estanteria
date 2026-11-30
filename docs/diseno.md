# Diseño de La Estantería

## 1. Público objetivo y justificación

**Público:** lectores habituales, estudiantes y miembros de clubes de lectura que quieren organizar sus lecturas, descubrir títulos y compartir opiniones sin el ruido ni la publicidad de las redes sociales masivas.

**Decisiones de comunicación visual:**

- **Estética editorial y cálida.** El crema, el marrón tinta y el terracota evocan el papel y una estantería en casa. Transmiten calma y cercanía, lo contrario de una interfaz fría y recargada.
- **Las portadas son las protagonistas.** El catálogo muestra los libros en filas de portadas, una por género, y la interfaz se mantiene discreta para no competir con ellas.
- **Tipografía con serifa en los títulos.** Da carácter literario y separa los títulos de las obras del resto de la interfaz, que usa una sans-serif neutra y legible.
- **Modo claro y modo oscuro.** El claro (papel crema) sirve para la lectura diurna. El oscuro (marrón tostado suave) sirve para consultar el club por la noche sin cansar la vista. La preferencia se guarda y se recuerda en las siguientes visitas.
- **Navegación simple.** Tres pantallas principales (catálogo, detalle y formulario), una jerarquía clara y un navbar fijo, para que cualquier usuario se oriente sin aprendizaje previo.
- **Diseño adaptable.** La interfaz funciona en móvil y en escritorio.

## 2. Paleta de colores

Los valores coinciden con las variables CSS de `styles.css` (modo claro) y `dark-theme.css` (modo oscuro).

### Modo claro (papel y tinta)

| Uso | Variable CSS | HEX |
|---|---|---|
| Fondo | `fondo` | <span style="display:inline-block; width:12px; height:12px; background-color:#FAF8F2; border-radius:2px; margin-right:5px;"></span> `#FAF8F2` |
| Tarjetas y secciones | `tarjeta` | <span style="display:inline-block; width:12px; height:12px; background-color:#F5F0E6; border-radius:2px; margin-right:5px;"></span> `#F5F0E6` |
| Texto principal | `texto` | <span style="display:inline-block; width:12px; height:12px; background-color:#5A4E47; border-radius:2px; margin-right:5px;"></span> `#5A4E47` |
| Texto secundario | `texto-sec` | <span style="display:inline-block; width:12px; height:12px; background-color:#8A7F76; border-radius:2px; margin-right:5px;"></span> `#8A7F76` |
| Acento (botones, enlaces) | `acento` | <span style="display:inline-block; width:12px; height:12px; background-color:#B57F65; border-radius:2px; margin-right:5px;"></span> `#B57F65` |
| Acento al pasar el ratón | `acento-hover` | <span style="display:inline-block; width:12px; height:12px; background-color:#9C6850; border-radius:2px; margin-right:5px;"></span> `#9C6850` |
| Campos de formulario | `campo` | <span style="display:inline-block; width:12px; height:12px; background-color:#FFFFFF; border-radius:2px; margin-right:5px;"></span> `#FFFFFF` |
| Texto sobre el acento | `sobre-acento` | <span style="display:inline-block; width:12px; height:12px; background-color:#FFFFFF; border-radius:2px; margin-right:5px;"></span> `#FFFFFF` |
| Bordes | `borde` | `rgba(90, 78, 71, 0.18)` |

### Modo oscuro (marrón tostado)

Se activa con `data-tema="oscuro"` en `<html>`.

| Uso | Variable CSS | HEX |
|---|---|---|
| Fondo | `fondo` | <span style="display:inline-block; width:12px; height:12px; background-color:#2A2420; border-radius:2px; margin-right:5px;"></span> `#2A2420` |
| Tarjetas y secciones | `tarjeta` | <span style="display:inline-block; width:12px; height:12px; background-color:#352E29; border-radius:2px; margin-right:5px;"></span> `#352E29` |
| Texto principal | `texto` | <span style="display:inline-block; width:12px; height:12px; background-color:#F5F0E6; border-radius:2px; margin-right:5px;"></span> `#F5F0E6` |
| Texto secundario | `texto-sec` | <span style="display:inline-block; width:12px; height:12px; background-color:#B8AEA4; border-radius:2px; margin-right:5px;"></span> `#B8AEA4` |
| Acento (botones, enlaces) | `acento` | <span style="display:inline-block; width:12px; height:12px; background-color:#C98F74; border-radius:2px; margin-right:5px;"></span> `#C98F74` |
| Acento al pasar el ratón | `acento-hover` | <span style="display:inline-block; width:12px; height:12px; background-color:#D9A28A; border-radius:2px; margin-right:5px;"></span> `#D9A28A` |
| Campos de formulario | `campo` | <span style="display:inline-block; width:12px; height:12px; background-color:#241F1B; border-radius:2px; margin-right:5px;"></span> `#241F1B` |
| Texto sobre el acento | `sobre-acento` | <span style="display:inline-block; width:12px; height:12px; background-color:#2A2420; border-radius:2px; margin-right:5px;"></span> `#2A2420` |
| Bordes | `borde` | `rgba(245, 240, 230, 0.16)` |

### Contraste (WCAG 2.1, mínimo AA 4,5:1 en texto normal)

| Combinación | Claro | Oscuro |
|---|---|---|
| Texto principal / fondo | 7,56  | 13,48  |
| Texto principal / tarjeta | 7,07  | 11,75  |
| Texto secundario / fondo | 3,68  | 7,02  |
| Texto secundario / tarjeta | 3,44  | 6,12  |
| Texto sobre botón de acento | 3,39  | 5,59  |

**Puntos a mejorar en el modo claro:** el texto secundario y el texto blanco sobre el botón de acento no llegan a 4,5:1. Ajustes propuestos, ya comprobados:

- `texto-sec`: <span style="display:inline-block; width:12px; height:12px; background-color:#8A7F76; border-radius:2px; margin-right:5px;"></span> `#8A7F76` → <span style="display:inline-block; width:12px; height:12px; background-color:#6F645C; border-radius:2px; margin-right:5px;"></span> `#6F645C` (5,06 sobre la tarjeta).
- `acento`: <span style="display:inline-block; width:12px; height:12px; background-color:#B57F65; border-radius:2px; margin-right:5px;"></span> `#B57F65` → <span style="display:inline-block; width:12px; height:12px; background-color:#9A6248; border-radius:2px; margin-right:5px;"></span> `#9A6248` (4,98 con texto blanco).

## 3. Tipografías

| Uso | Fuente | Alternativas (fallback) |
|---|---|---|
| Títulos y nombre de la app (`fuente-titulo`) | **Georgia** (serifa) | "Times New Roman", serif |
| Cuerpo, navegación y formularios (`fuente-texto`) | **Inter** (sans-serif) | ui-sans-serif, system-ui, "Segoe UI", sans-serif |

- Georgia es una fuente del sistema, por lo que no requiere descarga.
- Inter se declara como primera opción; si no está instalada, se usa la fuente del sistema. Está bajo licencia SIL Open Font License 1.1.
- Escala orientativa: títulos de página entre 36 y 62 px (`clamp` en el detalle, 42 px en los formularios), títulos de sección 30 px (26 px en móvil), cuerpo 15–17 px, texto pequeño 13 px.
- Interlineado del cuerpo: 1,5.

## 4. Wireframes

Tres vistas principales, en versión escritorio (1440 px) y móvil (390 px).

### Catálogo 

Header con logo y buscador, navbar fijo, cuadrícula de libros agrupada por géneros (Romance; Misterio y crimen; Ciencia ficción y fantasía; Religión y desarrollo personal), reseñas destacadas y footer.

| Escritorio | Móvil |
|---|---|
| ![Catálogo escritorio](img/wireframes/inicio.jpeg) | ![Catálogo móvil](img/wireframes/inicio-movil.jpg) |

### Detalle del libro y reseñas 

Portada, datos y valoración, resumen y listado de reseñas.

| Escritorio | Móvil |
|---|---|
| ![Detalle escritorio](img/wireframes/detalle-libro.png) | ![Detalle móvil](img/wireframes/detalle-libro-movil.jpg) |

### Formulario de alta y edición 

Campos obligatorios (título, autor, género, año, sinopsis, estado de lectura y portada) y reseña opcional.

| Escritorio | Móvil |
|---|---|
| ![Formulario escritorio](img/wireframes/formulario.png) | ![Formulario móvil](img/wireframes/formulario-movil.jpg) |

### Log In 

Campos obligatorios para poder iniciar sesión/registrarse dependiendo del estado en el que se encuentre el usuario.  

| Escritorio | Móvil |
|---|---|
| ![Log In escritorio](img/wireframes/login-inicio-sesion.png) | ![Log In móvil](img/wireframes/login-movil.jpg) |

| Escritorio | Móvil |
|---|---|
| ![Registrarse escritorio](img/wireframes/login-registro.png) | ![Registrarse móvil](img/wireframes/login-registro-movil.jpg) |

## 5. Navegación

La Estantería tiene pocas páginas y todas se alcanzan desde la cabecera, que es la misma en toda la web. Cualquiera puede consultar el catálogo; para cambiar datos hay que iniciar sesión.

### Casos de uso

Hay dos actores. El **visitante** es cualquier persona que entra en la web sin iniciar sesión. El **usuario registrado** puede hacer todo lo que hace el visitante y, además, modificar el catálogo y escribir reseñas.

![Diagrama de casos de uso con los actores visitante y usuario registrado](img/casos-uso.png)

| Actor | Qué puede hacer |
|---|---|
| Visitante | Ver el catálogo, buscar libros, ver el detalle de un libro, leer reseñas, escuchar el audio, cambiar el tema, marcar favoritos, registrarse e iniciar sesión |
| Usuario registrado | Todo lo anterior, y además añadir, editar y eliminar libros, cambiar el estado de lectura, publicar reseñas, borrar sus propias reseñas y cerrar sesión |

### Páginas y cómo se llega a cada una

| Página | Archivo | Cómo se llega | ¿Pide sesión? |
|---|---|---|---|
| Catálogo | `index.php` | Es la página de entrada. También desde el logo, el enlace «Catálogo» de la navbar y al terminar acciones como iniciar o cerrar sesión, o eliminar un libro | No |
| Búsqueda | `index.php?q=...` | Desde el buscador de la cabecera. En el catálogo filtra en vivo mientras se escribe; desde las demás páginas, al pulsar Intro abre el catálogo con esa búsqueda | No |
| Reseñas recientes | `index.php#resenas-recientes` | Enlace «Reseñas recientes» de la navbar, que baja hasta esa sección del catálogo | No |
| Detalle del libro | `detalle.php?id=N` | Pulsando una portada del catálogo o el título de un libro en las reseñas recientes | No para verlo. Sí para cambiar el estado, publicar o borrar una reseña, editar y eliminar |
| Formulario de alta | `formulario.php` | Botón «Añadir libro» de la navbar | Sí: sin sesión, redirige a `login.php` |
| Formulario de edición | `formulario.php?id=N` | Botón «Editar libro» del detalle | Sí: sin sesión, redirige a `login.php` |
| Acceso | `login.php` | Botón «Login» de la cabecera o «Iniciar sesión o registrarse» en el detalle de un libro. Tiene dos pestañas: iniciar sesión y registrarse | No. Si ya hay sesión, redirige al catálogo |
| Sobre nosotros | `sobre-nosotros.php` | Enlace «Sobre nosotros» de la navbar | No |
| Cerrar sesión | `logout.php` | Botón «Salir» de la cabecera, que solo aparece con la sesión iniciada | Sí. Cierra la sesión y vuelve al catálogo |

Las opciones que piden sesión no se muestran a quien no la ha iniciado. En el detalle de un libro, el visitante ve los datos y las reseñas, pero no los botones de editar, eliminar o cambiar el estado, ni el formulario de reseña: en su lugar aparece un botón para iniciar sesión. Además, aunque alguien intentara enviar esas acciones directamente, el servidor comprueba la sesión antes de hacer nada.

El recorrido completo del usuario, paso a paso, está en el [diagrama de flujo del usuario](diagramas/usuario-aplicacion.md).

### Cambios respecto a los wireframes

Respecto a los wireframes, quitamos el enlace «Inicio» de la navbar porque llevaba al mismo sitio que «Catálogo». El logo también lleva a la página principal.

«Añadir libro» no va en la lista de enlaces, sino como botón con el color de acento a la derecha de la barra: es una acción, no una sección, y así se distingue del resto.

El catálogo pasa de una cuadrícula a una fila por género con flechas para desplazarse. Con 46 libros, la cuadrícula obligaba a bajar mucho para llegar al último género.

Añadimos la página «Sobre nosotros», que no estaba en los wireframes, para mostrar el banner animado y el booktrailer.

## 6. Implementación de los estilos

### Bootstrap y estilos propios

Usamos Bootstrap 5.3.3 enlazado por CDN junto con estilos propios. Bootstrap se encarga de la estructura y el comportamiento; el aspecto visual es nuestro.

| Con Bootstrap | Con estilos propios |
|---|---|
| Navbar con menú hamburguesa en móvil (`navbar`, `collapse`) | Colores, tipografía y forma de todos los elementos |
| Rejilla de columnas (`row`, `col-*`) en reseñas, detalle y formularios | Slider de portadas por género: una fila con desplazamiento horizontal y flechas, que no encaja en las 12 columnas de Bootstrap |
| Utilidades de alineación y espaciado (`d-flex`, `gap-*`, `mt-*`…) | Campos, alertas y tarjetas: los de Bootstrap tienen colores fijos que no cambian con nuestro modo oscuro |
| Base de los botones (`.btn`), con nuestros colores en sus variables `--bs-btn-*` | |
| Normalización de estilos del navegador (Reboot) | |

Bootstrap carga antes que nuestras hojas para que nuestros estilos lo sobrescriban. Como Reboot añade márgenes a títulos y párrafos con selectores de etiqueta, nuestro reset usa también selectores de etiqueta: a igual especificidad, gana el que se carga después.

### Organización de las hojas de estilo

Seguimos la estructura modular de hojas externas, con el tema oscuro como hoja aparte:

| Archivo | Contenido |
|---|---|
| `components.css` | Piezas que se repiten en varias páginas: cabecera, navbar, pie, títulos, tarjetas, portadas, reseñas, formularios, botones y alertas |
| `styles.css` | Variables del modo claro, estilos base y lo propio de cada página: catálogo, detalle y acceso |
| `responsive.css` | Adaptación a pantallas pequeñas |
| `dark-theme.css` | Variables del modo oscuro |

Para decidir dónde va una regla: si está dentro de un `@media`, va en `responsive.css`; si solo se aplica en modo oscuro, en `dark-theme.css`; si se usa en más de una página, en `components.css`; el resto, en `styles.css`.

Se cargan en este orden, de lo general a lo particular: Bootstrap, `components.css`, `styles.css`, `responsive.css` y `dark-theme.css`. Así, los estilos de cada página pueden ajustar un componente y la adaptación a móvil se aplica sobre todo lo anterior.

### Puntos de corte

Usamos los mismos que Bootstrap para que la estructura y el menú cambien a la vez:

- **Menos de 768 px** (`md`): menú hamburguesa, columnas apiladas y márgenes de móvil.
- **Menos de 576 px** (`sm`): se reduce la separación entre las portadas del slider para que quepan más.

### Componentes reutilizados

- Los tres formularios (libro, reseña y acceso) comparten `.tarjeta-form`, `.cabecera-form` y `.campo`. El de reseña y el de acceso solo añaden un modificador (`.tarjeta-form-resena` y `.tarjeta-auth`) para ajustar su tamaño.
- Todas las secciones usan `.seccion` con el mismo espaciado; las que tienen fondo de tarjeta añaden `.seccion-alterna`.
- Las alertas de error y de éxito tienen la misma forma y solo cambia el color.

### Validación

Validamos las cuatro hojas con el [validador CSS del W3C](https://jigsaw.w3.org/css-validator/), sin errores.

| `components.css` | `styles.css` |
|---|---|
| ![Validación de components.css](img/validacion-css/validacion-components.png) | ![Validación de styles.css](img/validacion-css/validacion-styles.png) |

| `responsive.css` | `dark-theme.css` |
|---|---|
| ![Validación de responsive.css](img/validacion-css/validacion-responsive.png) | ![Validación de dark-theme.css](img/validacion-css/validacion-dark-theme.png) |

## 7. Atribuciones

- Fuentes: Inter (SIL OFL 1.1) y Georgia (fuente del sistema).
- Wireframes: elaborados por el equipo con Figma a partir de bocetos a mano.