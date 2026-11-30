# Diagrama de usuario en la aplicación

```mermaid
flowchart TD
    inicio(["Entra en La Estantería"]) --> catalogo["Catálogo (index.php)"]

    %% Lo que puede hacer cualquier visitante, sin iniciar sesión
    catalogo --> buscar["Buscar libros"]
    catalogo --> ficha["Ver la ficha de un libro"]
    catalogo --> tema["Cambiar tema claro / oscuro"]

    %% Dentro de la ficha, también sin iniciar sesión
    ficha --> audio["Escuchar el audiolibro"]
    ficha --> favorito["Marcar / desmarcar favorito<br/>(cookie favoritos)"]
    ficha --> ultimo["Se guarda el último libro consultado<br/>(cookie ultimoLibro)"]
    ultimo -->|"Aviso en el catálogo"| catalogo
    favorito -->|"Tus favoritos en el catálogo"| catalogo

    %% Inicio de sesión: la decisión que separa visitante y usuario registrado
    catalogo --> login["Iniciar sesión / Registrarse<br/>(login.php)"]
    login --> sesion{"¿Datos correctos?"}
    sesion -->|No| error["Se muestra el mensaje de error<br/>(sigue en login.php)"]
    error -->|"Vuelve a intentarlo"| login
    sesion -->|Sí| registrado["Usuario con sesión<br/>(se guarda en $_SESSION)"]

    %% Solo con sesión iniciada ($_SESSION["id_usuario"])
    registrado --> anadir["Añadir un libro con portada y audio<br/>(formulario.php)"]
    registrado --> editar["Editar los datos de un libro<br/>(formulario.php?id=)"]
    registrado --> estado["Cambiar el estado de lectura<br/>(pendiente, leyendo, leído)"]
    registrado --> resena["Publicar una reseña de 1 a 5"]
    registrado --> borrarResena["Borrar sus propias reseñas<br/>(pide confirmación)"]
    registrado --> borrarLibro["Eliminar un libro<br/>(pide confirmación)"]
    registrado --> logout(["Cerrar sesión<br/>(logout.php)"])
    logout -->|"Vuelve como visitante"| catalogo
```

## Cómo leer el inicio de sesión

El rombo **«¿Datos correctos?»** es una decisión: según la respuesta, el usuario sigue un camino u otro.

| Respuesta | Qué ha pasado | Qué hace la aplicación |
|---|---|---|
| **No** | El correo o usuario no existe, la contraseña no coincide (`password_verify()` falla) o, en el registro, hay algún error (campo vacío, usuario o correo ya registrado, contraseñas distintas...) | `login.php` no redirige: muestra el mensaje de error en el mismo formulario y el usuario puede volver a intentarlo. Es un bucle: se repite hasta que los datos son correctos |
| **Sí** | Los datos son correctos o el registro es válido | Guarda en `$_SESSION` el id, el usuario y el nombre, y redirige al catálogo. Desde ese momento es un «Usuario con sesión» y puede hacer las acciones de la parte inferior del diagrama |
