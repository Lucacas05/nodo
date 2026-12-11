// Memoria del caso práctico de Interfaces de Usuario: nodo.
// Compilar desde esta carpeta con: typst compile memoria.typ

#import "plantilla.typ": conf, azuluc3m

#show: conf.with(
  degree: "Grado en Ingeniería Informática",
  subject: "Interfaces de Usuario",
  year: (26, 27),
  project: "Caso práctico",
  title: "nodo: revista digital de noticias breves",
  group: 13,
  bibliography-content: bibliography("bibliografia.bib", title: "Bibliografía"),
  appendixes: include "apendices.typ",
  authors: (
    (name: "Luis", surname: "Fernández Fernández", nia: "100568226"),
    (name: "Pablo", surname: "Rumynin Luchok", nia: "100550213"),
    (name: "Sergio", surname: "Sánchez-Pascuala Martín", nia: "100550812"),
    (name: "Lucas", surname: "Sotomayor Barrios", nia: "100538813"),
  ),
  toc: true,
  logo: "new",
  language: "es",
  date: datetime(year: 2026, month: 12, day: 11),
)

#set table(
  stroke: none,
  fill: (x, y) => if calc.even(y) == false { azuluc3m.transparentize(85%) },
  inset: (x: 0.8em, y: 0.5em),
  gutter: 0.2em,
  row-gutter: 0em,
  column-gutter: 0em,
)
#show table.cell.where(y: 0): set text(weight: "bold")
#show table: set text(size: 10pt)
#show table: set par(justify: false)
#show raw.where(block: true): set text(size: 8.5pt)
#show raw.where(block: true): block.with(
  fill: luma(245),
  inset: 8pt,
  radius: 3pt,
  width: 100%,
)

// Marca los datos que aún hay que completar antes de entregar.
#let pendiente(cuerpo) = highlight(fill: rgb("#ffd7d7"), extent: 1pt)[*Pendiente:* #cuerpo]

// Captura del prototipo con un borde fino.
#let marco(ruta) = box(stroke: 0.5pt + luma(180), image(ruta, width: 100%))


= Introducción

Este documento recoge el proceso de diseño y la implementación de *nodo*, una revista digital de noticias breves sobre tecnología y grandes empresas tecnológicas. El caso práctico pide diseñar una plataforma web de publicaciones que combine la maquetación de una revista digital con funcionalidades interactivas de personalización de la lectura, marcadores y comentarios, y que funcione en escritorio, tablet y móvil.

El objetivo de nodo es que cualquier persona pueda leer una noticia de tecnología en pocos minutos, con comodidad y sin ruido: titular claro, resumen corto, tiempo de lectura y nada de publicidad intrusiva. Sobre esa idea se han construido los requisitos obligatorios del enunciado (tres temas de color, tamaño de letra, barra de progreso, tiempo de lectura, guardados, filtro por etiquetas, índice automático y buscador con resaltado) y algunas funciones propias, como el cambio de idioma entre español e inglés, las noticias relacionadas o los comentarios de los lectores. Los comentarios, también citados en el enunciado, se han implementado como locales: cada lector los escribe, lee y borra en su propio navegador, sin servidor ni cuentas, como se justifica en @sugerencias.

Para llegar al diseño se ha seguido una metodología centrada en el usuario, cuyas fases dan estructura a esta memoria:

+ *Análisis* de tres sitios web similares con los patrones de Van Duyne @vanduyne y las heurísticas de Nielsen @nielsen (@analisis).
+ *Personas*: dos perfiles propios y el perfil de Siobhán que proporciona el enunciado (@personas).
+ *Objetivo, funcionalidades y escenarios* de uso (@objetivo).
+ *Diagramas* de estructura y de navegación (@estructura).
+ *Boceto* en Figma y su relación con las personas (@boceto).
+ *Implementación* del prototipo, con los patrones y heurísticas aplicados (@implementacion).
+ *Informe de accesibilidad* (@accesibilidad) y *evaluación de usabilidad* con el cuestionario SUS @brooke (@usabilidad).

La memoria termina con las conclusiones (@conclusiones). En los apéndices se incluyen las fichas completas de las personas y el cuestionario SUS utilizado.

= Análisis de sitios similares <analisis>

Se han analizado tres publicaciones digitales sobre tecnología y ciencia que representan enfoques distintos: un medio generalista de tecnología con mucho volumen (_The Verge_), una revista de divulgación con un diseño muy sobrio (_Quanta Magazine_) y una revista técnica con un archivo enorme y comunidad (_Smashing Magazine_). En cada una se han identificado los patrones de Van Duyne más visibles y las heurísticas de Nielsen que cumplen o incumplen.

