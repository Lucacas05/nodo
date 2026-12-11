// Claves fijas y nombres traducidos.
const categorias = {
  ia: { es: "IA", en: "AI" },
  dispositivos: { es: "Dispositivos", en: "Devices" },
  empresas: { es: "Empresas", en: "Companies" }
};

const etiquetas = {
  ia: { es: "IA", en: "AI" },
  windows: { es: "Windows", en: "Windows" },
  privacidad: { es: "Privacidad", en: "Privacy" },
  moviles: { es: "Móviles", en: "Phones" },
  reparacion: { es: "Reparación", en: "Repair" },
  sostenibilidad: { es: "Sostenibilidad", en: "Sustainability" },
  buscadores: { es: "Buscadores", en: "Search engines" },
  desinformacion: { es: "Desinformación", en: "Misinformation" },
  asistentes: { es: "Asistentes", en: "Assistants" },
  wearables: { es: "Wearables", en: "Wearables" },
  nube: { es: "Nube", en: "Cloud" },
  chips: { es: "Chips", en: "Chips" }
};

// Noticias ES/EN; cada elemento de texto es un párrafo.
const noticias = [
  {
    id: "ia-ordenadores",
    categoria: "ia",
    empresa: "Microsoft",
    fecha: "2026-11-27T17:40:00",
    etiquetas: ["ia", "windows", "privacidad"],
    es: {
      titulo: "La IA llega a más ordenadores personales",
      resumen: "Una explicación breve de las nuevas funciones y de lo que cambian en el uso diario.",
      entradilla: "Qué cambia en el uso diario y qué conviene revisar antes de probarlo.",
      texto: [
        "Los ordenadores personales están incorporando funciones de inteligencia artificial que ayudan con tareas cotidianas. Resumir un documento, ordenar información o preparar un primer borrador son algunos ejemplos. Para la persona que usa el portátil, la pregunta principal es qué parte del trabajo resulta realmente más sencilla.",
        "Una de las diferencias está en dónde se procesa la información. Algunas funciones trabajan en el propio dispositivo y otras necesitan conectarse a un servicio externo. Esa distinción puede influir en la conexión necesaria y en los datos que se comparten. Conviene revisar las opciones antes de enviar información personal.",
        "La utilidad depende de cada tarea. Una sugerencia puede ahorrar tiempo, pero también contener errores o dejar fuera un detalle importante. Leer el resultado, contrastar las fuentes y decidir qué conservar sigue siendo responsabilidad de quien utiliza la herramienta.",
        "Antes de activar una nueva función, merece la pena comprobar qué necesita, si tiene un coste y cómo se desactiva. Empezar con una tarea pequeña permite entender sus límites sin cambiar toda la forma de trabajar. No hace falta conocer todos los términos técnicos para formular esas preguntas.",
        "La idea clave es sencilla: una función nueva tiene valor cuando resuelve una necesidad concreta. El resto puede esperar hasta que la herramienta demuestre que de verdad ahorra tiempo en el día a día."
      ]
    },
    en: {
      titulo: "AI reaches more personal computers",
      resumen: "A short explanation of the new features and what they change in everyday use.",
      entradilla: "What changes in everyday use and what to check before trying it.",
      texto: [
        "Personal computers are adding artificial intelligence features that help with everyday tasks. Summarising a document, organising information or writing a first draft are some examples. For the person using the laptop, the main question is which part of the work actually gets easier.",
        "One difference is where the information is processed. Some features work on the device itself and others need to connect to an external service. That affects the connection you need and the data you share, so it is worth checking the options before sending personal information.",
        "Usefulness depends on each task. A suggestion can save time, but it can also contain mistakes or leave out an important detail. Reading the result and deciding what to keep is still the job of the person using the tool.",
        "Before turning on a new feature, check what it needs, whether it costs anything and how to turn it off. Starting with a small task is the easiest way to learn its limits."
      ]
    }
  },
  {
    id: "movil-reparar",
    categoria: "dispositivos",
    empresa: "Apple",
    fecha: "2026-11-27T17:15:00",
    etiquetas: ["moviles", "reparacion", "sostenibilidad"],
    es: {
      titulo: "Qué cambia cuando un móvil puede repararse con más facilidad",
      resumen: "Batería, piezas y años de uso: las claves para entender una reparación.",
      entradilla: "Cambiar la batería o la pantalla en casa ya no es algo tan raro.",
      texto: [
        "Cada vez más fabricantes publican guías y venden piezas para que un móvil se pueda reparar fuera del servicio técnico oficial. La batería y la pantalla son las piezas que más se cambian.",
        "Que un móvil sea fácil de reparar alarga su vida útil y reduce residuos. También abarata el arreglo, porque no hace falta cambiar el teléfono entero por un fallo pequeño.",
        "Antes de abrir un dispositivo conviene revisar la garantía y usar piezas compatibles. Si no tienes experiencia, un taller de confianza sigue siendo la opción más segura."
      ]
    },
    en: {
      titulo: "What changes when a phone is easier to repair",
      resumen: "Battery, parts and years of use: the keys to understanding a repair.",
      entradilla: "Replacing the battery or the screen at home is no longer so unusual.",
      texto: [
        "More and more manufacturers publish guides and sell parts so phones can be repaired outside the official service. The battery and the screen are the parts replaced most often.",
        "An easy-to-repair phone lasts longer and creates less waste. Repairs also get cheaper, because a small fault no longer means buying a whole new phone.",
        "Before opening a device, check the warranty and use compatible parts. If you have no experience, a trusted repair shop is still the safest option."
      ]
    }
  },
  {
    id: "google-fiable",
    categoria: "empresas",
    empresa: "Google",
    fecha: "2026-11-27T17:00:00",
    etiquetas: ["buscadores", "ia", "desinformacion"],
    es: {
      titulo: "Google y el reto de encontrar información fiable",
      resumen: "Por qué importa conocer de dónde sale una respuesta antes de compartirla.",
      entradilla: "Las respuestas automáticas son rápidas, pero no siempre dicen de dónde vienen.",
      texto: [
        "Los buscadores muestran cada vez más respuestas resumidas en lugar de una lista de enlaces. Es cómodo, pero hace más difícil saber qué fuente hay detrás de cada dato.",
        "Para comprobar una información basta con abrir el enlace original, mirar la fecha y ver quién lo publica. Si dos fuentes independientes dicen lo mismo, la noticia es más fiable.",
        "Compartir sin revisar ayuda a que se extiendan errores. Dedicar un minuto a comprobar la fuente es un buen hábito, sobre todo con temas de salud o de dinero."
      ]
    },
    en: {
      titulo: "Google and the challenge of finding reliable information",
      resumen: "Why it matters to know where an answer comes from before sharing it.",
      entradilla: "Automatic answers are fast, but they don't always say where they come from.",
      texto: [
        "Search engines increasingly show summarised answers instead of a list of links. It is convenient, but it makes it harder to know which source is behind each fact.",
        "To check a piece of information, open the original link, look at the date and see who published it. If two independent sources say the same thing, the news is more reliable.",
        "Sharing without checking helps mistakes spread. Spending a minute on the source is a good habit, especially for health or money topics."
      ]
    }
  },
  {
    id: "asistentes-ia",
    categoria: "ia",
    empresa: "OpenAI",
    fecha: "2026-11-27T16:00:00",
    etiquetas: ["ia", "asistentes"],
    es: {
      titulo: "Cómo entender los asistentes de IA sin tecnicismos",
      resumen: "Qué pueden hacer, en qué se equivocan y cuándo conviene revisar sus respuestas.",
      entradilla: "Una guía corta para usar un asistente sin perderse en palabras técnicas.",
      texto: [
        "Un asistente de IA es un programa que entiende preguntas escritas y responde con texto. Sirve para resumir, explicar un concepto o dar ideas para empezar un trabajo.",
        "Sus respuestas suenan seguras aunque a veces no sean correctas. Por eso conviene pedirle fuentes y revisar los datos importantes, como fechas, nombres o cifras.",
        "Funciona mejor con instrucciones claras: qué quieres, para quién es y qué longitud debe tener. Cuanto más concreta es la pregunta, más útil suele ser la respuesta."
      ]
    },
    en: {
      titulo: "Understanding AI assistants without the jargon",
      resumen: "What they can do, where they get it wrong and when to double-check their answers.",
      entradilla: "A short guide to using an assistant without getting lost in technical words.",
      texto: [
        "An AI assistant is a program that understands written questions and answers with text. It is useful to summarise, explain a concept or get ideas to start a piece of work.",
        "Its answers sound confident even when they are not correct. That's why you should ask for sources and check important details such as dates, names or figures.",
        "It works best with clear instructions: what you want, who it is for and how long it should be. The more specific the question, the more useful the answer."
      ]
    }
  },
  {
    id: "plegables",
    categoria: "dispositivos",
    empresa: "Samsung",
    fecha: "2026-10-21T10:00:00",
    etiquetas: ["moviles"],
    es: {
      titulo: "Los móviles plegables buscan su sitio",
      resumen: "Son más resistentes que hace unos años, pero el precio sigue siendo la gran barrera.",
      entradilla: "Pantallas que se doblan y bisagras más fuertes: qué ha mejorado y qué falta.",
      texto: [
        "Los móviles plegables han mejorado mucho: las bisagras aguantan más y la marca del pliegue casi no se ve. Aun así, siguen siendo bastante más caros que un móvil normal.",
        "Su ventaja es tener una pantalla grande que cabe en el bolsillo. Para leer o ver vídeos en el trayecto es cómodo, aunque pesan algo más.",
        "Si estás pensando en comprar uno, revisa la garantía de la pantalla y cuánto cuesta repararla."
      ]
    },
    en: {
      titulo: "Foldable phones look for their place",
      resumen: "They are tougher than a few years ago, but price is still the big barrier.",
      entradilla: "Screens that fold and stronger hinges: what has improved and what is missing.",
      texto: [
        "Foldable phones have improved a lot: hinges last longer and the crease is barely visible. Even so, they are still much more expensive than a regular phone.",
        "Their advantage is a large screen that fits in your pocket. It is comfortable for reading or watching videos on the commute, although they are a bit heavier.",
        "If you are thinking of buying one, check the screen warranty and how much a repair costs."
      ]
    }
  },
  {
    id: "gafas-inteligentes",
    categoria: "dispositivos",
    empresa: "Meta",
    fecha: "2026-10-08T09:30:00",
    etiquetas: ["wearables", "ia", "privacidad"],
    es: {
      titulo: "Gafas inteligentes: qué pueden hacer hoy",
      resumen: "Hacer fotos, escuchar música y preguntar a un asistente sin sacar el móvil.",
      entradilla: "Parecen gafas normales, pero llevan cámara, altavoces y micrófono.",
      texto: [
        "Las gafas inteligentes actuales permiten hacer fotos, escuchar música y hablar con un asistente de voz. La mayoría todavía no muestran imágenes delante de los ojos.",
        "La cámara plantea dudas de privacidad, porque las personas de alrededor no siempre saben que se está grabando. Por eso llevan una luz que se enciende al grabar.",
        "Por ahora son un complemento del móvil más que un sustituto."
      ]
    },
    en: {
      titulo: "Smart glasses: what they can do today",
      resumen: "Take photos, listen to music and ask an assistant without taking out your phone.",
      entradilla: "They look like normal glasses, but they have a camera, speakers and a microphone.",
      texto: [
        "Today's smart glasses can take photos, play music and talk to a voice assistant. Most of them still don't show images in front of your eyes.",
        "The camera raises privacy concerns, because people nearby don't always know they are being recorded. That's why they have a light that turns on while recording.",
        "For now they are an add-on to the phone rather than a replacement."
      ]
    }
  },
  {
    id: "nube",
    categoria: "empresas",
    empresa: "Amazon",
    fecha: "2026-09-24T12:00:00",
    etiquetas: ["nube"],
    es: {
      titulo: "Por qué tantas webs dependen de la misma nube",
      resumen: "Cuando un gran proveedor falla, muchas aplicaciones dejan de funcionar a la vez.",
      entradilla: "Qué es la nube y por qué una caída puede afectar a medio internet.",
      texto: [
        "Muchas empresas no tienen servidores propios: alquilan espacio en la nube a unos pocos proveedores muy grandes. Así ahorran costes y pueden crecer rápido.",
        "El problema es que, si uno de esos proveedores tiene un fallo, cientos de webs y aplicaciones se caen al mismo tiempo.",
        "Algunas empresas reparten sus servicios entre varias nubes para que un fallo no las deje sin servicio."
      ]
    },
    en: {
      titulo: "Why so many websites depend on the same cloud",
      resumen: "When a big provider fails, many apps stop working at the same time.",
      entradilla: "What the cloud is and why one outage can affect half the internet.",
      texto: [
        "Many companies don't have their own servers: they rent space in the cloud from a few very large providers. This saves money and lets them grow quickly.",
        "The problem is that when one of those providers has a fault, hundreds of websites and apps go down at the same time.",
        "Some companies spread their services across several clouds so that one failure doesn't leave them offline."
      ]
    }
  },
  {
    id: "chips-ia",
    categoria: "empresas",
    empresa: "Nvidia",
    fecha: "2026-09-10T08:00:00",
    etiquetas: ["chips", "ia"],
    es: {
      titulo: "Los chips para IA, explicados en pocas palabras",
      resumen: "Por qué unos procesadores pensados para videojuegos acabaron moviendo la inteligencia artificial.",
      entradilla: "Hacer muchas cuentas pequeñas a la vez es justo lo que necesita la IA.",
      texto: [
        "Las tarjetas gráficas se crearon para dibujar videojuegos, y para eso hacen miles de cálculos pequeños al mismo tiempo. Resulta que entrenar una IA necesita exactamente eso.",
        "Por eso las empresas que fabrican estos chips se han convertido en algunas de las más valiosas del mundo.",
        "La demanda es tan alta que muchos centros de datos esperan meses para recibir chips nuevos."
      ]
    },
    en: {
      titulo: "AI chips, explained in a few words",
      resumen: "Why processors designed for video games ended up powering artificial intelligence.",
      entradilla: "Doing lots of small calculations at once is exactly what AI needs.",
      texto: [
        "Graphics cards were made to draw video games, and to do that they run thousands of small calculations at the same time. It turns out that training an AI needs exactly that.",
        "That's why the companies making these chips have become some of the most valuable in the world.",
        "Demand is so high that many data centres wait months to receive new chips."
      ]
    }
  }
];
