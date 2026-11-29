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

    %% Inicio de sesión: la decisión que separa visitante y usuario registrado
    catalogo --> login["Iniciar sesión / Registrarse<br/>(login.php)"]
    login --> sesion{"¿Datos correctos?"}
    sesion -->|No| login
    sesion -->|Sí| registrado["Usuario con sesión"]

    %% Solo con sesión iniciada ($_SESSION["id_usuario"])
    registrado --> anadir["Añadir un libro con portada y audio<br/>(formulario.php)"]
    registrado --> editar["Editar los datos de un libro<br/>(formulario.php?id=)"]
    registrado --> estado["Cambiar el estado de lectura<br/>(pendiente, leyendo, leído)"]
    registrado --> resena["Publicar una reseña de 1 a 5"]
    registrado --> borrarResena["Borrar sus propias reseñas"]
    registrado --> borrarLibro["Eliminar un libro"]
    registrado --> logout(["Cerrar sesión<br/>(logout.php)"])
    logout -->|"Vuelve como visitante"| catalogo
```