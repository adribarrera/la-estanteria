# Diagrama de usuario en la aplicación

Recorrido de un usuario por La Estantería. Las acciones están agrupadas en tres bloques según lo que hace falta para hacerlas: nada (visitante), pasar por el acceso o tener la sesión iniciada. Para que se lea mejor, el recorrido está dividido en tres partes, una por bloque; los óvalos «sigue en la parte…» y «viene de la parte…» indican cómo se enlazan.

## Parte 1: visitante (sin sesión)

Lo que puede hacer cualquiera al entrar en la web. Desde el catálogo se puede ir al acceso, que sigue en la parte 2.

```mermaid
---
config:
  flowchart:
    wrappingWidth: 400
    subGraphTitleMargin:
      top: 8
      bottom: 22
---
flowchart TD
    inicio(["Entra en La Estantería"]) --> catalogo["Catálogo (index.php)"]

    subgraph visitante["Sin sesión: visitante"]
        buscar["Buscar libros<br/>(por título o autor, sin tildes)"]
        ficha["Ver la ficha de un libro<br/>(detalle.php?id=)"]
        tema["Cambiar tema claro / oscuro<br/>(cookie tema)"]
        sobre["Sobre nosotros<br/>(booktrailer)"]
        audio["Escuchar el audiolibro"]
        favorito["Marcar / desmarcar favorito<br/>(cookie favoritos: salen en el catálogo<br/>como «Tus favoritos»)"]
        ultimo["Se guarda el último libro consultado<br/>(cookie ultimoLibro: sale en el catálogo<br/>como «Última lectura»)"]
        ficha --> audio
        ficha --> favorito
        ficha --> ultimo
    end

    catalogo --> buscar
    catalogo --> ficha
    catalogo --> tema
    catalogo --> sobre
    catalogo --> aParte2(["Iniciar sesión / Registrarse<br/>(sigue en la parte 2)"])
```

## Parte 2: acceso (login.php)

Iniciar sesión o registrarse. Si los datos son correctos, el usuario pasa a la parte 3.

```mermaid
---
config:
  flowchart:
    wrappingWidth: 400
    subGraphTitleMargin:
      top: 8
      bottom: 22
---
flowchart TD
    subgraph acceso["Acceso (login.php)"]
        desdeParte1(["Viene del catálogo<br/>(parte 1)"])
        desdeParte1 --> login
        login["Iniciar sesión / Registrarse"]
        sesion{"¿Datos correctos?"}
        error["Se muestra el mensaje de error"]
        login --> sesion
        sesion -->|No| error
        error -->|"Vuelve a intentarlo"| login
    end

    sesion -->|Sí| aParte3(["Usuario con sesión<br/>(sigue en la parte 3)"])
```

## Parte 3: usuario registrado (con sesión)

Lo que solo se puede hacer con la sesión iniciada. Al cerrar sesión se vuelve al catálogo como visitante (parte 1).

```mermaid
---
config:
  flowchart:
    wrappingWidth: 400
    subGraphTitleMargin:
      top: 8
      bottom: 22
---
flowchart TD
    subgraph conSesion["Con sesión: usuario registrado"]
        desdeParte2(["Viene del acceso<br/>(parte 2)"])
        desdeParte2 --> registrado
        registrado["Usuario con sesión<br/>($_SESSION)"]
        subgraph libros["Gestionar libros"]
            anadir["Añadir un libro con portada y audio<br/>(formulario.php)"]
            editar["Editar los datos de un libro<br/>(formulario.php?id=)"]
            estado["Cambiar el estado de lectura<br/>(pendiente, leyendo, leído)"]
            borrarLibro["Eliminar un libro<br/>(pide confirmación)"]
        end
        subgraph resenas["Reseñas"]
            resena["Publicar una reseña de 1 a 5"]
            borrarResena["Borrar sus propias reseñas<br/>(pide confirmación)"]
        end
        logout(["Cerrar sesión<br/>(logout.php)"])
        registrado --> libros
        registrado --> resenas
        registrado --> logout
    end

    logout -.->|"Vuelve como visitante"| aParte1(["Catálogo sin sesión<br/>(parte 1)"])
```

## Cómo leer el diagrama

| Elemento | Significado |
|---|---|
| Óvalo | Inicio o final del recorrido: entrar en la web y cerrar sesión |
| Rectángulo | Una pantalla o una acción del usuario |
| Rombo | Una decisión: según la respuesta se sigue un camino u otro |
| Flecha continua | El usuario pasa de un paso al siguiente |
| Flecha discontinua | Vuelta atrás: al cerrar sesión se vuelve al catálogo como visitante |
| Bloque | Agrupa las acciones según lo que pide la aplicación |

| Bloque | Qué agrupa |
|---|---|
| **Sin sesión: visitante** | Lo que puede hacer cualquiera: buscar, ver fichas, escuchar el audio, marcar favoritos, cambiar el tema y ver Sobre nosotros. Los favoritos, el último libro y el tema se guardan en cookies del navegador |
| **Acceso (login.php)** | Iniciar sesión o registrarse, con la comprobación de los datos. Si son incorrectos (usuario o contraseña que no coinciden, campos vacíos, usuario o correo ya registrado...), `login.php` muestra el error en el mismo formulario y se puede repetir. Si son correctos, guarda el usuario en `$_SESSION` y lleva al catálogo con la sesión iniciada |
| **Con sesión: usuario registrado** | Lo que solo se puede hacer con la sesión iniciada (`$_SESSION`). Dentro hay dos grupos: **Gestionar libros** (añadir, editar, cambiar el estado y eliminar) y **Reseñas** (publicar y borrar las propias), además de cerrar sesión. Borrar un libro o una reseña pide confirmación antes |
