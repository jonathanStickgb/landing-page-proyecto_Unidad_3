# Sistema de diseño — Java & AI Day Boyacá 2026

**Entregable 3.3 · Fase 1** · Proyecto Final, landing page del evento (UPTC Tunja)

> **Herramienta de IA usada:** los snippets de la Fase 2 se generan con **Claude** (Anthropic), no con Google AI Studio / Gemini. Esto fue acordado previamente con el profesor. Por eso el "prompt maestro" de este documento está redactado para Claude y se envía al inicio de cada sesión de generación.

El sistema define el lenguaje visual y técnico compartido por toda la landing. Todo lo que aquí se describe existe en el código: los tokens están en [`styles.css`](../styles.css) (`:root`) y la lógica de los módulos en [`script.js`](../script.js).

---

## 1. Design tokens

Definidos como *custom properties* CSS en `:root`. Son **19**, con su valor real. Los cuatro tokens de texto y de acento claro (`--color-text-soft`, `--color-text-faint`, `--color-text-bright` y `--color-java-orange-light`) se añadieron en la revisión final del proyecto (entregable 3.4) al sustituir los colores escritos a mano en `index.html`.

| Token | Valor | Uso |
|---|---|---|
| `--bg-espresso` | `#0a0705` | Fondo principal de la página (negro cálido). |
| `--bg-card` | `#120d0a` | Fondo de tarjetas y bloques elevados. |
| `--bg-card-elevated` | `#1a130e` | Fondo de elementos sobre una tarjeta (items, filas). |
| `--color-bg-alt` | `#0d0906` | Fondo alterno para separar secciones consecutivas. |
| `--color-java-orange` | `#f89820` | Color de acento principal: botones, enlaces, énfasis, hover. |
| `--color-ai-green` | `#00e676` | Acento secundario ("IA"): estados correctos, títulos de tarjeta, bordes decorativos. |
| `--color-java-blue` | `#5382a1` | Acento terciario, usado en etiquetas y detalles informativos. |
| `--color-text-main` | `#fbf7f2` | Texto principal sobre fondo oscuro. |
| `--color-text-muted` | `#c4b5a5` | Texto secundario, descripciones y párrafos largos. |
| `--color-text-soft` | `#d1c2b2` | Texto de párrafos del hero, etiquetas de formulario y filas de tabla, un tono más claro que el texto secundario. |
| `--color-text-faint` | `#a8998a` | Texto terciario: etiquetas en mayúsculas, unidades de la cuenta regresiva y datos de apoyo. |
| `--color-text-bright` | `#f4efe8` | Color de texto base del `<body>`, del logotipo y del botón del menú móvil. |
| `--color-java-orange-light` | `#ffaa3b` | Variante clara del naranja: estado *hover* de los botones de acción y tramo intermedio del degradado del título. |
| `--color-border` | `rgba(248,152,32,.18)` | Borde sutil de tarjetas y separadores de sección. |
| `--font-heading` | `'Plus Jakarta Sans', system-ui, sans-serif` | Títulos y texto de lectura. |
| `--font-mono` | `'JetBrains Mono', ui-monospace, monospace` | Etiquetas, tickets, código y detalles "de editor". |
| `--spacing-base` | `1.5rem` | Unidad base de espaciado. Los demás espacios son múltiplos (`calc(var(--spacing-base) * 2)`). |
| `--border-radius` | `1rem` | Radio de esquinas de tarjetas y contenedores. |
| `--transition-speed` | `0.3s` | Duración estándar de transiciones (hover, apertura). |

### Equivalencia con los roles genéricos
Los nombres del proyecto describen la identidad del evento (Java y IA) en vez de roles genéricos. Esta tabla muestra a qué rol corresponde cada uno:

| Rol genérico | Token del proyecto |
|---|---|
| `--color-primary` | `--color-java-orange` |
| `--color-secondary` | `--color-java-blue` |
| `--color-accent` | `--color-ai-green` |
| `--color-text` | `--color-text-main` |
| `--color-bg` | `--bg-espresso` |
| `--font-heading` | `--font-heading` |
| `--font-body` | `--font-heading` (la landing usa una sola familia sans para títulos y lectura) |
| `--spacing-base` · `--border-radius` · `--transition-speed` | los mismos nombres |

---

## 2. Convención de nomenclatura CSS

```
lp-[componente]__[elemento]--[modificador]
```

| Parte | Significado | Ejemplo |
|---|---|---|
| `lp-` | Prefijo del proyecto (*landing page*). Evita choques con otras clases. | `lp-` |
| `[componente]` | El bloque independiente. | `lp-card`, `lp-faq`, `lp-stats` |
| `__[elemento]` | Una pieza interna del componente. | `lp-card__title`, `lp-faq__question` |
| `--[modificador]` | Una variante o estado. | `lp-section--alt`, `lp-faq__item--open` |

**Reglas**
1. Todo en minúsculas, con palabras separadas por guion (`kebab-case`).
2. El doble guion bajo `__` separa componente de elemento, y el doble guion `--` separa el modificador. Así se distingue de un nombre compuesto (`lp-cupos` es un componente, no `lp` + `cupos`).
3. Los estilos nunca dependen de `id`. Los `id` quedan para anclas y para que el JS encuentre el componente.
4. Los colores, fuentes y espacios salen **siempre** de los tokens (`var(--…)`), nunca de valores escritos a mano.
5. Cada componente JS vive en una función de ejecución inmediata (IIFE) con namespace `LP[Componente]`, y no deja variables globales.

