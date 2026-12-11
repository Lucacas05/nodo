// Genera las tarjetas de la portada, de la noticia más reciente a la más antigua.
function pintarPagina() {
  let html = "";
  noticiasOrdenadas().forEach(function (noticia) {
    html += crearTarjeta(noticia);
  });
  document.getElementById("lista").innerHTML = html;
}

pintarPagina();
