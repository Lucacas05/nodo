// Muestra las noticias guardadas y su contador, o una ayuda si la lista está vacía.
function pintarPagina() {
  // Filtra las guardadas en orden cronológico.
  const guardados = noticiasOrdenadas().filter(function (noticia) {
    return estaGuardada(noticia.id);
  });

  const contador = document.getElementById("contador");
  const lista = document.getElementById("lista");

  if (guardados.length == 0) {
    contador.textContent = "";
    lista.innerHTML = `
      <div class="vacio">
        <p>${t("sinGuardados")}</p>
        <p>${t("sinGuardadosTexto")}</p>
        <a class="boton" href="index.html">${t("verUltimas")}</a>
      </div>`;
    return;
  }

  if (guardados.length == 1) {
    contador.textContent = "1 " + t("unaGuardada");
  } else {
    contador.textContent = guardados.length + " " + t("variasGuardadas");
  }

  let html = "";
  guardados.forEach(function (noticia) {
    html += crearTarjeta(noticia, { quitar: true });
  });
  lista.innerHTML = html;
}

pintarPagina();
