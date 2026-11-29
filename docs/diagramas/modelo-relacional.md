# Modelo relacional de la base de datos

Base de datos `la_estanteria` (MySQL).

```mermaid
erDiagram
    libros ||--o{ resenas : "id_libro (ON DELETE CASCADE)"
    usuarios ||--o{ resenas : "id_usuario (ON DELETE CASCADE)"

    usuarios {
        INT id_usuario PK "AUTO_INCREMENT"
        VARCHAR_120 nombre_completo "NOT NULL"
        VARCHAR_50 nombre_usuario UK "NOT NULL"
        VARCHAR_150 email UK "NOT NULL"
        VARCHAR_255 password_hash "NOT NULL"
        DATETIME fecha_registro "DEFAULT CURRENT_TIMESTAMP"
    }

    libros {
        INT id_libro PK "AUTO_INCREMENT"
        VARCHAR_150 titulo "NOT NULL"
        VARCHAR_100 autor "NOT NULL"
        ENUM genero "NOT NULL: Ciencia ficción, Fantasía, Clásico, Terror, Misterio, Romance, Aventura, Poesía"
        INT anio_publicacion "NOT NULL"
        ENUM estado "NOT NULL DEFAULT pendiente: pendiente, leyendo, leido"
        TEXT sinopsis "NOT NULL"
        VARCHAR_255 portada "NOT NULL DEFAULT default_portada.webp"
        VARCHAR_255 audio "NULL"
        DATETIME fecha_registro "DEFAULT CURRENT_TIMESTAMP"
    }

    resenas {
        INT id_resena PK "AUTO_INCREMENT"
        INT id_libro FK "NOT NULL"
        INT id_usuario FK "NOT NULL"
        TINYINT puntuacion "NOT NULL, CHECK 1 a 5"
        TEXT comentario "NOT NULL"
        DATETIME fecha_creacion "DEFAULT CURRENT_TIMESTAMP"
    }

```
