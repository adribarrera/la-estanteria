import { Slider } from "./slider.js";

/**
 * Clase LectorClub que guarda los datos del lector. 
 */

export class LectorClub {
    /**
     * Inicializa el lector. Se ejecuta automáticamente al crearlo con new.
     * @param {string|null} ultimoLibro - Título del último libro consultado, o null.
     * @param {string[]} favoritos - Lista de títulos.
     */
    constructor(ultimoLibro = null, favoritos = []) {
        // Guardamos datos en el objeto.
        this.ultimoLibro = ultimoLibro;
        this.favoritos = favoritos;
    }

    /**
     * Registra el último libro que ha consultado el lector.
     * @param {string} titulo - Título del libro visitado.
     * @returns {void}
     */
    registrarVisita(titulo) {
        // Se guarda el título del libro visitado.
        this.ultimoLibro = titulo;
    }

    /**
     * Añade el libro a favoritos si no está, o lo quita si ya estaba.
     * @param {string} titulo - Título del libro.
     * @returns {boolean} true si el libro queda en favoritos, false si se ha quitado.
     */
    toggleFavorito(titulo) {
        // Buscamos la posición del título en el array.
        const posicion = this.favoritos.indexOf(titulo);

        if (posicion === -1) {
            // No estaba: lo añadimos al final.
            this.favoritos.push(titulo);
            return true;
        }

        // Ya estaba: lo quitamos.
        this.favoritos.splice(posicion, 1);
        return false;
    }
}

/**
 * Crea una cookie con el nombre, valor y número de días que se conservará.
 * @param {string} nombre - Nombre de la cookie.
 * @param {string} valor - Valor de la cookie.
 * @param {number} dias - Número de días que se conservará la cookie.
 * @returns {void}
 */
export function setCookie(nombre, valor, dias) {
    // Fecha actual.
    const fecha = new Date();
    // Sumamos los días convertidos a milisegundos.
    fecha.setTime(fecha.getTime() + dias * 24 * 60 * 60 * 1000);
    // Creamos la cookie.
    document.cookie = `${nombre}=${encodeURIComponent(valor)}; expires=${fecha.toUTCString()}; path=/`;
}

/**
 * Busca una cookie por su nombre y devuelve su valor.
 * @param {string} nombre - Nombre de la cookie que se busca.
 * @returns {string|null} El valor decodificado, o null si no existe.
 */
export function getCookie(nombre) {
    // Comprueba que el navegador tiene las cookies activadas.
    if (!navigator.cookieEnabled) {
        return null;
    }
    // Recorremos todas las cookies.
    for (const cookie of document.cookie.split("; ")) {
        // Divide la cookie en nombre y valor.
        const [nombreCookie, valorCookie] = cookie.split("=");
        // Si el nombre coincide, devolvemos el valor decodificado.
        if (nombreCookie === nombre) {
            return decodeURIComponent(valorCookie);
        }
    }
    return null;
}

/**
 * Guarda en una cookie el título del libro que se está consultando.
 * @param {LectorClub} lector - Instancia del lector actual.
 * @returns {void}
 */
function guardarUltimaLectura(lector) {
    // Comprobamos que estamos en la ficha de uno de los libros.
    const infoLibro = document.querySelector('.info-libro');
    if (!infoLibro) {
        return;
    }
    // Leer el título del libro desde <h1>
    const titulo = infoLibro.querySelector('h1').textContent;
    lector.registrarVisita(titulo);
    // Guardamos el título del libro en una cookie.
    setCookie('ultimoLibro', titulo, 30);
}

/**
 * Devuelve el bloque del encabezado donde van los datos del lector.
 * Si todavía no existe, lo crea.
 * @returns {HTMLElement} El bloque .datos-lector.
 */
function obtenerDatosLector() {
    let bloque = document.querySelector('.datos-lector');
    if (!bloque) {
        bloque = document.createElement('div');
        bloque.classList.add('datos-lector');
        document.querySelector('.encabezado-seccion').appendChild(bloque);
    }
    return bloque;
}

/**
 * Crea un enlace a la ficha del libro buscando su tarjeta en el catálogo por el título.
 * Si el libro no está en el catálogo (por ejemplo, se ha borrado), devuelve el título sin enlace.
 * @param {string} titulo - Título del libro.
 * @returns {HTMLElement} Un <a> con el enlace, o un <span> con el título.
 */
