// Slider del catálogo

// Objeto que añade flechas a cada fila de portadas para desplazarla cuando no caben
export const Slider = {

    //Una entrada por genero con su fila y sus flechas
    filas: [],

    // Crea boton flecha
    crearBoton(texto, etiqueta) {
        const boton = document.createElement("button");
        boton.type = "button";
        boton.className = "slider-boton";
        boton.textContent = texto;
        //El lector de pantalla lee esto en vez de "<" o ">"
        boton.setAttribute("aria-label", etiqueta);
        return boton;
    },

    // Muestra las flechas solo si hay portadas fuera de la vista y desactiva las flechas que ya no pueden avanzar o retroceder
    actualizar(fila) {
        // Ancho total de la fila menos lo que se ve = lo que queda escondido
        const sobrante = fila.rejilla.scrollWidth - fila.rejilla.clientWidth;

        // Uso > 1 y no > 0 porque el navegador a veces redondea medio pixel     
        if (sobrante > 1) {
            fila.controles.classList.remove("d-none");
        } else {
            fila.controles.classList.add("d-none");
        }
        // scrollLeft es lo que ya se ha desplazado: a 0 estamos al principio, a "sobrante" al final
        fila.anterior.disabled = fila.rejilla.scrollLeft <= 0;
        fila.siguiente.disabled = fila.rejilla.scrollLeft >= sobrante - 1;
    },

    // Actualiza todas las filas (cal cambiar el tamaño de la ventana o al buscar)
    actualizarTodos() {
        this.filas.forEach((fila) => this.actualizar(fila));
    },

    // Crea las flechas de cada género y asigna sus eventos (si no estamos en el catálogo no hay ninguno)
    iniciar() {
        document.querySelectorAll(".genero").forEach((genero) => {
            const rejilla = genero.querySelector(".rejilla-libros");
            const titulo = genero.querySelector(".genero-titulo");

            if (!rejilla || !titulo) {
                return;
            }

            const fila = {
                rejilla: rejilla,
                controles: document.createElement("div"),
                anterior: this.crearBoton("<", "Ver libros anteriores"),
                siguiente: this.crearBoton(">", "Ver libros siguientes"),
            };

            // Las flechas van al lado del titulo del genero
            fila.controles.className = "slider-controles";
            fila.controles.appendChild(fila.anterior);
            fila.controles.appendChild(fila.siguiente);
            titulo.appendChild(fila.controles);

            // Cada clic desplaza lo que mide la fila que se ve
            fila.anterior.addEventListener("click", () => {
                rejilla.scrollBy({ left: -rejilla.clientWidth, behavior: "smooth" });
            });

            fila.siguiente.addEventListener("click", () => {
                rejilla.scrollBy({ left: rejilla.clientWidth, behavior: "smooth" });
            });

            // Al desplazar (con flechas, raton o dedo) se actualizan las flechas
            rejilla.addEventListener("scroll", () => this.actualizar(fila));

            this.filas.push(fila);
        });

        // Al cambiar el tamaño de la ventana caben más o menos portadas
        window.addEventListener("resize", () => this.actualizarTodos());
        this.actualizarTodos();
    }
};