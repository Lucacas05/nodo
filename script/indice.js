// Genera una entrada del índice con el título enlazado y la fecha abreviada.
function enlaceNoticia(noticia) {
  const fecha = new Date(noticia.fecha).toLocaleDateString(idioma, { day: "numeric", month: "short" });
  return `<li><a href="noticia.html?id=${noticia.id}">${noticia[idioma].titulo}</a><span>${fecha}</span></li>`;
}

// Construye el índice por categorías y el archivo por meses a partir de las noticias.
function pintarPagina() {
  const lista = noticiasOrdenadas();

  let html = "";
  for (const clave in categorias) {
    const deEsta = lista.filter(function (n) { return n.categoria == clave; });
    html += `<div class="grupo"><h3>${nombreCategoria(clave)} (${deEsta.length})</h3><ul>`;
    deEsta.forEach(function (noticia) {
      html += enlaceNoticia(noticia);
    });
    html += "</ul></div>";
  }
  document.getElementById("por-categoria").innerHTML = html;

  html = "";
  let mesAnterior = "";
  // Nuevo grupo al cambiar de mes o año.
  lista.forEach(function (noticia) {
    let mes = new Date(noticia.fecha).toLocaleDateString(idioma, { month: "long", year: "numeric" });
    mes = mes.charAt(0).toUpperCase() + mes.slice(1);
    if (mes != mesAnterior) {
      if (mesAnterior != "") {
        html += "</ul></div>";
      }
      html += `<div class="grupo"><h3>${mes}</h3><ul>`;
      mesAnterior = mes;
    }
    html += enlaceNoticia(noticia);
  });
  html += "</ul></div>";
  document.getElementById("por-mes").innerHTML = html;
}

pintarPagina();