#figure(
  image("img/analisis/the-verge.jpg", width: 100%),
  caption: [Portada de _The Verge_ (#link("https://www.theverge.com")[theverge.com]).],
) <fig-verge>

== The Verge

_The Verge_ es un medio de actualidad tecnológica con muchas secciones y marcas. Su portada mezcla una noticia destacada a gran tamaño con una columna de titulares (@fig-verge).

/ Patrones: *B1* _Multiple ways to navigate_ (secciones, marcas y buscador en la cabecera), *C1* _Homepage portal_, *B3/B8* páginas de categoría, *E1* identidad de marca muy marcada, *I1/I2* rejilla con el contenido principal sobre el pliegue, *K2* barra de navegación.
/ Heurísticas: cumple *visibilidad del estado* (sección activa marcada), *consistencia* (misma cabecera en todo el sitio) y *flexibilidad y eficiencia* (heurística 7: tema claro/oscuro y tamaño de letra). Falla en *diseño minimalista*: la publicidad y los módulos promocionales compiten con la noticia.

*Conclusiones.* Lo mejor de _The Verge_ es la navegación múltiple por secciones y marcas y que deja al lector cambiar el tema y el tamaño de letra. En contra, está sobrecargada de publicidad, la sección de guardados es poco visible y no ofrece tiempo de lectura ni tabla de contenidos.

== Quanta Magazine

_Quanta Magazine_ es una revista de divulgación científica. Su portada da mucho espacio a la imagen y al titular, con un listado de lectura limpio (@fig-quanta).

#figure(
  image("img/analisis/quanta.jpg", width: 55%),
  caption: [Portada de _Quanta Magazine_ (#link("https://www.quantamagazine.org")[quantamagazine.org]).],
) <fig-quanta>

/ Patrones: *D4* lista de lectura, *B8* páginas de categoría, *C1* _Homepage portal_, *E1* identidad de marca, *I1/I2* rejilla y *K2* barra de navegación.
/ Heurísticas: es el mejor ejemplo de *diseño estético y minimalista* (heurística 8: casi sin publicidad) y de *lenguaje del mundo real* (etiquetas temáticas claras). Es débil en *flexibilidad*: no permite adaptar la lectura.

*Conclusiones.* _Quanta_ demuestra que una revista puede ser sobria, sin publicidad intrusiva, con una lista de lectura y etiquetas temáticas. Sin embargo, carece de modo oscuro o de lectura, de ajuste del tamaño de fuente, de tiempo estimado de lectura y de tabla de contenidos.

== Smashing Magazine

_Smashing Magazine_ es una revista técnica sobre diseño y desarrollo web, con un archivo muy amplio organizado por etiquetas (@fig-smashing).

#figure(
  image("img/analisis/smashing.jpg", width: 100%),
  caption: [Portada de _Smashing Magazine_ (#link("https://www.smashingmagazine.com")[smashingmagazine.com]).],
) <fig-smashing>

/ Patrones: *J1/J2* buscador con filtros, *B4* organización por tareas, *D5* comentarios de la comunidad, *B8* categorías y etiquetas, *C1*, *E1*, *I1/I2* y *K2*.
/ Heurísticas: cumple *visibilidad del estado* (tiempo de lectura en cada artículo) y *reconocer antes que recordar* (etiquetas siempre visibles). Incumple *diseño minimalista*: menús muy densos y muchos anuncios.

*Conclusiones.* De _Smashing_ destacan el cálculo del tiempo de lectura, su sistema avanzado de etiquetas, el buscador con filtros y la comunidad en los comentarios. En contra, la arquitectura de menús es muy densa, hay exceso de anuncios y falta un modo de lectura y un indicador de progreso.

== Comparativa y decisiones para nodo

Los tres sitios comparten una portada tipo portal (*C1*), páginas de categoría (*B3/B8*), una identidad de marca reconocible (*E1*), rejilla con lo importante sobre el pliegue (*I1/I2*) y barra de navegación (*K2*). En heurísticas, los tres cuidan la visibilidad del estado, el lenguaje del mundo real, la consistencia y el reconocimiento frente al recuerdo. La @tab-comparativa resume qué se ha tomado de cada uno y qué se ha añadido porque ninguno lo resolvía bien.

#figure(
  table(
    columns: (1fr, 1.4fr, 1.4fr),
    table.header[Sitio][Qué tomamos][Qué evitamos],
    [The Verge], [Tema de color y tamaño de letra], [Publicidad, guardados escondidos],
    [Quanta Magazine], [Diseño sobrio sin publicidad, etiquetas temáticas], [Ausencia de ajustes de lectura],
    [Smashing Magazine], [Tiempo de lectura, etiquetas y buscador con filtros (J1/J2)], [Menús densos y exceso de anuncios],
    [_Lo que faltaba_], [Índice, barra de progreso y guardados visibles], [],
  ),
  caption: [Decisiones de diseño tomadas a partir del análisis.],
) <tab-comparativa>

= Personas <personas>

Se han definido tres perfiles de usuario: Elena y Marcos son propios del grupo y Siobhán es la persona que proporciona el enunciado. Cada perfil incluye foto, nombre, personalidad, experiencia tecnológica, plataformas, objetivos, frustraciones y una cita personal. Las fichas completas, tal como se diseñaron, están en el #link(<ap-fichas>)[Apéndice A].

#let persona(foto, nombre, datos, filas) = block(breakable: false, width: 100%)[
  #grid(
    columns: (3.2cm, 1fr),
    gutter: 1em,
    align: horizon,
    box(clip: true, radius: 50%, image(foto, width: 3.2cm)),
    [
      #text(size: 15pt, weight: "bold", fill: azuluc3m, nombre) \
      #text(size: 10pt, datos)
    ],
  )
  #v(0.4em)
  #show table.cell.where(y: 0): set text(weight: "regular")
  #table(
    columns: (3.6cm, 1fr),
    fill: (x, y) => if calc.even(y) { azuluc3m.transparentize(88%) },
    ..filas.flatten()
  )
]

== Elena Martín

#persona(
  "img/personas/elena.jpg",
  "Elena Martín",
  [29 años · Analista de datos · Madrid \ Español nativo, inglés avanzado \ _Lectora habitual_],
  (
    ([*Bio*], [Lectora habitual que prioriza la comodidad y la continuidad. Busca leer artículos de ciencia y tecnología con calma, tanto en sus desplazamientos como en casa.]),
    ([*Personalidad*], [Curiosa, organizada y paciente cuando un tema le interesa; se frustra con las interrupciones y las interfaces recargadas.]),
    ([*Experiencia tecnológica*], [Alta. Usa aplicaciones web a diario y entiende con facilidad filtros, etiquetas y marcadores. No quiere invertir tiempo configurando cada herramienta.]),
    ([*Plataformas*], [Móvil durante los desplazamientos; portátil por la noche y los fines de semana.]),
    ([*Objetivos*], [Guardar lecturas para retomarlas; ajustar el tamaño de letra y el tema para leer cómodamente por la noche; encontrar artículos relacionados con sus intereses.]),
    ([*Frustraciones*], [Anuncios intrusivos, letra demasiado pequeña, perder el punto en el que dejó una lectura, no localizar fácilmente lo guardado.]),
    ([*Cita*], [_“Guardo más artículos de los que puedo leer; al menos quiero poder retomarlos donde los dejé.”_]),
  ),
)

== Siobhán Doyle

#persona(
  "img/personas/siobhan.jpg",
  "Siobhán Doyle",
  [30 años · Creadora de contenido · Dublín, Irlanda \ Inglés nativo, español intermedio \ Deuteranopia (daltonismo rojo-verde)],
  (
    ([*Bio*], [Perfil de accesibilidad especificado en el enunciado. Necesita navegar sin depender únicamente de las diferencias entre rojo y verde.]),
    ([*Personalidad*], [Amigable, curiosa y perfeccionista con los pequeños detalles.]),
    ([*Experiencia tecnológica*], [Nativa digital; domina las herramientas web, pero puede tener problemas con las que están mal diseñadas.]),
    ([*Plataformas*], [Portátil en casa y cuando edita vídeos; móvil en el día a día.]),
    ([*Objetivos*], [Navegar de forma fluida e intuitiva por webs con consistencia visual sin sufrir fatiga visual; leer cómoda en inglés o en español.]),
    ([*Frustraciones*], [Estados que solo se distinguen por rojo y verde; poco contraste; controles poco reconocibles.]),
    ([*Cita*], [_“Crear contenido me encanta, pero navegar por webs mal diseñadas me genera una fatiga visual enorme.”_]),
  ),
)

== Marcos Ruiz

#persona(
  "img/personas/marcos.jpg",
  "Marcos Ruiz",
  [42 años · Profesor de secundaria · Valencia \ Español nativo, inglés intermedio \ _Lector ocasional_],
  (
    ([*Bio*], [Profesor de secundaria y aficionado a la divulgación científica. Necesita encontrar información con rapidez y localizar fuentes fiables para preparar sus clases.]),
    ([*Personalidad*], [Práctico, curioso y poco paciente con los pasos innecesarios; valora la claridad y la confianza de las fuentes.]),
    ([*Experiencia tecnológica*], [Media. Maneja con soltura el correo, las búsquedas y las webs habituales, pero no suele explorar ajustes avanzados.]),
    ([*Plataformas*], [Móvil para consultas rápidas; portátil en casa y en el trabajo.]),
    ([*Objetivos*], [Encontrar rápidamente un tema concreto; localizar artículos fiables para sus clases; compartir lecturas interesantes.]),
    ([*Frustraciones*], [Buscadores escondidos; navegación con demasiadas opciones; resultados que no explican por qué coinciden con la búsqueda.]),
    ([*Cita*], [_“Si sé lo que busco, quiero encontrarlo sin tener que recorrer toda la página.”_]),
  ),
)

