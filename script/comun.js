// Textos ES/EN asociados a las claves data-t.
const textos = {
  es: {
    inicio: "Inicio",
    explorar: "Explorar",
    indice: "Índice",
    guardados: "Guardados",
    menu: "Menú",
    cerrarMenu: "Cerrar menú",
    pie: "nodo · Tecnología en breve.",
    ultimas: "Últimas noticias",
    ultimasSub: "Tecnología y grandes empresas, en pocos minutos.",
    guardar: "Guardar",
    guardado: "✓ Guardado",
    quitar: "Quitar",
    minLectura: "min de lectura",
    buscarNoticias: "Buscar noticias",
    buscar: "Buscar",
    todas: "Todas",
    limpiarFiltros: "Limpiar filtros",
    resultadosPara: "resultados para",
    resultadoPara: "resultado para",
    resultados: "resultados",
    resultado: "resultado",
    sinResultados: "No encontramos noticias con esos filtros.",
    sinResultadosTexto: "Prueba otro término o elimina los filtros para ampliar la búsqueda.",
    limpiarTodo: "Limpiar búsqueda y filtros",
    coincide: "Coincide en",
    enTitulo: "el título",
    enResumen: "el resumen",
    enTexto: "el texto",
    enEtiquetas: "las etiquetas",
    etiqueta: "Etiqueta",
    volver: "Volver a la lista",
    redaccion: "Redacción Nodo",
    hoy: "Hoy",
    guardarNoticia: "Guardar noticia",
    noticiaGuardada: "✓ Noticia guardada",
    verGuardados: "Ver guardados",
    ajustes: "Ajustes de lectura",
    temaColor: "Tema de color",
    claro: "Claro",
    oscuro: "Oscuro",
    sepia: "Sepia",
    tamano: "Tamaño del texto",
    pequena: "Pequeña",
    mediana: "Mediana",
    grande: "Grande",
    listo: "Listo",
    etiquetas: "Etiquetas",
    relacionadas: "Noticias relacionadas",
    comentarios: "Comentarios",
    unComentario: "comentario",
    variosComentarios: "comentarios",
    nombre: "Nombre (opcional)",
    tuComentario: "Tu comentario",
    publicar: "Publicar",
    borrar: "Borrar",
    anonimo: "Anónimo",
    sinComentarios: "Todavía no hay comentarios.",
    sinComentariosTexto: "Sé la primera persona en comentar esta noticia.",
    comentarioVacio: "Escribe un comentario antes de publicarlo.",
    guardadosSub: "Solo en este navegador.",
    unaGuardada: "noticia guardada",
    variasGuardadas: "noticias guardadas",
    sinGuardados: "Todavía no has guardado ninguna noticia.",
    sinGuardadosTexto: "Pulsa «Guardar» en cualquier noticia para leerla más tarde.",
    verUltimas: "Ver últimas noticias",
    indiceSub: "Todas las noticias ordenadas por categoría y por mes.",
    categoria: "Categoría",
    categorias: "Categorías",
    archivo: "Archivo",
    noEncontrada: "No encontramos esta noticia.",
    hace: "Hace",
    min: "min",
    h: "h",
    dias: "días",
    dia: "día"
  },
  en: {
    inicio: "Home",
    explorar: "Explore",
    indice: "Index",
    guardados: "Saved",
    menu: "Menu",
    cerrarMenu: "Close menu",
    pie: "nodo · Tech in brief.",
    ultimas: "Latest news",
    ultimasSub: "Technology and big companies, in a few minutes.",
    guardar: "Save",
    guardado: "✓ Saved",
    quitar: "Remove",
    minLectura: "min read",
    buscarNoticias: "Search news",
    buscar: "Search",
    todas: "All",
    limpiarFiltros: "Clear filters",
    resultadosPara: "results for",
    resultadoPara: "result for",
    resultados: "results",
    resultado: "result",
    sinResultados: "We couldn't find news with those filters.",
    sinResultadosTexto: "Try another term or remove the filters to widen the search.",
    limpiarTodo: "Clear search and filters",
    coincide: "Matches in",
    enTitulo: "the title",
    enResumen: "the summary",
    enTexto: "the text",
    enEtiquetas: "the tags",
    etiqueta: "Tag",
    volver: "Back to list",
    redaccion: "Nodo newsroom",
    hoy: "Today",
    guardarNoticia: "Save news",
    noticiaGuardada: "✓ News saved",
    verGuardados: "View saved articles",
    ajustes: "Reading settings",
    temaColor: "Colour theme",
    claro: "Light",
    oscuro: "Dark",
    sepia: "Sepia",
    tamano: "Text size",
    pequena: "Small",
    mediana: "Medium",
    grande: "Large",
    listo: "Done",
    etiquetas: "Tags",
    relacionadas: "Related news",
    comentarios: "Comments",
    unComentario: "comment",
    variosComentarios: "comments",
    nombre: "Name (optional)",
    tuComentario: "Your comment",
    publicar: "Post",
    borrar: "Delete",
    anonimo: "Anonymous",
    sinComentarios: "No comments yet.",
    sinComentariosTexto: "Be the first person to comment on this article.",
    comentarioVacio: "Write a comment before posting it.",
    guardadosSub: "Only in this browser.",
    unaGuardada: "saved article",
    variasGuardadas: "saved articles",
    sinGuardados: "You haven't saved any news yet.",
    sinGuardadosTexto: "Press «Save» on any article to read it later.",
    verUltimas: "See latest news",
    indiceSub: "All the news sorted by category and by month.",
    categoria: "Category",
    categorias: "Categories",
    archivo: "Archive",
    noEncontrada: "We couldn't find this article.",
    hace: "",
    min: "min ago",
    h: "h ago",
    dias: "days ago",
    dia: "day ago"
  }
};

