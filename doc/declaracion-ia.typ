// Declaración de uso responsable de IA del caso práctico.
// Compilar desde esta carpeta con: typst compile declaracion-ia.typ

#import "plantilla.typ": conf, azuluc3m

#show: conf.with(
  degree: "Grado en Ingeniería Informática",
  subject: "Interfaces de Usuario",
  year: (26, 27),
  project: "Caso práctico",
  title: "Declaración de uso responsable de inteligencia artificial",
  group: 13,
  authors: (
    (name: "Luis", surname: "Fernández Fernández", nia: "100568226"),
    (name: "Pablo", surname: "Rumynin Luchok", nia: "100550213"),
    (name: "Sergio", surname: "Sánchez-Pascuala Martín", nia: "100550812"),
    (name: "Lucas", surname: "Sotomayor Barrios", nia: "100538813"),
  ),
  toc: false,
  chapter_on_new_page: false,
  logo: "new",
  language: "es",
  date: datetime(year: 2026, month: 12, day: 11),
)

#set table(
  stroke: none,
  fill: (x, y) => if calc.even(y) == false { azuluc3m.transparentize(85%) },
  inset: (x: 0.8em, y: 0.5em),
)
#show table.cell.where(y: 0): set text(weight: "bold")
#show table: set text(size: 10pt)
#show table: set par(justify: false)

// Marca los datos que aún hay que completar antes de entregar.
#let pendiente(cuerpo) = highlight(fill: rgb("#ffd7d7"), extent: 1pt)[*Pendiente:* #cuerpo]

= Herramientas utilizadas

Los integrantes del grupo 13 declaramos que en el caso práctico _nodo: revista digital de noticias breves_ hemos utilizado las siguientes herramientas de inteligencia artificial:

#figure(
  table(
    columns: (auto, auto, 1fr),
    table.header[Herramienta][Versión][Cómo la hemos usado],
    [Claude Opus 5.5 (Anthropic)], [`claude-opus-5-5`], [Modelo de lenguaje que hemos utilizado como asistente de programación y de redacción.],
    [T3 Code], [0.1.9], [Entorno desde el que hemos usado el modelo, con acceso a los ficheros del proyecto.],
  ),
  caption: [Herramientas de IA utilizadas.],
)

= Tareas en las que la hemos usado

== Implementación de la web

Utilizamos Claude para pasar el prototipo que diseñamos en Figma a una primera versión funcional de la web en HTML, CSS y JavaScript, tomando el boceto como plantilla de partida.

== Memoria

Utilizamos Claude para revisar la memoria frente al enunciado y detectar los apartados que faltaban, y para redactar un primer borrador de algunos apartados a partir de los datos que aportamos:

- el recorrido y las sugerencias del grupo evaluador, a partir de su informe de evaluación;
- el comentario de los resultados del cuestionario SUS, a partir de las respuestas de los evaluadores;
- el apartado sobre el uso de inteligencia artificial.

También utilizamos Claude para resolver dudas sobre el formato de la memoria en Typst y como apoyo para crear las tablas.

= Partes hechas sin IA

El análisis de los sitios similares, las personas, el objetivo, la lista de funcionalidades, los escenarios, los diagramas de estructura y navegación y el boceto en Figma son trabajo nuestro. También hemos realizado sin IA la evaluación con WAVE, la validación con el W3C y la organización de la evaluación con el grupo 14. Los comentarios del código los hemos escrito nosotros, con nuestras propias palabras.

= Revisión y adaptación

Hemos revisado todo lo generado con IA antes de incorporarlo. Sobre la primera versión de la web, hicimos a mano varios cambios de interfaz y de experiencia de usuario para mejorar la accesibilidad y la experiencia de uso.

En particular, en el historial de commits quedan recogidos cinco cambios manuales que aplicamos sobre esa primera versión (llevados a cabo por Lucas):

- Separamos el botón de guardar del tiempo de lectura, aumentando el espacio entre ambos de 4 a 16 px para distinguir mejor la información de la acción (`399c7e0`).
- Sustituimos el botón de idioma por un interruptor deslizante ES/EN que muestra el idioma activo y tiene una etiqueta accesible que indica a qué idioma cambia (`162d84f`).
- Aumentamos a 12 px los textos secundarios de las tarjetas, el tiempo de lectura, los metadatos de las noticias y el pie de página para facilitar su lectura (`565d3f0`).
- Añadimos una marca de verificación al texto de las noticias guardadas, tanto en español como en inglés, para reforzar la confirmación de la acción (`7127bd3`).
- Suavizamos la apariencia de la sección activa del menú, quitando el borde visible y el subrayado, y separamos los subrayados del texto en los demás enlaces (`1637ca4`).

También revisamos y adaptamos los textos de la memoria. Al pedir ayuda con el formato en Typst, la IA añadía en ocasiones textos innecesarios o mal redactados; eliminamos los que no hacían falta y reescribimos las partes cuya redacción debía corregirse antes de incorporarlas a la memoria.

Asumimos la responsabilidad del contenido entregado, comprendemos el código y podemos explicar cualquier parte del trabajo.