= Objetivo, funcionalidades y escenarios <objetivo>

== Objetivo del proyecto

#align(center, block(
  width: 90%,
  inset: 1em,
  stroke: (left: 3pt + azuluc3m),
  fill: azuluc3m.transparentize(92%),
  align(left)[_Que cualquier persona pueda leer una noticia de tecnología en pocos minutos, con comodidad y sin ruido, desde el móvil o el ordenador._],
))

El público son personas interesadas en la actualidad tecnológica que buscan una lectura rápida, sencilla y accesible, en el móvil durante los trayectos y en el portátil en casa. La lectura se organiza en una sola columna: titular, resumen y tiempo de lectura, sin anuncios. Como límite consciente del alcance, los artículos guardados, las preferencias y los comentarios de los lectores se conservan en el navegador del usuario, sin cuentas ni servidor: los comentarios son locales, de modo que cada lector escribe, lee y borra los suyos en su propio dispositivo (@sugerencias).

== Funcionalidades

La @tab-funcionalidades enumera las funcionalidades ordenadas por prioridad. Las dos primeras son la base de cualquier revista (portada y lectura); las siguientes incluyen todos los requisitos del enunciado y las añadidas por el grupo a partir de las personas.

#figure(
  table(
    columns: (auto, 1.3fr, 2fr, 1fr),
    table.header[\#][Funcionalidad][Descripción][Persona],
    [1], [Portada de últimas noticias], [Lista cronológica con antetítulo, titular, resumen, tiempo de lectura y botón Guardar.], [Elena],
    [2], [Lectura de noticia], [Plantilla única de noticia en una columna, con entradilla, metadatos y etiquetas.], [Todas],
    [3], [Guardados], [Botón Guardar en tarjetas y noticia; sección propia para abrir y quitar las guardadas.], [Elena],
    [4], [Búsqueda con resaltado], [Busca en título, resumen, texto y etiquetas; resalta las coincidencias y explica dónde coincide.], [Marcos],
    [5], [Categorías y filtro por etiquetas], [Filtros por categoría y por etiqueta, que se pueden combinar con la búsqueda y quitar en un clic.], [Marcos],
    [6], [Tema claro, oscuro y sepia], [Cambia los colores de toda la web; se recuerda entre visitas.], [Elena, Siobhán],
    [7], [Tamaño de letra], [Pequeña, mediana y grande, aplicado al texto de las noticias.], [Elena, Siobhán],
    [8], [Barra de progreso], [Barra fija en la parte superior que se llena al desplazarse por la noticia.], [Elena],
    [9], [Tiempo de lectura], [Calculado a partir del número de palabras, a 200 palabras por minuto.], [Elena],
    [10], [Índice automático], [Índice generado con enlaces a cada noticia, por categorías y por meses (archivo).], [Marcos],
    [11], [Idioma ES / EN], [Cambia la interfaz y el contenido de la noticia entre español e inglés.], [Siobhán],
    [12], [Noticias relacionadas], [Al final de cada noticia, hasta tres noticias con la misma categoría o etiquetas.], [Elena, Marcos],
    [13], [Comentarios locales], [Comentarios al final de cada noticia, con nombre opcional, guardados en el navegador y borrables por quien los escribe.], [Todas],
  ),
  caption: [Funcionalidades de nodo ordenadas por prioridad.],
) <tab-funcionalidades>

== Escenarios de usuario

El enunciado pide dos escenarios; se han elaborado tres, uno por persona, porque cada uno pone a prueba una parte distinta del sitio.

=== Elena, en el trayecto

Elena descubre en el móvil, camino del trabajo, un artículo largo que le interesa. Por el resumen y el tiempo de lectura sabe que no le da tiempo a terminarlo antes de su parada, así que pulsa «Guardar». Esa noche, ya en casa, abre nodo en el mismo móvil, entra en «Guardados», donde la noticia la está esperando, y la lee con el tema sepia y la letra grande. La barra de progreso le indica cuánto le queda.

*Cómo lo resuelve nodo:* portada con resumen y tiempo de lectura, botón Guardar con confirmación visible (#sym.checkmark Guardado), sección Guardados, ajustes de lectura y barra de progreso.

=== Siobhán, leer en su idioma

Siobhán abre desde el móvil un enlace a una noticia en español que le ha compartido una amiga. Cambia el idioma a inglés con el interruptor ES/EN de la cabecera para consultar algunos términos, elige un tema de lectura cómodo y aumenta el tamaño de la letra. Al navegar por las etiquetas y los controles, distingue los estados por sus textos, subrayados y rellenos, no solo por el color.

*Cómo lo resuelve nodo:* el interruptor ES/EN cambia interfaz y noticia sin salir de ella; tres temas y tres tamaños; la opción activa se marca con relleno, subrayado y `aria-pressed`, nunca solo con color.

=== Marcos, buscar un tema

Marcos quiere artículos sobre inteligencia artificial para preparar una clase. Entra en «Explorar», busca «IA», revisa los resultados con la palabra resaltada y la indicación de dónde coincide (título, resumen, texto o etiquetas) y filtra por la etiqueta «Privacidad». Guarda los que le interesan. Cuando prueba un término sin resultados, el botón «Limpiar búsqueda y filtros» le devuelve a la lista completa.

*Cómo lo resuelve nodo:* Explorar reúne búsqueda, categorías y etiquetas; muestra el término, los filtros activos y el número de resultados; recuperación con «Limpiar filtros».

= Estructura y navegación <estructura>

== Diagrama de estructura

nodo tiene una estructura plana de dos niveles (@fig-estructura). Desde la portada (*Inicio*) se accede a las tres secciones de la cabecera (*Explorar*, *Índice* y *Guardados*) y a la plantilla de *Noticia*, que es la misma desde cualquier punto de entrada.

#figure(
  image("img/diagramas/estructura.png", width: 100%),
  caption: [Diagrama de estructura del sitio.],
) <fig-estructura>

== Diagrama de navegación

La @fig-navegacion muestra los recorridos posibles. Todas las secciones llevan a la noticia y la noticia permite volver a la lista de origen. Desde una noticia también se puede saltar a Explorar pulsando una etiqueta (que llega ya filtrado) o a otra noticia relacionada. Un enlace compartido abre directamente la noticia, como en el escenario de Siobhán.

#figure(
  image("img/diagramas/navegacion.png", width: 100%),
  caption: [Diagrama de navegación del sitio.],
) <fig-navegacion>

= Boceto y prototipo en Figma <boceto>

El boceto se ha realizado en Figma para escritorio, tablet y móvil (#link("https://www.figma.com/design/rjb2DMOMNv33U9cvhpHkmd?node-id=1-59")[ver las pantallas en Figma]). Las anotaciones de las figuras señalan los patrones de Van Duyne aplicados en cada zona.

== Portada

La portada muestra las últimas noticias en orden cronológico (*B6*) con titular y resumen (*D3*), tiempo de lectura y botón Guardar (*B4*). La barra de navegación (*K2*) se mantiene en el mismo lugar en los tres tamaños; en móvil se agrupa en un botón «Menú» y el selector de idioma queda siempre visible (@fig-wf-inicio).

#figure(
  image("img/wireframes/inicio.png", width: 100%),
  caption: [Boceto de la portada en escritorio, tablet y móvil.],
) <fig-wf-inicio>