function crearEnlaceLibro(titulo) {
    for (const tarjeta of document.querySelectorAll('.libro')) {
        if (tarjeta.querySelector('span').textContent === titulo) {
            const enlace = document.createElement('a');
            enlace.setAttribute('href', tarjeta.getAttribute('href'));
            enlace.textContent = titulo;
            return enlace;
        }
    }
    const texto = document.createElement('span');
    texto.textContent = titulo;
    return texto;
}

/**
 * Muestra en el catálogo el aviso "Última lectura consultada: "
 * Solo actúa en el catálogo (index).
 * @param {LectorClub} lector - Instancia del lector actual.
 * @returns {void}
 */
function mostrarUltimaLectura(lector) {
    // Comprobamos que estamos en el catálogo.
    const rejillaLibros = document.querySelector('.rejilla-libros');
    if (!rejillaLibros) {
        return;
    }

    // Si el lector no ha consultado ningún libro, no mostramos nada.
    if (!lector.ultimoLibro) {
        return;
    }

    // Crear un elemento <p> con el último libro consultado.
    const aviso = document.createElement('p');
    // Le damos el texto con textContent (seguro frente a XSS) y detrás el título como enlace.
    aviso.textContent = 'Última lectura consultada: ';
    aviso.appendChild(crearEnlaceLibro(lector.ultimoLibro));
    // Insertamos el aviso en el bloque de datos del lector.
    obtenerDatosLector().appendChild(aviso);
}


/**
 * Muestra en el catálogo los 5 últimos libros añadidos a favoritos, con enlace a su ficha.
 * Solo actúa en el catálogo (index).
 * @param {LectorClub} lector - Instancia del lector actual.
 * @returns {void}
 */
function mostrarFavoritos(lector) {
    // Comprobamos que estamos en el catálogo.
    if (!document.querySelector('.rejilla-libros')) {
        return;
    }

    // Si no hay favoritos, no mostramos nada.
    if (lector.favoritos.length === 0) {
        return;
    }

    const aviso = document.createElement('p');
    aviso.textContent = 'Tus favoritos: ';

    // Los más recientes están al final del array: lo recorremos hacia atrás y paramos en 5.
    const ultimo = lector.favoritos.length - 1;
    const inicio = Math.max(0, lector.favoritos.length - 5);
    for (let i = ultimo; i >= inicio; i--) {
        // A partir del segundo título ponemos una coma delante
        if (i < ultimo) {
            const coma = document.createElement('span');
            coma.textContent = ', ';
            aviso.appendChild(coma);
        }
        aviso.appendChild(crearEnlaceLibro(lector.favoritos[i]));
    }

    obtenerDatosLector().appendChild(aviso);
}

/**
 * Crea desde JavaScript el botón de favoritos en la ficha del libro y gestiona su clic.
 * Solo actúa en la ficha de un libro.
 * @param {LectorClub} lector - Instancia del lector actual.
 * @returns {void}
 */
function prepararBotonFavorito(lector) {
    // Comprobamos que estamos en la ficha de un libro.
    const infoLibro = document.querySelector('.info-libro');
    if (!infoLibro) {
        return;
    }

    // Leemos el título del libro desde su <h1>.
    const titulo = infoLibro.querySelector('h1').textContent;

    // Creamos el botón de favoritos.
    const button = document.createElement('button');
    // Botón para que nunca envíe un formulario, y las clases de estilo de la web.
    button.type = 'button';
    button.classList.add('btn', 'btn-secundario');

    // El texto depende de si el libro ya está en favoritos.
    if (lector.favoritos.includes(titulo)) {
        button.textContent = "Quitar de favoritos";
    } else {
        button.textContent = "Añadir a favoritos";
    }

    // Insertamos el botón junto al estado de lectura.
    infoLibro.querySelector('.acciones-lectura').appendChild(button);

    // Al hacer clic, añadimos o quitamos el libro de favoritos.
    button.addEventListener('click', function () {
        // toggleFavorito devuelve true si el libro queda en favoritos y false si se quita.
        const esFavorito = lector.toggleFavorito(titulo);

        // Actualizamos el texto del botón según el nuevo estado.
        if (esFavorito) {
            button.textContent = "Quitar de favoritos";
        } else {
            button.textContent = "Añadir a favoritos";
        }

        // Guardamos la lista en una cookie, con los títulos unidos por comas.
        setCookie('favoritos', lector.favoritos.map((titulo) => encodeURIComponent(titulo)).join(','), 30);
    });
}