**Lógica:** un nombre debe decir de qué componente es una clase y qué papel cumple, sin leer el HTML. Ya existen ejemplos en el proyecto: `lp-card`, `lp-card__title`, `lp-section--alt`, `lp-grid--3`.

---

## 3. Prompt maestro de contexto

Texto que se envía a Claude **al inicio de cada sesión nueva** de generación de snippets:

```text
Vas a generar componentes ("snippets") para la landing page del evento
"Java & AI Day Boyacá 2026" (UPTC Tunja, 4 y 5 de diciembre de 2026). La estética
es de editor de código en tema oscuro, con acentos naranja (Java) y verde (IA).

RESTRICCIONES TÉCNICAS (obligatorias)
- HTML5 semántico, CSS3 y JavaScript ES6+ puros. SIN frameworks ni librerías
  (nada de React, jQuery, Bootstrap ni Tailwind) y sin CDN.
- Mobile-first: estilos base para 375 px y mejoras con @media (min-width: …).
- Todos los colores, fuentes, espaciados, radios y transiciones deben salir de las
  CSS custom properties de abajo, usadas con var(--nombre). No escribas valores
  de color a mano.
- Nombres de clase con la convención lp-[componente]__[elemento]--[modificador],
  en minúsculas y kebab-case (ej.: lp-card__title, lp-section--alt).
- JavaScript encapsulado en una IIFE con namespace LP[Componente] y 'use strict'.
  Sin variables globales ni manejadores inline (onclick=…); usa addEventListener.
- Accesible: roles y atributos ARIA cuando haga falta, navegación con teclado,
  foco visible y soporte de prefers-reduced-motion.
- La consola del navegador debe quedar sin errores ni advertencias.

TOKENS DISPONIBLES (ya definidos en :root; no los redefinas)
--bg-espresso: #0a0705          fondo principal
--bg-card: #120d0a              fondo de tarjetas
--bg-card-elevated: #1a130e     fondo de elementos sobre tarjeta
--color-bg-alt: #0d0906         fondo alterno de sección
--color-java-orange: #f89820    acento principal
--color-ai-green: #00e676       acento secundario
--color-java-blue: #5382a1      acento terciario
--color-text-main: #fbf7f2      texto principal
--color-text-muted: #c4b5a5     texto secundario
--color-text-soft: #d1c2b2      texto de lectura sobre tarjetas
--color-text-faint: #a8998a     texto terciario y notas
--color-text-bright: #f4efe8    texto destacado
--color-java-orange-light: #ffaa3b  naranja claro (hover)
--color-border: rgba(248,152,32,.18)  bordes sutiles
--font-heading: 'Plus Jakarta Sans', system-ui, sans-serif
--font-mono: 'JetBrains Mono', ui-monospace, monospace
--spacing-base: 1.5rem
--border-radius: 1rem
--transition-speed: 0.3s

FORMATO DE RESPUESTA
Entrega tres bloques de código separados y etiquetados: HTML, CSS y JS. Sin
explicaciones largas: al final, una lista breve de los tokens que usaste. Si algo
del pedido es ambiguo, haz una pregunta antes de generar.
```

---

## 4. Inventario de snippets

Los 4 componentes son funcionalmente distintos y no repiten ninguno que ya exista en la página (menú móvil, cuenta regresiva, modal de registro y tarjetas de testimonios).

| # | Componente | Tipo | Función en la landing | Clase contenedora | Encapsulación JS |
|---|---|---|---|---|---|
| 1 | Estadísticas animadas | Presentación visual | Muestra cifras del evento (ponentes, horas, cupos, días) con contadores que suben al entrar en pantalla. | `.lp-stats` | IIFE `LPStats` |
| 2 | Preguntas frecuentes (acordeón) | Interacción | Resuelve dudas de asistencia, acreditación y modalidad; solo un ítem abierto a la vez. | `.lp-faq` | IIFE `LPFaq` |
| 3 | Barra de cupos | Conversión | Barra de progreso de acreditaciones frente a la capacidad, con un llamado a registrarse. | `.lp-cupos` | IIFE `LPCupos` |
| 4 | Progreso de lectura y botón "subir" | Navegación / utilidad | Barra fija que indica cuánto se ha leído la página y botón para volver arriba. | `.lp-progress` y `.lp-totop` | IIFE `LPScroll` |

**Nota sobre Tailwind.** El resto de la landing usa Tailwind por CDN para la maquetación. Los 4 snippets **no lo usan**: están escritos en CSS puro con los tokens, para cumplir la restricción "sin frameworks" y mantenerse independientes del resto. Además, los colores de Tailwind (`java-orange`, `ai-green`, `espresso`, `soft`, `faint`…) no son valores propios: la configuración de `index.html` los lee de estos mismos tokens con `color-mix(in srgb, var(--token) …)`, que conserva los modificadores de opacidad (`border-java-orange/30`). Así existe **una sola fuente de verdad** para los colores y la paleta se cambia en un único lugar.