// Preferencias guardadas en este navegador.
let idioma = localStorage.getItem("idioma") || "es";
let tema = localStorage.getItem("tema") || "claro";
let tamano = localStorage.getItem("tamano") || "mediana";

// Obtiene un texto de la interfaz en el idioma seleccionado.
function t(clave) {
  return textos[idioma][clave];
}

function traducirPagina() {
  // Traducción del HTML e idioma para lectores de pantalla.
  document.documentElement.lang = idioma;
  document.querySelectorAll("[data-t]").forEach(function (el) {
    el.textContent = t(el.dataset.t);
  });
  document.querySelectorAll("[data-t-placeholder]").forEach(function (el) {
    el.placeholder = t(el.dataset.tPlaceholder);
  });
  document.querySelectorAll(".boton-idioma").forEach(function (boton) {
    boton.classList.toggle("en", idioma == "en");
    boton.setAttribute("aria-label", idioma == "es" ? "Cambiar a inglés" : "Switch to Spanish");
  });
}

function cambiarIdioma() {
  document.querySelectorAll(".boton-idioma").forEach(function (boton) {
    boton.classList.add("animar");
  });
  idioma = idioma == "es" ? "en" : "es";
  localStorage.setItem("idioma", idioma);
  traducirPagina();
  // Actualiza también el contenido dinámico de la página.
  if (typeof pintarPagina == "function") {
    pintarPagina();
  }
}

// Las clases activan las variables de color y tamaño definidas en estilos.css.
function aplicarTema() {
  document.body.classList.remove("tema-claro", "tema-oscuro", "tema-sepia");
  document.body.classList.add("tema-" + tema);
  document.body.classList.remove("letra-pequena", "letra-mediana", "letra-grande");
  document.body.classList.add("letra-" + tamano);
}

// Se almacenan solo los identificadores; el contenido se obtiene de datos.js.
function leerGuardados() {
  return JSON.parse(localStorage.getItem("guardados") || "[]");
}

function estaGuardada(id) {
  return leerGuardados().includes(id);
}

// Alterna entre guardar y quitar la noticia y conserva el cambio en el navegador.
function cambiarGuardado(id) {
  let lista = leerGuardados();
  if (lista.includes(id)) {
    lista = lista.filter(function (otro) { return otro != id; });
  } else {
    lista.push(id);
  }
  localStorage.setItem("guardados", JSON.stringify(lista));
}

