// Búsqueda y filtros iniciales desde la URL.
const parametros = new URLSearchParams(location.search);
let busqueda = parametros.get("q") || "";
let categoria = parametros.get("cat") || "todas";
let etiqueta = parametros.get("etiqueta") || "";

const campo = document.getElementById("busqueda");
campo.value = busqueda;

// Prepara el texto para buscar sin distinguir mayúsculas ni tildes.
function normalizar(texto) {
  // Separa las tildes y las elimina.
  return texto.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "");
}

// Comprueba si el carácter forma parte de una palabra para delimitar las coincidencias.
function esLetra(caracter) {
  return /[a-z0-9ñ]/.test(caracter);
}

// busca el termino al principio de una palabra, asi "ia" no coincide con "noticias"
function buscarEn(texto, termino, desde) {
  let i = texto.indexOf(termino, desde);
  while (i != -1 && i > 0 && esLetra(texto[i - 1])) {
    i = texto.indexOf(termino, i + 1);
  }
  return i;
}

// Indica si el texto contiene una coincidencia válida para el buscador.
function coincide(texto, termino) {
  return buscarEn(normalizar(texto), normalizar(termino), 0) != -1;
}

// Envuelve las coincidencias en <mark> para destacarlas en el título y el resumen.
function resaltar(texto, termino) {
  if (termino == "") return texto;
  const textoNormal = normalizar(texto);
  const buscado = normalizar(termino);
  let resultado = "";
  let ultimo = 0;
  let i = buscarEn(textoNormal, buscado, 0);
  while (i != -1) {
    // Conserva la escritura original al resaltar.
    resultado += texto.slice(ultimo, i) + "<mark>" + texto.slice(i, i + buscado.length) + "</mark>";
    ultimo = i + buscado.length;
    i = buscarEn(textoNormal, buscado, ultimo);
  }
  return resultado + texto.slice(ultimo);
}

// Sirve tanto para filtrar como para explicar en qué campos coincide el resultado.
function dondeCoincide(noticia) {
  const datos = noticia[idioma];
  const nombres = noticia.etiquetas.map(nombreEtiqueta).join(" ");
  const sitios = [];
  if (coincide(datos.titulo, busqueda)) sitios.push(t("enTitulo"));
  if (coincide(datos.resumen, busqueda)) sitios.push(t("enResumen"));
  if (coincide(datos.texto.join(" "), busqueda)) sitios.push(t("enTexto"));
  if (coincide(nombres, busqueda)) sitios.push(t("enEtiquetas"));
  return sitios;
}

// Refleja la búsqueda y los filtros activos en un enlace que se puede compartir.
function actualizarUrl() {
  const nuevos = new URLSearchParams();
  if (busqueda) nuevos.set("q", busqueda);
  if (categoria != "todas") nuevos.set("cat", categoria);
  if (etiqueta) nuevos.set("etiqueta", etiqueta);
  const texto = nuevos.toString();
  // Cambia la URL sin recargar ni ampliar el historial.
  history.replaceState(null, "", texto ? "?" + texto : "explorar.html");
}

// Genera los botones de categorías, etiquetas y filtros activos de Explorar.
function pintarFiltros() {
  // «Todas» permite quitar el filtro de categoría.
  let html = `<button class="chip ${categoria == "todas" ? "activo" : ""}" data-categoria="todas" aria-pressed="${categoria == "todas"}">${t("todas")}</button>`;
  for (const clave in categorias) {
    const activa = categoria == clave;
    html += `<button class="chip ${activa ? "activo" : ""}" data-categoria="${clave}" aria-pressed="${activa}">${nombreCategoria(clave)}</button>`;
  }
  document.getElementById("categorias").innerHTML = html;

  // Etiquetas disponibles para filtrar.
  html = "";
  for (const clave in etiquetas) {
    const activa = etiqueta == clave;
    html += `<button class="chip ${activa ? "activo" : ""}" data-etiqueta="${clave}" aria-pressed="${activa}">${nombreEtiqueta(clave)}</button>`;
  }
  document.getElementById("etiquetas").innerHTML = html;

  // Distingue categorías y etiquetas activas.
  html = "";
  if (categoria != "todas") {
    html += `<button class="chip activo" id="quitar-categoria">${t("categoria")}: ${nombreCategoria(categoria)} · ${t("quitar").toLowerCase()}</button>`;
  }
  if (etiqueta) {
    html += `<button class="chip activo" id="quitar-etiqueta">${t("etiqueta")}: ${nombreEtiqueta(etiqueta)} · ${t("quitar").toLowerCase()}</button>`;
  }
  if (etiqueta || busqueda || categoria != "todas") {
    html += `<button class="enlace" id="limpiar">${t("limpiarFiltros")}</button>`;
  }
  document.getElementById("filtros-activos").innerHTML = html;
}