*Influencia de las personas.* Elena ve en segundos lo último, su resumen y cuánto tarda en leerlo. Las secciones no cambian de lugar entre tamaños, lo que favorece la *consistencia* que pide Siobhán.

== Lectura de noticia

Todas las secciones llevan a una única plantilla de noticia (*D1*) en una columna de texto (*I1*) de ancho limitado. Bajo el titular están los botones «Guardar noticia» y «Ajustes de lectura» (*B4*, *B9*) y el enlace «Volver a la lista» (@fig-wf-lectura).

#figure(
  image("img/wireframes/lectura.png", width: 100%),
  caption: [Boceto de la página de noticia en escritorio, tablet y móvil.],
) <fig-wf-lectura>

*Influencia de las personas.* Siobhán y Elena cambian el idioma, el tema y la letra sin salir de la noticia. La columna de texto es la misma en los tres tamaños.

== Búsqueda y menús

Explorar reúne el formulario de búsqueda (*J2*), las categorías y etiquetas (*B8*) y los resultados organizados (*J3*). En móvil el menú agrupa las secciones (*K2*) y un enlace «Limpiar filtros» los deshace (Nielsen 3, control y libertad) (@fig-wf-explorar).

#figure(
  image("img/wireframes/explorar.png", width: 100%),
  caption: [Boceto de Explorar en escritorio y móvil, y del menú móvil.],
) <fig-wf-explorar>

*Influencia de las personas.* Marcos ve el término, los filtros activos y cuántos resultados hay. Se busca solo desde Explorar para no duplicar el buscador.

== Ajustes de lectura

Los ajustes se abren dentro de la propia noticia. En los tres temas, la opción activa combina relleno, subrayado y texto, de modo que el color nunca es la única señal (*B9*, Nielsen 6 y 7) (@fig-wf-ajustes).

#figure(
  image("img/wireframes/ajustes.png", width: 100%),
  caption: [Detalle de los ajustes de lectura en los temas claro, oscuro y sepia.],
) <fig-wf-ajustes>

== Escenarios sobre el boceto

#figure(
  grid(
    columns: 6,
    gutter: 0.6em,
    image("img/wireframes/elena-inicio.jpg"),
    image("img/wireframes/elena-guardados.jpg"),
    image("img/wireframes/siobhan-es.jpg"),
    image("img/wireframes/siobhan-en.jpg"),
    image("img/wireframes/marcos-explorar.jpg"),
    image("img/wireframes/marcos-sin-resultados.jpg"),
  ),
  caption: [Recorridos de las personas en el boceto móvil. De izquierda a derecha: Elena (Inicio y Guardados), Siobhán (noticia en español; en inglés con letra grande) y Marcos (Explorar y sin resultados).],
) <fig-wf-escenarios>

- *Elena* (patrones *B4* y *D3*): el resumen y el tiempo estimado le ayudan a elegir; vuelve a la noticia guardada desde el mismo navegador.
- *Siobhán* (*D10* contenido localizado, *B9* accesibilidad): ES/EN cambia la interfaz y la noticia, y el subrayado señala el tamaño de letra activo además del relleno.
- *Marcos* (*J1*, *J3*, *B8*; Nielsen 1 y 9): Explorar muestra el término, los filtros y por qué coincide cada resultado; si no hay resultados, un botón limpia la búsqueda.

= Implementación del prototipo <implementacion>

== Tecnologías y organización del código

El prototipo está hecho solo con HTML, CSS y JavaScript, sin frameworks, para que funcione abriendo `src/index.html` en el navegador. La única dependencia externa es la tipografía Inter de Google Fonts. Las noticias de ejemplo están en `script/datos.js` en español y en inglés, y las preferencias (idioma, tema, tamaño y guardados) se conservan con `localStorage`.

#figure(
  table(
    columns: (auto, 1fr),
    table.header[Fichero][Contenido],
    [`src/index.html` · `script/inicio.js`], [Portada con las últimas noticias.],
    [`src/explorar.html` · `script/explorar.js`], [Búsqueda, categorías, etiquetas y resultados con resaltado.],
    [`src/indice.html` · `script/indice.js`], [Índice automático por categoría y archivo por meses.],
    [`src/guardados.html` · `script/guardados.js`], [Noticias guardadas en este navegador.],
    [`src/noticia.html` · `script/noticia.js`], [Plantilla de noticia, ajustes de lectura, barra de progreso, comentarios y relacionadas.],
    [`script/comun.js`], [Textos ES/EN, tema, tamaño, guardados, tiempo de lectura y tarjeta de noticia compartida.],
    [`script/datos.js`], [Categorías, etiquetas y noticias de ejemplo en los dos idiomas.],
    [`style/estilos.css`], [Estilos, variables de color de los tres temas y diseño adaptable.],
  ),
  caption: [Ficheros del prototipo.],
) <tab-ficheros>

== Uso de inteligencia artificial

Durante la implementación se ha utilizado el modelo de lenguaje Claude Opus 5.5, de Anthropic, a través del entorno de desarrollo T3 Code. La IA se usó para pasar el prototipo diseñado en Figma a una primera versión funcional de la web en HTML, CSS y JavaScript, tomando el boceto como plantilla de partida.

Sobre esa base, el grupo ha hecho a mano varios cambios de interfaz y de experiencia de usuario para mejorar la accesibilidad y la experiencia de uso. Todas las decisiones de diseño (análisis, personas, escenarios, diagramas y boceto) son del grupo, y el código generado se ha revisado y modificado antes de darlo por bueno.

La IA también se ha usado como apoyo en la revisión y redacción de algunos apartados de esta memoria. El detalle de las herramientas, sus versiones, las tareas y cómo se ha adaptado lo generado está en la declaración de uso responsable de IA, que se entrega como documento aparte (`declaracion-ia.pdf`).

== Descripción de las pantallas

=== Inicio

La portada (@fig-impl-inicio) lista las noticias de la más reciente a la más antigua. Cada tarjeta muestra categoría, empresa y fecha relativa («Hace 20 min»), titular enlazado, resumen, tiempo de lectura y botón Guardar. Al guardar, el botón cambia a «#sym.checkmark Guardado» con relleno y subrayado, de forma que el estado se distingue sin depender del color.

#figure(
  grid(
    columns: (3fr, 1fr),
    gutter: 1em,
    align: bottom,
    marco("img/prototipo/inicio-escritorio.png"),
    marco("img/prototipo/inicio-movil.png"),
  ),
  caption: [Portada implementada en escritorio y en móvil, con una noticia guardada.],
) <fig-impl-inicio>

=== Noticia y ajustes de lectura

La noticia sigue la plantilla del boceto. El botón «Ajustes de lectura» despliega el panel de tema y tamaño en la propia página (@fig-impl-noticia). Los cambios se aplican al momento mediante clases en `body` que redefinen variables CSS:

