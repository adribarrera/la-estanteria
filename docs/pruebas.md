# Pruebas de La Estantería

Formato de cada tabla: **paso → resultado esperado → resultado obtenido → captura**.
Estado: ✅ correcto · ❌ fallo (explicar y poner el commit que lo corrige) · ⬜ pendiente.
Capturas en `docs/img/pruebas/` (PNG), con el nombre del ID (`F-01.png`).

**Entorno:** Fecha: 30/11/2026 · Navegadores: Chrome / Firefox / Edge · XAMPP (PHP/MySQL).

## 1. Flujos funcionales

| ID | Paso | Resultado esperado | Obtenido | Captura |
|---|---|---|---|---|
| F-01 | Registro con datos válidos | Se crea la cuenta y se informa al usuario | ✅ | ![F-01](img/pruebas/F-01.png) |
| F-02 | Registro con errores: campos vacíos, correo mal escrito, contraseña corta, contraseñas distintas, usuario ya existente | Cada error muestra su mensaje y no se crea la cuenta | ✅ | ![F-02](img/pruebas/F-02.png) |
| F-03 | Login correcto e incorrecto (contraseña errónea) | El correcto entra; el incorrecto muestra un error y no entra | ✅ | ![F-03](img/pruebas/F-03.png) |
| F-04 | Añadir, editar y eliminar un libro | Se ve en el catálogo y en su ficha; al eliminarlo desaparece | ✅ | ![F-04-1](img/pruebas/F-04-1.png)<br>![F-04-2](img/pruebas/F-04-2.png)<br>![F-04-3](img/pruebas/F-04-3.png) |
| F-05 | Publicar una reseña y cambiar el estado de lectura (Pendiente → Leyendo → Leído) | La reseña y el estado se actualizan en la ficha y en el catálogo | ✅ | ![F-05-1](img/pruebas/F-05-1.png)<br>![F-05-2](img/pruebas/F-05-2.png) |
| F-06 | Buscador: por título, por autor, sin tildes (`dracula`) y sin resultados (`zzzz`) | Filtra al momento; sin resultados muestra el aviso; vacío restablece todo | ✅ | ![F-06](img/pruebas/F-06.png)<br>![F-06-1](img/pruebas/F-06-1.png) |
| F-07 | Slider: siguiente y anterior | Las diapositivas cambian en orden y sin cortes | ✅ | ![F-07-1](img/pruebas/F-07-1.png)<br>![F-07-2](img/pruebas/F-07-2.png) |
| F-08 | Favoritos: marcar, recargar y quitar | Queda marcado tras recargar y desaparece al quitarlo | ✅ | ![F-08-1](img/pruebas/F-08-1.png)<br>![F-08-2](img/pruebas/F-08-2.png) |
| F-09 | Tema: cambiar a oscuro, recargar y abrir otra página | El tema se mantiene y existe la cookie en DevTools → Application → Cookies | ✅ | ![F-09-1](img/pruebas/F-09-1.png)<br>![F-09-2](img/pruebas/F-09-2.png) |
| F-10 | Diálogo de confirmación al eliminar libro | Muestra aviso nativo de confirmación antes de eliminar el libro y sus reseñas | ✅ | ![F-10](img/pruebas/F-10.png) |

## 2. Validación en cliente (JS) y en servidor (PHP)

Para probar el servidor: en Chrome, `F12` → `Ctrl+Shift+P` → "Disable JavaScript", y enviar los mismos datos incorrectos (título de 1 letra, año `3000`, sinopsis corta, portada `.txt`, puntuación `9`).

| ID | Paso | Resultado esperado | Obtenido | Captura |
|---|---|---|---|---|
| V-01 | Con JS: enviar el formulario de libro y el de reseña con datos incorrectos | Errores junto a cada campo; no se envía | ✅ | ![V-01](img/pruebas/V-01.png) |
| V-02 | Sin JS: enviar los mismos datos incorrectos | El servidor los rechaza, muestra el error y no guarda nada | ✅ | ![V-02](img/pruebas/V-02.png) |

## 3. Base de datos (phpMyAdmin → `la_estanteria` → Examinar)

| ID | Acción en la web | Qué se comprueba | Obtenido | Captura |
|---|---|---|---|---|
| B-01 | Alta: registrar usuario, añadir libro, publicar reseña | Hay una fila nueva en cada tabla (la contraseña está cifrada) | ✅ | ![B-01-1](img/pruebas/B-01-1.png)<br>![B-01-2](img/pruebas/B-01-2.png) |
| B-02 | Edición: modificar un libro y su estado | La fila tiene los valores nuevos | ✅ | ![B-02-1](img/pruebas/B-02-1.png)<br>![B-02-2](img/pruebas/B-02-2.png) |
| B-03 | Baja: eliminar una reseña | La fila se borra de la tabla `resenas` y se notifica la eliminación en la web | ✅ | ![B-03-1](img/pruebas/B-03-1.png)<br>![B-03-2](img/pruebas/B-03-2.png)<br>![B-03-3](img/pruebas/B-03-3.png)<br>![B-03-4](img/pruebas/B-03-4.png) |

## 4. Audio y vídeo

Probar reproducir, pausar, volumen y (en vídeo) pantalla completa.

| ID | Recurso | Resultado esperado | Obtenido (Chrome / Firefox / Edge) | Captura |
|---|---|---|---|---|
| M-01 | Audio | Se reproduce y los controles responden en los tres navegadores | ✅ / ✅ / ✅ | ![M-01-1](img/pruebas/M-01-1.png)<br>![M-01-2](img/pruebas/M-01-2.png) |
| M-02 | Vídeo (booktrailer) | Igual, con pantalla completa | ✅ / ✅ / ✅ | ![M-02](img/pruebas/M-02.png) |

## 5. Responsive

Comprobación del diseño adaptable en distintas resoluciones de pantalla.

| ID | Dispositivo / Resolución | Resultado esperado | Obtenido | Captura |
|---|---|---|---|---|
| R-01 | Vista móvil (375px) | Cabecera compactada con menú desplegable, controles apilados y catálogo en columna única | ✅ | ![R-01](img/pruebas/R-01.png) |
| R-02 | Vista tablet (768px) | La cuadrícula y los controles se reorganizan para pantallas intermedias sin desbordamiento | ✅ | ![R-02](img/pruebas/R-02.png) |
| R-03 | Vista escritorio (1440px) | Diseño completo a ancho completo con navegación horizontal y cuadrícula amplia de libros | ✅ | ![R-03](img/pruebas/R-03.png) |

## 6. Depuración

Uso de las herramientas de desarrollo de Chrome (DevTools → pestaña *Sources*) para depurar el código JavaScript mediante puntos de ruptura (*breakpoints*) e inspección de variables y pila de llamadas en tiempo de ejecución.

| ID | Acción / Herramienta | Qué se comprueba | Obtenido | Captura |
|---|---|---|---|---|
| D-01 | Punto de ruptura en DevTools al enviar formulario de libro | La ejecución se detiene en la línea 149 de `validaciones.js` (`mostrarResumen`), permitiendo inspeccionar las variables del ámbito local (`errores: 2`, `formulario`, `resumen`) y la pila de llamadas (*Call Stack*) | ✅ | ![D-01](img/pruebas/D-01.png) |