// Aplica los filtros y actualiza el contador y las tarjetas de resultados.
function pintarPagina() {
  pintarFiltros();
  actualizarUrl();

  // Debe cumplir todos los filtros activos.
  const resultados = noticiasOrdenadas().filter(function (noticia) {
    if (categoria != "todas" && noticia.categoria != categoria) return false;
    if (etiqueta && !noticia.etiquetas.includes(etiqueta)) return false;
    if (busqueda && dondeCoincide(noticia).length == 0) return false;
    return true;
  });

  let contador = resultados.length + " " + (resultados.length == 1 ? t("resultado") : t("resultados"));
  if (busqueda) {
    contador = resultados.length + " " + (resultados.length == 1 ? t("resultadoPara") : t("resultadosPara")) + ' "' + busqueda + '"';
  }
  document.getElementById("contador").textContent = contador;

  const caja = document.getElementById("resultados");

  if (resultados.length == 0) {
    caja.innerHTML = `
      <div class="sin-resultados">
        <h2>${t("sinResultados")}</h2>
        <p>${t("sinResultadosTexto")}</p>
        <button class="boton boton-negro" id="limpiar-todo">${t("limpiarTodo")}</button>
      </div>`;
    return;
  }

  let html = "";
  resultados.forEach(function (noticia) {
    let extra = '<div class="tarjeta-etiquetas">';
    noticia.etiquetas.forEach(function (clave) {
      extra += `<button class="etiqueta" data-etiqueta="${clave}">${nombreEtiqueta(clave)}</button>`;
    });
    extra += "</div>";
    if (busqueda) {
      extra = `<p class="coincide">${t("coincide")} ${dondeCoincide(noticia).join(", ")}</p>` + extra;
    }
    html += crearTarjeta(noticia, {
      titulo: resaltar(noticia[idioma].titulo, busqueda),
      resumen: resaltar(noticia[idioma].resumen, busqueda),
      extra: extra
    });
  });
  caja.innerHTML = html;
}

// Borra la búsqueda y todos los filtros para volver a mostrar las noticias.
function limpiar() {
  busqueda = "";
  categoria = "todas";
  etiqueta = "";
  campo.value = "";
  pintarPagina();
}

document.getElementById("formulario").addEventListener("submit", function (e) {
  e.preventDefault();
  busqueda = campo.value.trim();
  pintarPagina();
});

document.addEventListener("click", function (e) {
  if (e.target.dataset.categoria) {
    categoria = e.target.dataset.categoria;
    pintarPagina();
  }
  if (e.target.dataset.etiqueta) {
    // pulsar de nuevo la etiqueta activa la quita
    etiqueta = e.target.dataset.etiqueta == etiqueta ? "" : e.target.dataset.etiqueta;
    pintarPagina();
  }
  if (e.target.id == "quitar-etiqueta") {
    etiqueta = "";
    pintarPagina();
  }
  if (e.target.id == "quitar-categoria") {
    categoria = "todas";
    pintarPagina();
  }
  if (e.target.id == "limpiar" || e.target.id == "limpiar-todo") {
    limpiar();
  }
});

pintarPagina();