function buscarNoticia(id) {
  return noticias.find(function (n) { return n.id == id; });
}

function noticiasOrdenadas() {
  // Ordena sin modificar los datos originales.
  return noticias.slice().sort(function (a, b) {
    return new Date(b.fecha) - new Date(a.fecha);
  });
}

// Estimación a 200 palabras por minuto en el idioma activo, con un mínimo de un minuto.
function minutosLectura(noticia) {
  const palabras = noticia[idioma].texto.join(" ").split(/\s+/).length;
  return Math.max(1, Math.ceil(palabras / 200));
}

// Muestra el tiempo transcurrido; a partir de una semana muestra la fecha.
function haceCuanto(fecha) {
  const minutos = Math.floor((new Date() - new Date(fecha)) / 60000);
  const antes = idioma == "es" ? t("hace") + " " : "";
  if (minutos < 1) return antes + "1 " + t("min");
  if (minutos < 60) return antes + minutos + " " + t("min");
  const horas = Math.floor(minutos / 60);
  if (horas < 24) return antes + horas + " " + t("h");
  const dias = Math.floor(horas / 24);
  if (dias == 1) return antes + "1 " + t("dia");
  if (dias < 7) return antes + dias + " " + t("dias");
  return new Date(fecha).toLocaleDateString(idioma, { day: "numeric", month: "short", year: "numeric" });
}

// Obtiene el nombre visible de la categoría en el idioma activo.
function nombreCategoria(clave) {
  return categorias[clave][idioma];
}

// Obtiene el nombre visible de la etiqueta en el idioma activo.
function nombreEtiqueta(clave) {
  return etiquetas[clave][idioma];
}

// Escapa el texto escrito por la persona antes de insertarlo en el HTML.
function escapar(texto) {
  return String(texto)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

// Genera el botón con el texto y el aspecto correspondientes al estado de guardado.
function botonGuardar(id) {
  if (estaGuardada(id)) {
    return '<button class="boton boton-guardar activo" data-id="' + id + '">' + t("guardado") + "</button>";
  }
  return '<button class="boton boton-guardar" data-id="' + id + '">' + t("guardar") + "</button>";
}

// Plantilla común: Explorar aporta el resaltado y Guardados cambia el botón por «Quitar».
function crearTarjeta(noticia, opciones) {
  opciones = opciones || {};
  const titulo = opciones.titulo || noticia[idioma].titulo;
  const resumen = opciones.resumen || noticia[idioma].resumen;
  const extra = opciones.extra || "";
  let boton = botonGuardar(noticia.id);
  if (opciones.quitar) {
    boton = '<button class="boton boton-guardar" data-id="' + noticia.id + '">' + t("quitar") + "</button>";
  }

  return `
    <article class="tarjeta">
      <p class="antetitulo">${nombreCategoria(noticia.categoria)} · ${noticia.empresa} · ${haceCuanto(noticia.fecha)}</p>
      <h2 class="tarjeta-titulo"><a href="noticia.html?id=${noticia.id}">${titulo}</a></h2>
      <p class="tarjeta-resumen">${resumen}</p>
      ${extra}
      <div class="tarjeta-pie">
        <span class="lectura">${minutosLectura(noticia)} ${t("minLectura")}</span>
        ${boton}
      </div>
    </article>`;
}

// Gestiona también los clics en botones generados dinámicamente.
document.addEventListener("click", function (e) {
  if (e.target.classList.contains("boton-guardar")) {
    cambiarGuardado(e.target.dataset.id);
    if (typeof pintarPagina == "function") {
      pintarPagina();
    }
  }
  if (e.target.classList.contains("boton-idioma")) {
    cambiarIdioma();
  }
  if (e.target.id == "abrir-menu") {
    document.body.classList.add("menu-abierto");
  }
  if (e.target.id == "cerrar-menu") {
    document.body.classList.remove("menu-abierto");
  }
});

aplicarTema();
traducirPagina();