/**
 * Pasa el texto a minúsculas y le quita las tildes, para que "dracula" encuentre "Drácula".
 * @param {string} texto - Texto a preparar para comparar.
 * @returns {string} El texto en minúsculas y sin tildes.
 */
function normalizarTexto(texto) {
    return texto.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
}

/**
 * Activa el buscador del catálogo: filtra las tarjetas mientras el usuario escribe
 * y, en el catálogo, evita que Intro envíe el formulario.
 * @returns {void}
 */
function activarBuscador() {
    // Buscamos el campo del buscador; si no existe, salimos.
    const buscador = document.getElementById('buscador-catalogo');
    if (!buscador) {
        return;
    }

    // Cada vez que se escribe o borra una letra, filtramos las tarjetas.
    buscador.addEventListener('input', function () {
        // Lo escrito, sin espacios sobrantes, en minúsculas y sin tildes.
        const buscado = normalizarTexto(buscador.value.trim());

        // Recorremos todas las tarjetas del catálogo.
        document.querySelectorAll(".libro").forEach(function (tarjeta) {
            // Comprobamos si el título o el autor (sin tildes) contienen lo escrito.
            const titulo = tarjeta.querySelector("span").textContent;
            const autor = tarjeta.getAttribute("data-autor");
            const mostrar = normalizarTexto(titulo).includes(buscado) || normalizarTexto(autor).includes(buscado);

            // Si coincide, la mostramos con su estilo del CSS; si no, la ocultamos.
            if (mostrar) {
                tarjeta.style.display = "";
            } else {
                tarjeta.style.display = "none";
            }
        });

        // Ocultamos los generos que se quedan sin ningun libro visible
        let generosVisibles = 0;
        document.querySelectorAll(".genero").forEach(function (genero) {
            // Contamos cuantos libros del genero siguen visibles
            let visibles = 0;
            genero.querySelectorAll(".libro").forEach(function (tarjeta) {
                if (tarjeta.style.display !== "none") {
                    visibles++;
                }
            });

            if (visibles > 0) {
                genero.style.display = "";
                generosVisibles++;
            } else {
                genero.style.display = "none";
            }
        });

        // Si no queda ningun genero visible mostramos el mensaje de sin resultados
        const sinResultados = document.getElementById("sin-resultados");
        if (sinResultados) {
            if (generosVisibles > 0) {
                sinResultados.classList.add("d-none");
            } else {
                sinResultados.classList.remove("d-none");
            }
        }

        // Han cambiado los libros de cada fila asi que recolocamos las flechas del slider
        Slider.actualizarTodos();
    });

    // En el catálogo, Intro no envía el formulario (ya filtramos en vivo).
    const formulario = buscador.closest('form');
    if (formulario && document.querySelector('.rejilla-libros')) {
        formulario.addEventListener('submit', function (evento) {
            // Cancelamos la acción por defecto del formulario: enviarse y recargar la página.
            evento.preventDefault();
        });
    }
}

/**
 * Punto de entrada del módulo: recupera los datos del lector desde las cookies,
 * crea el lector y activa todas las funcionalidades del club.
 * La importa y la llama app.js al cargar la página.
 * @returns {void}
 */
export function iniciarClub() {
    // Leemos de las cookies el último libro y los favoritos.
    const ultimoLibro = getCookie('ultimoLibro');
    const favoritosCookie = getCookie('favoritos');

    // Convertimos el texto de la cookie en un array de títulos o vacío si no hay favoritos.
    let favoritos;

    if (favoritosCookie) {
        // Cada título va codificado para que una coma dentro del título no lo parta en dos
        favoritos = favoritosCookie.split(',').map((titulo) => decodeURIComponent(titulo));
    } else {
        favoritos = [];
    }

    // Creamos el lector con los datos recuperados.
    const lector = new LectorClub(ultimoLibro, favoritos);

    // Activamos cada funcionalidad (cada una comprueba si está en su página).
    guardarUltimaLectura(lector);
    mostrarUltimaLectura(lector);
    mostrarFavoritos(lector);
    prepararBotonFavorito(lector);
    activarBuscador();
}
