import { Interfaz } from "./modulos/interfaz.js";
import { Validador } from "./modulos/validaciones.js";
import { iniciarClub } from "./modulos/club.js";
import { Slider } from "./modulos/slider.js";

document.addEventListener("DOMContentLoaded", () => {
    Interfaz.iniciarTema();
    Interfaz.iniciarPestanas();
    Interfaz.iniciarConfirmaciones();
    Validador.iniciarFormularios();
    Slider.iniciar();
    iniciarClub();
});