```css
body.tema-sepia {
  --fondo: #f4ead9;
  --texto: #3a3029;
  --activo-fondo: #3a3029;
  --activo-texto: #f4ead9;
}
body.letra-pequena { --letra: 14px; }
body.letra-mediana { --letra: 16px; }
body.letra-grande  { --letra: 20px; }
```

#figure(
  grid(
    columns: (3fr, 1fr),
    gutter: 1em,
    align: bottom,
    marco("img/prototipo/noticia-ajustes-sepia.png"),
    marco("img/prototipo/noticia-oscuro-en-grande.png"),
  ),
  caption: [Noticia con el panel de ajustes en tema sepia (izquierda) y en inglés, tema oscuro y letra grande en móvil (derecha).],
) <fig-impl-noticia>

El *tiempo de lectura* se calcula dinámicamente contando las palabras del texto en el idioma activo, a 200 palabras por minuto:

```js
function minutosLectura(noticia) {
  const palabras = noticia[idioma].texto.join(" ").split(/\s+/).length;
  return Math.max(1, Math.ceil(palabras / 200));
}
```

La *barra de progreso* es un elemento fijo en la parte superior de 6 px, formado por una pista de fondo siempre visible y por un relleno cuyo ancho controla la variable CSS `--progreso`, de forma que la barra se percibe desde el inicio de la lectura y no solo cuando avanza:

```css
.progreso {
  height: 6px;
  background: var(--linea);
}
.progreso::before {
  content: "";
  display: block;
  height: 100%;
  width: var(--progreso, 0%);
  background: var(--texto);
}
```

El ancho del relleno se actualiza con el desplazamiento desde el JavaScript:

```js
function moverProgreso() {
  const total = document.documentElement.scrollHeight - window.innerHeight;
  let porcentaje = 100;
  if (total > 0) porcentaje = (window.scrollY / total) * 100;
  document.getElementById("progreso").style.setProperty("--progreso", porcentaje + "%");
}
```

Cuando la noticia está guardada, junto al botón «#sym.checkmark Noticia guardada» aparece el enlace «Ver guardados #sym.arrow», pensado sobre todo para el móvil, donde esa sección está dentro del menú. Al final de cada noticia aparecen sus etiquetas, que llevan a Explorar ya filtrado, una sección de *comentarios* y hasta tres *noticias relacionadas*, elegidas por coincidencia de categoría y de etiquetas.

La sección de comentarios permite escribir un mensaje con un nombre opcional, o como «Anónimo» si se deja en blanco. Cada comentario muestra su autor y cuándo se escribió y se puede borrar con el botón «Borrar». Los mensajes se guardan en el navegador con `localStorage`, junto a los guardados y las preferencias, de modo que cada lector escribe, lee y gestiona los comentarios en su propio dispositivo.

=== Explorar

Explorar (@fig-impl-explorar) combina buscador, categorías y etiquetas. Categorías y etiquetas forman dos grupos rotulados con sus chips en la propia página, de modo que las etiquetas se descubren sin necesidad de abrir un resultado. Los filtros activos se muestran con su tipo —«Categoría: IA · quitar» y «Etiqueta: IA · quitar»— para no confundir una categoría con una etiqueta de igual nombre. El estado se refleja en la URL (`?q=IA&etiqueta=privacidad`), así que una búsqueda se puede compartir o recargar. Encima de los resultados se indica el número de resultados y el término; en cada resultado, dónde coincide («Coincide en el título, las etiquetas»).

#figure(
  grid(
    columns: (3fr, 1fr),
    gutter: 1em,
    align: bottom,
    marco("img/prototipo/explorar-busqueda.png"),
    marco("img/prototipo/explorar-sin-resultados.png"),
  ),
  caption: [Explorar con búsqueda «IA» y la etiqueta Privacidad (izquierda) y una búsqueda sin resultados en móvil (derecha).],
) <fig-impl-explorar>

El *buscador* ignora mayúsculas y tildes y busca el término al principio de una palabra, para que «ia» no coincida con «noticias». Las coincidencias se envuelven en `<mark>`, que se muestra en negrita y subrayado en lugar de con un color de fondo:

```js
function resaltar(texto, termino) {
  if (termino == "") return texto;
  const textoNormal = normalizar(texto);
  const buscado = normalizar(termino);
  let resultado = "", ultimo = 0;
  let i = buscarEn(textoNormal, buscado, 0);
  while (i != -1) {
    resultado += texto.slice(ultimo, i) + "<mark>"
      + texto.slice(i, i + buscado.length) + "</mark>";
    ultimo = i + buscado.length;
    i = buscarEn(textoNormal, buscado, ultimo);
  }
  return resultado + texto.slice(ultimo);
}
```

=== Índice y Guardados

El *Índice* (@fig-impl-indice) se genera automáticamente a partir de los datos: agrupa las noticias por categoría, con el número de noticias de cada una, y las vuelve a listar por mes en un archivo. Cada entrada es un enlace directo a la noticia. *Guardados* muestra el contador de noticias guardadas, la aclaración «Solo en este navegador» y un botón «Quitar» en cada una; si no hay ninguna, explica cómo guardar y ofrece volver a la portada.

#figure(
  grid(
    columns: (3fr, 1fr, 1fr),
    gutter: 1em,
    align: bottom,
    marco("img/prototipo/indice.png"),
    marco("img/prototipo/guardados.png"),
    marco("img/prototipo/menu-movil.png"),
  ),
  caption: [Índice en escritorio, Guardados en móvil y menú móvil.],
) <fig-impl-indice>

=== Idioma

El interruptor ES/EN de la cabecera es un botón deslizante que marca el idioma activo con un relleno oscuro y su etiqueta. Todos los textos de la interfaz están en un diccionario (`textos.es` y `textos.en`) y se aplican a los elementos con el atributo `data-t`; las noticias tienen su versión en cada idioma, de modo que cambiar el idioma traduce a la vez la interfaz y el contenido y actualiza el atributo `lang` del documento.

== Diseño adaptable

La maqueta usa una sola columna de ancho máximo limitado, por lo que la estructura es la misma en escritorio, tablet y móvil. En pantallas estrechas la barra de navegación se sustituye por el botón «Menú», que abre un menú a pantalla completa con las cuatro secciones, y el interruptor de idioma permanece en la cabecera.

== Patrones de Van Duyne aplicados

#figure(
  table(
    columns: (1.6fr, 2fr, auto),
    table.header[Patrón][Aplicación en nodo][Persona],
    [*B1* Multiple ways to navigate \ *K2* Navigation bar], [Cabecera común con Inicio, Explorar, Índice y Guardados; etiquetas y relacionadas como rutas alternativas.], [Todas],
    [*B4* Task-based organization], [Guardar desde la tarjeta o la noticia y retomar desde Guardados.], [Elena],
    [*B6* Chronological organization \ *D3* Headlines and blurbs], [Portada ordenada por fecha con titular y resumen.], [Elena],
    [*I3* Clear first reads], [Titular como primer elemento visual; sin publicidad ni módulos que compitan.], [Elena],
    [*B8* Category pages \ *J3* Organized search results], [Categorías y etiquetas en Explorar; resultados con contador y «Coincide en…».], [Marcos],
    [*J1* Search action module \ *J2* Straightforward search forms], [Formulario de búsqueda con botón visible en Explorar.], [Marcos],
    [*D1* Page templates \ *I1* Grid layout], [Una sola plantilla de noticia en una columna, idéntica en todos los tamaños.], [Todas],
    [*D10* Internationalized and localized content], [Interfaz y noticias en español e inglés.], [Siobhán],
    [*B9* Site accessibility \ *K10* Obvious links], [Ajustes de lectura; estados con texto y subrayado; enlaces subrayados.], [Siobhán],
  ),
  caption: [Patrones de Van Duyne aplicados en el prototipo.],
) <tab-patrones>

