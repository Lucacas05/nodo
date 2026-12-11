// Noticia seleccionada por el id de la URL.
const id = new URLSearchParams(location.search).get("id");
const noticia = buscarNoticia(id);
let ajustesAbiertos = false;

// Muestra «Hoy» o la fecha completa de publicación en el idioma activo.
function fechaNoticia() {
  const fecha = new Date(noticia.fecha);
  if (fecha.toDateString() == new Date().toDateString()) {
    return t("hoy");
  }
  return fecha.toLocaleDateString(idioma, { day: "numeric", month: "long", year: "numeric" });
}

// Suma un punto por categoría y por etiqueta compartida; devuelve las tres más afines.
function relacionadas() {
  return noticias
    .filter(function (otra) { return otra.id != noticia.id; })
    .map(function (otra) {
      let puntos = 0;
      if (otra.categoria == noticia.categoria) puntos++;
      otra.etiquetas.forEach(function (e) {
        if (noticia.etiquetas.includes(e)) puntos++;
      });
      return { noticia: otra, puntos: puntos };
    })
    .filter(function (r) { return r.puntos > 0; })
    .sort(function (a, b) { return b.puntos - a.puntos; })
    .slice(0, 3);
}

// Genera una opción de tema o tamaño e indica si está seleccionada, también con ARIA.
function botonAjuste(tipo, valor) {
  const elegido = tipo == "tema" ? tema : tamano;
  const activo = elegido == valor;
  return `<button class="chip ${activo ? "activo" : ""}" data-${tipo}="${valor}" aria-pressed="${activo}">${t(valor)}</button>`;
}

// Genera la noticia, sus controles y las relacionadas, o un aviso si el id no existe.
function pintarPagina() {
  const caja = document.getElementById("noticia");

  if (!noticia) {
    caja.innerHTML = `<h1>${t("noEncontrada")}</h1><a class="boton" href="index.html">${t("verUltimas")}</a>`;
    return;
  }

  const datos = noticia[idioma];
  document.title = "nodo · " + datos.titulo;
  const guardada = estaGuardada(noticia.id);

  let html = `
    <a class="volver" href="index.html" id="volver">${t("volver")}</a>
    <p class="antetitulo">${nombreCategoria(noticia.categoria)} · ${noticia.empresa}</p>
    <h1 class="noticia-titulo">${datos.titulo}</h1>
    <p class="entradilla">${datos.entradilla}</p>
    <p class="meta">${t("redaccion")} · ${fechaNoticia()} · ${minutosLectura(noticia)} ${t("minLectura")}</p>
    <div class="acciones">
      <button class="boton boton-guardar ${guardada ? "activo" : ""}" data-id="${noticia.id}">${guardada ? t("noticiaGuardada") : t("guardarNoticia")}</button>
      ${guardada ? `<a class="enlace-guardados" href="guardados.html">${t("verGuardados")} →</a>` : ""}
      <button class="boton" id="boton-ajustes" aria-expanded="${ajustesAbiertos}">${t("ajustes")}</button>
    </div>`;

  if (ajustesAbiertos) {
    html += `
      <div class="ajustes">
        <h2>${t("ajustes")}</h2>
        <p>${t("temaColor")}</p>
        <div class="chips">${botonAjuste("tema", "claro")}${botonAjuste("tema", "oscuro")}${botonAjuste("tema", "sepia")}</div>
        <p>${t("tamano")}</p>
        <div class="chips">${botonAjuste("tamano", "pequena")}${botonAjuste("tamano", "mediana")}${botonAjuste("tamano", "grande")}</div>
        <button class="boton boton-negro" id="listo">${t("listo")}</button>
      </div>`;
  }

  html += '<div class="texto">';
  datos.texto.forEach(function (parrafo) {
    html += "<p>" + parrafo + "</p>";
  });
  html += "</div>";

  html += `<div class="noticia-etiquetas"><span>${t("etiquetas")}:</span>`;
  noticia.etiquetas.forEach(function (clave) {
    html += `<a class="etiqueta" href="explorar.html?etiqueta=${clave}">${nombreEtiqueta(clave)}</a>`;
  });
  html += "</div>";

  const otras = relacionadas();
  if (otras.length > 0) {
    html += `<section class="relacionadas"><h2>${t("relacionadas")}</h2>`;
    otras.forEach(function (r) {
      html += crearTarjeta(r.noticia);
    });
    html += "</section>";
  }

  caja.innerHTML = html;
}

// Actualiza la barra superior según el porcentaje de desplazamiento de la página.
function moverProgreso() {
  const total = document.documentElement.scrollHeight - window.innerHeight;
  // Sin desplazamiento, el progreso es del 100 %.
  let porcentaje = 100;
  if (total > 0) {
    porcentaje = (window.scrollY / total) * 100;
  }
  // Actualiza el ancho del relleno.
  document.getElementById("progreso").style.setProperty("--progreso", porcentaje + "%");
}

document.addEventListener("click", function (e) {
  if (e.target.id == "boton-ajustes") {
    ajustesAbiertos = !ajustesAbiertos;
    pintarPagina();
  }
  if (e.target.id == "listo") {
    ajustesAbiertos = false;
    pintarPagina();
  }
  if (e.target.dataset.tema) {
    tema = e.target.dataset.tema;
    localStorage.setItem("tema", tema);
    aplicarTema();
    pintarPagina();
  }
  if (e.target.dataset.tamano) {
    tamano = e.target.dataset.tamano;
    localStorage.setItem("tamano", tamano);
    aplicarTema();
    pintarPagina();
  }
  if (e.target.id == "volver" && history.length > 1) {
    // Usa el historial si hay una página anterior.
    e.preventDefault();
    history.back();
  }
});

window.addEventListener("scroll", moverProgreso);
window.addEventListener("resize", moverProgreso);

pintarPagina();
moverProgreso();
