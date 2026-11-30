# Guía de uso

Esta guía explica, paso a paso, cómo se usa cada funcionalidad de La Estantería. Para saber qué puede hacer cada tipo de usuario, consulta el [diagrama de casos de uso](diseno.md#casos-de-uso): el **visitante** puede consultar el catálogo sin registrarse, y el **usuario registrado** puede además añadir y editar libros y escribir reseñas.

![Diagrama de casos de uso](img/casos-uso.png)

Si todavía no tienes la aplicación en marcha, sigue antes las [instrucciones de instalación](instalacion.md).

## 1. Recorrer el catálogo

El catálogo (`index.php`) es la página de entrada. Los libros aparecen agrupados por género, cada uno en una fila de portadas.

1. Entra en `http://localhost/la-estanteria/`.
2. Cada género tiene su fila. Si en una fila hay más portadas de las que caben en la pantalla, aparecen las flechas **<** y **>** a la derecha del nombre del género.
3. Pulsa **>** para ver los libros siguientes y **<** para volver. Las flechas se desactivan al llegar al principio o al final de la fila.
4. En el móvil también puedes desplazar la fila deslizando con el dedo.

![Catálogo con las filas de portadas por género y las flechas del slider](img/guia/01-catalogo.webp)

Debajo de los géneros están las **Reseñas recientes**: las tres últimas que se han publicado. También se llega a ellas con el enlace **Reseñas recientes** de la barra de navegación.

## 2. Buscar un libro

1. Escribe en el buscador de la cabecera (**Buscar...**) parte del título o del autor.
2. El catálogo se filtra mientras escribes: solo quedan los libros que coinciden, y los géneros sin resultados se ocultan.
3. No hace falta poner tildes ni respetar mayúsculas: «garcia lorca» encuentra a *Federico García Lorca*.
4. Si no hay ningún libro que coincida, aparece el aviso «No hemos encontrado ningún libro que coincida con tu búsqueda».
5. Para volver a ver todo el catálogo, borra el texto del buscador.

![Búsqueda en vivo filtrando por autor](img/guia/02-buscar.webp)

Desde cualquier otra página, al escribir en el buscador y pulsar **Intro** se abre el catálogo con esa búsqueda.

## 3. Ver un libro

1. Pulsa la portada de un libro en el catálogo, o el título de un libro en una de las reseñas recientes.
2. Se abre su ficha (`detalle.php`) con la portada, el título, el autor, el género, el año, el estado de lectura y la valoración media de las reseñas.
3. Debajo está el **Resumen** (sinopsis) y, si el libro tiene fragmento de audiolibro, un reproductor para escucharlo. Ahora lo tienen *Frankenstein* y *Orgullo y prejuicio*.
4. Al final de la ficha están las **Reseñas** de otros lectores.

![Ficha de un libro con el resumen, el audio y las reseñas](img/guia/03-detalle.webp)

Al volver al catálogo, junto al título aparece **Última lectura consultada** con el último libro que abriste. El título es un enlace: al pulsarlo vuelves a su ficha. Se guarda en una cookie durante 30 días.

## 4. Registrarse e iniciar sesión

### Crear una cuenta

1. Pulsa **Login** en la cabecera.
2. En la página de acceso, abre la pestaña **Registrarse**.
3. Rellena el nombre completo, el nombre de usuario (de 3 a 20 caracteres), el correo y la contraseña dos veces (mínimo 6 caracteres).
4. Pulsa **Registrar**.
5. Si algún dato no es válido, se indica qué hay que corregir. Si todo es correcto, entras directamente con la sesión iniciada.

![Pestaña de registro](img/guia/04-registro.webp)

### Iniciar sesión

1. Pulsa **Login** en la cabecera.
2. Escribe tu correo **o** tu nombre de usuario y la contraseña.
3. Pulsa **Iniciar sesión**. Vuelves al catálogo y en la cabecera aparece tu usuario (`@usuario`) y el botón **Salir**.

![Inicio de sesión](img/guia/05-login.webp)

Para cerrar la sesión, pulsa **Salir** en la cabecera.

## 5. Añadir un libro

*Necesita iniciar sesión. Sin sesión, el botón lleva a la página de acceso.*

1. Pulsa **Añadir libro** en la barra de navegación.
2. Rellena los campos obligatorios: título, autor, género, año de publicación, sinopsis y estado de lectura.
3. Sube la **portada** (WEBP, JPG o PNG, máximo 5 MB). Es obligatoria.
4. Si quieres, sube también un fragmento de **audio** (MP3, OGG o WAV, máximo 15 MB).
5. Pulsa **Guardar**. Si falta algún dato o tiene un formato incorrecto, el formulario avisa antes de enviarse. Si todo va bien, se abre la ficha del libro nuevo.

![Formulario para añadir un libro](img/guia/06-anadir-libro.webp)

## 6. Editar un libro

*Necesita iniciar sesión.*

1. Abre la ficha del libro y pulsa **Editar libro**.
2. Se abre el mismo formulario con los datos actuales ya rellenos.
3. Cambia lo que necesites. La portada y el audio son opcionales: si no subes otros, se mantienen los actuales.
4. Pulsa **Guardar cambios** y vuelves a la ficha. Con **Cancelar** vuelves sin cambiar nada.

![Formulario de edición con los datos del libro](img/guia/07-editar-libro.webp)

## 7. Cambiar el estado de lectura

*Necesita iniciar sesión.*

1. En la ficha del libro, elige el estado en el desplegable: **Pendiente**, **Leyendo** o **Leído**.
2. Pulsa **Guardar estado**.
3. Aparece el aviso «Estado de lectura actualizado» y la ficha muestra el estado nuevo.

El estado es común para todo el club: lo ven así todos los usuarios.

![Cambio del estado de lectura en la ficha](img/guia/08-estado.webp)

## 8. Publicar y borrar una reseña

*Necesita iniciar sesión. Sin sesión, en lugar del formulario aparece el botón «Iniciar sesión o registrarse».*

### Publicar

1. En la ficha del libro, baja hasta **Añadir una reseña**.
2. Elige la **puntuación** (de 1 a 5 estrellas) y escribe el **comentario**.
3. El comentario debe tener entre 10 y 500 caracteres. Si falta la puntuación o el comentario es demasiado corto, el formulario lo indica junto al campo antes de enviarse.
4. Pulsa **Publicar reseña**. Aparece el aviso «Tu reseña se ha publicado correctamente» y la reseña sale en la lista.

![Formulario para publicar una reseña](img/guia/09-publicar-resena.webp)

### Borrar

1. En la lista de reseñas, las tuyas tienen el botón **Eliminar**. Solo puedes borrar tus propias reseñas.
2. Pulsa **Eliminar**. El navegador pregunta «¿Seguro que quieres eliminar tu reseña?».
3. Pulsa **Aceptar** para borrarla o **Cancelar** para dejarla como está. Si la borras, aparece el aviso «La reseña se ha eliminado».

![Reseña propia con el botón Eliminar](img/guia/10-borrar-resena.webp)

![Aviso de reseña eliminada](img/guia/10-resena-eliminada.webp)

## 9. Eliminar un libro

*Necesita iniciar sesión.*

1. Abre la ficha del libro y pulsa **Eliminar libro**.
2. El navegador pregunta «¿Seguro que quieres eliminar este libro? También se borrarán sus reseñas.». Con **Cancelar** no se borra nada.
3. Si pulsas **Aceptar**, el libro se borra junto con su portada, su audio y todas sus reseñas, y vuelves al catálogo.

> **Atención:** una vez confirmado, no se puede deshacer.

El botón **Eliminar libro** es el rojo de la ficha, junto a **Editar libro** (se ve en la captura del apartado 7).

## 10. Marcar favoritos

No necesita iniciar sesión: los favoritos se guardan en una cookie de tu navegador durante 30 días.

1. En la ficha de un libro, pulsa **Añadir a favoritos**.
2. El botón cambia a **Quitar de favoritos**. Si vuelves a abrir el libro más tarde, seguirá marcado.
3. Para quitarlo, pulsa **Quitar de favoritos**.
4. En el catálogo, junto al título, aparece **Tus favoritos** con los 5 últimos libros que has marcado, del más reciente al más antiguo. Cada título es un enlace a su ficha.

Como se guardan en el navegador, los favoritos no se comparten entre dispositivos ni entre navegadores distintos.

![Botón de favoritos en la ficha de un libro](img/guia/12-favoritos.webp)

## 11. Cambiar el tema

1. Pulsa **Tema oscuro** en la cabecera. Toda la web pasa a colores oscuros y el botón cambia a **Tema claro**.
2. Para volver, pulsa **Tema claro**.
3. La elección se guarda en una cookie: la próxima vez que entres, la web se abre con el último tema que elegiste.

| Tema claro | Tema oscuro |
|---|---|
| ![Catálogo con el tema claro](img/guia/01-catalogo.webp) | ![Catálogo con el tema oscuro](img/guia/14-tema-oscuro.webp) |

## 12. Sobre nosotros

En **Sobre nosotros** (barra de navegación) se explica qué es el club y se puede ver el booktrailer de la aplicación.