== Heurísticas de Nielsen aplicadas

#figure(
  table(
    columns: (1.4fr, 2.4fr, auto),
    table.header[Heurística][Cómo la cumple nodo][Persona],
    [1 · Visibilidad del estado], [Explorar muestra término, filtros y número de resultados; «#sym.checkmark Guardado»; barra de progreso; sección activa marcada en la cabecera.], [Marcos, Elena],
    [2 · Relación con el mundo real], [Lenguaje cotidiano («Guardar», «Volver a la lista», «Hace 20 min»).], [Todas],
    [3 · Control y libertad], [Quitar filtros, quitar de Guardados, cerrar ajustes y «Volver a la lista».], [Marcos, Elena],
    [4 · Consistencia y estándares], [Misma cabecera y misma plantilla de noticia en todas las pantallas y temas.], [Todas],
    [5 · Prevención de errores], [La búsqueda tolera tildes y mayúsculas; los filtros activos se ven siempre.], [Marcos],
    [6 · Reconocer antes que recordar], [Opción activa con texto, subrayado y contorno, no solo color; etiquetas visibles en cada resultado.], [Siobhán],
    [7 · Flexibilidad y eficiencia], [ES/EN, tema claro/oscuro/sepia y tres tamaños de letra, recordados entre visitas.], [Siobhán, Elena],
    [8 · Diseño estético y minimalista], [Una columna, titular + resumen, sin publicidad.], [Elena],
    [9 · Recuperarse de errores], [Sin resultados #sym.arrow «Limpiar búsqueda y filtros»; noticia no encontrada #sym.arrow «Ver últimas noticias».], [Marcos],
    [10 · Ayuda y documentación], [Mensajes de estado vacío que explican qué hacer («Pulsa Guardar en cualquier noticia…»).], [Todas],
  ),
  caption: [Heurísticas de Nielsen aplicadas en el prototipo.],
) <tab-heuristicas>

= Informe de accesibilidad <accesibilidad>

== Medidas de accesibilidad incorporadas

La accesibilidad se ha tenido en cuenta desde el diseño, sobre todo por el perfil de Siobhán (deuteranopia) y siguiendo las pautas WCAG 2.2 @wcag:

- *El color nunca es la única señal.* La opción activa de los ajustes, la sección actual y el botón de guardado combinan relleno, subrayado y texto. Las coincidencias de búsqueda se marcan en negrita y subrayado, no con un fondo de color. La paleta es neutra (grises y sepia), sin parejas rojo-verde.
- *Contraste suficiente* en los tres temas (@tab-contraste). Todas las combinaciones de texto superan el nivel AA (4,5:1) y el texto principal alcanza el nivel AAA (7:1).
- *Estado comunicado a tecnologías de apoyo:* los botones de tema y tamaño y los chips de categoría y etiquetas de Explorar usan `aria-pressed`, el botón de ajustes usa `aria-expanded` y el interruptor de idioma tiene un `aria-label` que dice a qué idioma cambia.
- *Idioma del documento:* el atributo `lang` del elemento `html` se actualiza al cambiar entre español e inglés, para que los lectores de pantalla pronuncien bien el contenido.
- *Navegación por teclado:* todos los controles son elementos `button` o `a` nativos y tienen un indicador de foco visible (`:focus-visible` con contorno de 2 px).
- *Sin enlaces redundantes:* el logotipo lleva a la portada solo con el ratón (`aria-hidden` y `tabindex="-1"`), de forma que el teclado y los lectores de pantalla encuentran un único enlace a la portada, el de «Inicio», con un texto que describe su destino.
- *Texto escalable:* tres tamaños de letra y unidades relativas a la variable `--letra`.
- *Formularios con etiquetas y avisos accesibles:* el formulario de comentarios asocia una etiqueta a cada campo, avisa de los errores con `role="alert"` y con texto (no solo con color) y, al publicar o borrar un comentario, lleva el foco al mensaje nuevo o al encabezado de la sección para confirmar la acción.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    table.header[Tema][Texto / fondo][Texto secundario / fondo][Opción activa],
    [Claro], [17,4 : 1], [5,3 : 1], [17,4 : 1],
    [Oscuro], [15,1 : 1], [8,2 : 1], [15,4 : 1],
    [Sepia], [10,8 : 1], [5,0 : 1], [10,8 : 1],
  ),
  caption: [Relación de contraste de los colores de cada tema, calculada con la fórmula de luminancia relativa de WCAG.],
) <tab-contraste>

== Evaluación con WAVE

Se ha evaluado el sitio con la extensión de navegador de WAVE @wave, tal y como pide el enunciado. La extensión analiza la página tal como se muestra en el navegador, de modo que revisa también el contenido que genera el JavaScript. Además de las cinco páginas, se han revisado seis estados interactivos (búsqueda con resultados y sin resultados, ajustes de lectura abiertos, noticia guardada, noticia no encontrada y comentarios publicados), la noticia y Explorar en los otros dos temas de color, y la noticia y Explorar en inglés, porque la paleta activa cambia los colores que se miden y la interfaz se ofrece en español y en inglés: 17 evaluaciones en total. La @tab-wave resume los resultados por página.

#figure(
  table(
    columns: (1.5fr, 1fr, 1fr, 1fr),
    table.header[Página][Errores][Contraste][Avisos],
    [`src/index.html`], [0], [0], [1],
    [`src/explorar.html`], [0], [0], [1],
    [`src/indice.html`], [0], [0], [1],
    [`src/guardados.html`], [0], [0], [1],
    [`src/noticia.html`], [0], [0], [1],
  ),
  caption: [Resultados de WAVE por página, con el tema claro y el idioma español. Los estados interactivos, los otros dos temas y el inglés dan los mismos números.],
) <tab-wave>

La @fig-wave recoge la extensión sobre la portada: sin errores, sin errores de contraste y con una puntuación AIM de 10 sobre 10.

#figure(
  marco("img/accesibilidad/wave-index.png"),
  caption: [La extensión de WAVE sobre `src/index.html`: 0 errores y 0 errores de contraste, con el aviso del enlace redundante.],
) <fig-wave>

=== El error de contraste detectado y corregido

WAVE detectó un error de contraste en el interruptor de idioma («Very low contrast», 1,16:1): medía el texto de la etiqueta activa contra el fondo claro del botón. En pantalla eso no ocurre, porque la etiqueta activa se apoya sobre la píldora oscura que se desliza, pero esa píldora es el pseudo-elemento `::before` y WAVE no la tiene en cuenta al medir. Se ha corregido dando a la etiqueta activa el mismo relleno oscuro como fondo real, sin quitar la píldora que se desliza (`style/estilos.css`):

```css
.boton-idioma:not(.en) span:nth-child(1),
.boton-idioma.en span:nth-child(2) {
  color: var(--activo-texto);
  background: var(--activo-fondo);
  border-radius: 999px;
}
```

Así la etiqueta activa tiene el mismo contraste que el resto de la interfaz (17,4:1 en el tema claro, @tab-contraste) y WAVE no reporta ya errores de contraste en ninguno de los tres temas.

=== El aviso del enlace redundante

El único aviso de todas las evaluaciones es «Redundant link»: WAVE señala que el logotipo y el enlace «Inicio» llevan a la misma dirección. Se ha revisado y no se retira ninguno de los dos: pulsar el logotipo para volver a la portada es una convención esperada y el propio análisis valora el patrón *B1* _Multiple ways to navigate_, ofrecer varias formas de llegar al mismo sitio (@analisis). Eso sí, para que la redundancia no pese al usar el teclado ni un lector de pantalla, el enlace del logotipo se ha marcado como decorativo (`aria-hidden="true"` y `tabindex="-1"`), de modo que lo único que se anuncia y se recorre es el enlace «Inicio», con un texto que deja claro su destino. El aviso sigue apareciendo en el informe porque WAVE lo deduce del código, no de cómo se usa la página.

Como recuerda la propia extensión, ninguna herramienta sustituye la revisión manual: las medidas del apartado anterior se han comprobado además navegando con teclado y con lector de pantalla.

== Validación W3C

Antes de entregar, los cinco HTML se han validado con el W3C Markup Validation Service (#link("https://validator.w3.org/")[validator.w3.org]), enviando el código fuente de cada página. Las cinco validan sin errores ni avisos, como resume la @tab-w3c.

#figure(
  table(
    columns: (1.5fr, 1fr, 1fr),
    table.header[Página][Errores][Avisos],
    [`src/index.html`], [0], [0],
    [`src/explorar.html`], [0], [0],
    [`src/indice.html`], [0], [0],
    [`src/guardados.html`], [0], [0],
    [`src/noticia.html`], [0], [0],
  ),
  caption: [Resultados del W3C Markup Validation Service por página.],
) <tab-w3c>

El validador comprueba el código fuente de cada página. El contenido que genera el JavaScript (listas de noticias, tarjetas, resultados de búsqueda y panel de ajustes) sigue esa misma estructura, con elementos semánticos y los atributos ARIA que ha revisado WAVE en el apartado anterior.

= Evaluación de usabilidad <usabilidad>

== Metodología

La usabilidad se ha evaluado con el cuestionario _System Usability Scale_ (SUS) @brooke, con la participación del grupo 14 de la asignatura como evaluador (Fabián Navarro, Raúl Zapatero, Esteban García y Egoitz Aguirregoitia, evaluadores 1 a 4 de las tablas), sobre la versión publicada de la web. Cada evaluador realizó la siguiente tarea, que recorre las funcionalidades implementadas:

+ Empezar en la portada y entrar en Explorar.
+ Buscar «ordenadores» y filtrar el resultado por la etiqueta Privacidad.
+ Abrir «La IA llega a más ordenadores personales», comprobar su tiempo de lectura y guardarla.
+ En Ajustes de lectura, poner el tema oscuro y la letra grande, y avanzar en la lectura observando la barra de progreso.
+ Volver a la lista y localizar en el Índice la noticia sobre reparación de móviles.
+ Ir a Guardados, comprobar que la primera noticia sigue ahí y quitarla.

Después, cada evaluador indicó su rango de edad y su género y respondió a los diez ítems del SUS (#link(<ap-sus>)[Apéndice B]) en una escala de 1 (totalmente en desacuerdo) a 5 (totalmente de acuerdo). La puntuación individual se calcula como:

$ "SUS" = 2,5 dot (sum_(i "impar") (r_i - 1) + sum_(i "par") (5 - r_i)) $

con un resultado entre 0 y 100. La media del grupo es el promedio de las puntuaciones individuales. Como referencia, una puntuación de 68 se considera la media de usabilidad @sauro.

// Respuestas de cada evaluador: edad, género y los 10 ítems del SUS (1 a 5).
// Ejemplo: (edad: "18-24", genero: "Mujer", r: (4, 2, 5, 1, 4, 2, 5, 1, 4, 2)),
#let evaluaciones = (
  (edad: "18-24", genero: "Hombre", r: (4, 1, 5, 1, 4, 2, 5, 1, 5, 1)),
  (edad: "18-24", genero: "Hombre", r: (3, 2, 4, 1, 4, 3, 4, 2, 4, 2)),
  (edad: "18-24", genero: "Hombre", r: (4, 2, 4, 1, 4, 2, 4, 2, 4, 1)),
  (edad: "25-34", genero: "Hombre", r: (3, 2, 4, 1, 3, 3, 4, 2, 4, 2)),
)

#let puntuacion(r) = 2.5 * range(10).map(i => if calc.even(i) { r.at(i) - 1 } else { 5 - r.at(i) }).sum()
#let numero(x) = str(calc.round(x, digits: 2)).replace(".", ",")

== Perfil de los evaluadores

#if evaluaciones.len() == 0 [
  #pendiente[rellenar el array `evaluaciones` de `memoria.typ` con los datos de cada evaluador; las tablas y la media se calculan solas.]
] else [
  #let contar(campo) = {
    let valores = evaluaciones.map(e => e.at(campo)).dedup()
    valores.map(v => (v, evaluaciones.filter(e => e.at(campo) == v).len()))
  }
  #grid(
    columns: (1fr, 1fr),
    gutter: 1em,
    figure(
      table(
        columns: 2,
        table.header[Rango de edad][Evaluadores],
        ..contar("edad").map(((v, n)) => (v, str(n))).flatten(),
      ),
      caption: [Evaluadores por edad.],
    ),
    figure(
      table(
        columns: 2,
        table.header[Género][Evaluadores],
        ..contar("genero").map(((v, n)) => (v, str(n))).flatten(),
      ),
      caption: [Evaluadores por género.],
    ),
  )
]

== Resultados del cuestionario SUS

#if evaluaciones.len() > 0 [
  #let puntos = evaluaciones.map(e => puntuacion(e.r))
  #let media = puntos.sum() / puntos.len()
  #figure(
    table(
      columns: (auto,) * 14,
      table.header[Ev.][Edad][Género][1][2][3][4][5][6][7][8][9][10][SUS],
      ..evaluaciones
        .enumerate()
        .map(((i, e)) => (str(i + 1), e.edad, e.genero, ..e.r.map(str), [*#numero(puntuacion(e.r))*]))
        .flatten(),
      table.cell(colspan: 13, align: right)[*Media del grupo*], [*#numero(media)*],
    ),
    caption: [Respuestas y puntuación SUS de cada evaluador.],
  )

  La puntuación media del grupo es *#numero(media)* sobre 100.
]

Las cuatro puntuaciones superan el valor de referencia de 68 @sauro, aunque con bastante dispersión (de 70 a 92,5). Si se pasa cada respuesta a su contribución de 0 a 4, el ítem mejor valorado es el 4: ningún evaluador cree que necesitaría ayuda técnica para usar la web (contribución media de 4). Le siguen el 10 (3,5) y, empatados en 3,25, la facilidad de uso (ítems 3 y 8), la rapidez de aprendizaje (7), la seguridad al usarla (9) y la poca complejidad (2). Los ítems más flojos son el 1, sobre las ganas de usar la web con frecuencia, y el 6, sobre la consistencia (2,5 cada uno), seguidos del 5, sobre la integración de las funciones (2,75). Esto coincide con las sugerencias del grupo, que apuntan a que no quedaba claro qué se filtraba con categorías y etiquetas y a que Guardados y los comentarios no estaban a mano.

== Recorrido del grupo evaluador

El grupo evaluador completó todos los pasos de la tarea. La búsqueda de «ordenadores» dejó un único resultado con la coincidencia subrayada en el título y la indicación «Coincide en el título, el texto»; al pulsar la etiqueta Privacidad se mantuvo la búsqueda y el filtro apareció arriba como «Privacidad · quitar». La noticia mostraba «2 min de lectura» y, al guardarla, el botón pasó a «#sym.checkmark Noticia guardada». Los ajustes ofrecían los tres temas y los tres tamaños, y la barra de progreso se veía al avanzar en la lectura. «Volver a la lista» recuperó la búsqueda y la etiqueta, el Índice mostró la noticia de reparación de móviles agrupada por categoría y por mes, y Guardados mostró la noticia con el aviso «Solo en este navegador» y, tras quitarla, un estado vacío que explica cómo guardar otra.

Además, el grupo probó en móvil una búsqueda sin resultados, que mostró «0 resultados» y el botón «Limpiar búsqueda y filtros», y revisó la disposición de Explorar a 390, 768 y 1280 píxeles.

== Sugerencias del grupo evaluador <sugerencias>

Además del cuestionario, el grupo evaluador propuso cuatro mejoras a partir de su recorrido:

+ *Dar a las etiquetas un acceso visible en Explorar.* Las categorías aparecen junto al buscador, pero las etiquetas solo se descubren en los resultados, y como «IA» existe como categoría y como etiqueta no queda claro qué se está filtrando. Valoraron que el estado «Privacidad · quitar» hace fácil deshacer el filtro.
+ *Acercar Guardados en móvil.* La confirmación al guardar es clara, pero en móvil Guardados queda dentro de «Menú»; un acceso directo desde «Noticia guardada» reduciría los pasos para recuperar lo guardado.
+ *Hacer más visible la barra de progreso.* Su grosor y su posición en el borde hacen que pueda pasar desapercibida.
+ *Permitir comentar.* Al final de la noticia buscaron cómo dejar un comentario y solo encontraron las etiquetas y las noticias relacionadas.

A partir de estas sugerencias se han hecho cuatro cambios en el prototipo:

+ *Etiquetas con acceso visible en Explorar.* Categorías y etiquetas forman ahora dos grupos rotulados con sus chips en la propia página, de modo que las etiquetas se descubren sin necesidad de abrir un resultado y se activan o se quitan con un clic. Además, los filtros activos indican su tipo —«Categoría: IA · quitar» y «Etiqueta: IA · quitar»—, con lo que ya no se confunde la categoría «IA» con la etiqueta «IA» (@fig-impl-explorar; `src/explorar.html` y `script/explorar.js`).
+ *Guardados más cerca en móvil.* Cuando la noticia está guardada, junto al botón «#sym.checkmark Noticia guardada» aparece el enlace «Ver guardados #sym.arrow», que lleva directamente a la sección de guardados y evita tener que abrir el menú en el móvil (`script/noticia.js`).
+ *Barra de progreso más visible.* La barra pasa de 4 a 6 px y se dibuja sobre una pista de fondo que ocupa todo el ancho de la pantalla, de modo que se percibe desde el inicio de la lectura, no solo cuando avanza (`style/estilos.css` y `script/noticia.js`).
+ *Comentarios.* Se ha añadido una sección de comentarios al final de la noticia, debajo de las etiquetas y antes de las noticias relacionadas, dentro de la plantilla única. Cualquier persona puede escribir un mensaje con un nombre opcional, ver cuándo se publicó y borrarlo. Como nodo es un prototipo estático, hecho solo con HTML, CSS y JavaScript y que se abre directamente en el navegador, sin cuentas ni servidor, los comentarios se guardan en el navegador de cada lector con `localStorage`, junto a los guardados y las preferencias. Es la misma decisión de alcance que el resto del prototipo: un servicio externo (por ejemplo, Disqus) añadiría una dependencia ajena al prototipo y un sistema de comentarios compartido exigiría un servidor y cuentas de usuario. Así los comentarios quedan implementados como locales; su lectura compartida entre personas y dispositivos se plantea como evolución futura junto a las cuentas de usuario (@conclusiones), dentro del límite de alcance ya declarado (@objetivo).

Los cuatro cambios se mantienen dentro de la estructura y la navegación del sitio (@estructura): acortan recorridos, hacen más visible el estado y añaden la sección de comentarios dentro de la plantilla única de noticia, sin añadir pantallas nuevas.

= Conclusiones <conclusiones>

nodo cumple su objetivo de ofrecer noticias de tecnología breves y cómodas de leer. El análisis de _The Verge_, _Quanta Magazine_ y _Smashing Magazine_ mostró que ninguna reunía a la vez lectura sin ruido y ajustes de lectura completos; nodo toma lo mejor de cada una (la sobriedad de _Quanta_, los ajustes de _The Verge_ y el tiempo de lectura y las etiquetas de _Smashing_) y añade lo que les faltaba: índice, barra de progreso y guardados visibles.

Las personas han guiado decisiones concretas. Elena explica el peso del resumen, el tiempo de lectura, los guardados y la barra de progreso. Siobhán ha llevado a que ningún estado dependa solo del color, a cuidar el contraste de los tres temas y a traducir tanto la interfaz como las noticias. Marcos explica que la búsqueda indique dónde coincide cada resultado y que siempre haya una forma de limpiar los filtros.

Mantener una sola plantilla de noticia y una sola columna en todos los tamaños ha simplificado tanto el diseño como la implementación, y ha hecho que el sitio sea consistente entre dispositivos. Implementarlo con HTML, CSS y JavaScript sin frameworks ha permitido entender y controlar cada detalle, a cambio de escribir a mano algunas partes, como la traducción de la interfaz.

Como limitaciones, los guardados, las preferencias y los comentarios se conservan solo en el navegador, sin sincronizar entre dispositivos ni compartir entre lectores, por lo que una noticia guardada o un comentario escrito en el móvil no aparece en el portátil. El boceto planteaba ese recorrido entre dispositivos para Elena, pero exigiría cuentas de usuario y un servidor, fuera del alcance del prototipo. Una evolución natural sería añadir cuentas de usuario para sincronizar guardados y comentarios, compartir los comentarios entre lectores y recordar el punto exacto de lectura.
