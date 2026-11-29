# Entregable 3.3 · Fase 2 — Evidencia de los snippets

**IA utilizada:** Claude (Anthropic), acordado previamente con el profesor, en lugar de Google AI Studio / Gemini.
**Sistema de diseño de referencia:** [`sistema-de-diseno.md`](sistema-de-diseno.md)

> **Nota de proceso.** El *prompt maestro* (sección 3 del sistema de diseño) no se envió como mensaje independiente en esta sesión de generación; sus restricciones técnicas están repetidas en el elemento **Detalles técnicos** de cada prompt CREDA.
>
> **Etiquetas CREDA usadas:** **C**ontexto · **R**ol · **E**stilo visual · **D**etalles técnicos · **A**cción.
> **Etapas AVIA usadas:** **A**nalizar · **V**erificar · **I**ntervenir · **A**justar.

---

## Snippet 1 · Estadísticas animadas (`.lp-stats`)

| Dato | Valor |
|---|---|
| Tipo | Presentación visual |
| Ubicación | Entre `#valor` y `#ponentes` en `index.html` |
| Archivos | `index.html` (HTML) · `styles.css` (bloque "Snippet 1") · `script.js` (`LPStats`) |

### 1. Prompt CREDA (textual)

```text
CONTEXTO
Estoy construyendo la landing page del evento "Java & AI Day Boyacá 2026"
(UPTC Tunja, 4 y 5 de diciembre de 2026), un congreso gratuito sobre Java e
inteligencia artificial para estudiantes, docentes y profesionales. La página ya
tiene secciones de inicio, "Tres razones para ser parte" (#valor), ponentes,
agenda, alianzas, equipo y testimonios. Necesito un componente nuevo de
presentación visual: una franja de estadísticas del evento, que irá entre la
sección #valor y la sección #ponentes. Su objetivo es transmitir en un vistazo
la escala y el valor del evento.

ROL
Actúa como ingeniero front-end senior especialista en HTML5, CSS3 y JavaScript
ES6+ sin frameworks, con experiencia en componentes accesibles y animaciones
ligeras que no afectan el rendimiento.

ESTILO VISUAL
Tema oscuro con estética de editor de código. Fondo de la franja con
var(--color-bg-alt); cada tarjeta con var(--bg-card), borde de 1px con
var(--color-border), radio var(--border-radius) y padding basado en
var(--spacing-base). Los números en var(--font-mono), grandes, en
var(--color-java-orange); los textos descriptivos en var(--font-heading) con
var(--color-text-muted); un detalle decorativo en var(--color-ai-green). Al pasar
el cursor, el borde cambia a var(--color-java-orange) con transición de
var(--transition-speed). No uses ningún color escrito a mano.

DETALLES TÉCNICOS
- HTML semántico: <section class="lp-stats" id="estadisticas"
  aria-labelledby="estadisticas-titulo"> con un título accesible y una lista (<ul>)
  de cuatro tarjetas.
- Nombres de clase con la convención lp-[componente]__[elemento]--[modificador]
  (ej.: lp-stats__item, lp-stats__number, lp-stats__label).
- Mobile-first: una columna en 375 px, dos columnas desde 640 px y cuatro desde
  1024 px, con CSS Grid.
- JavaScript en una IIFE con namespace LPStats y 'use strict'. Los contadores
  suben de 0 al valor final en ~1,5 s con requestAnimationFrame, y se activan UNA
  sola vez cuando la franja entra en pantalla, usando IntersectionObserver. El valor
  final y el sufijo se leen de atributos data-* (data-target, data-suffix).
- Accesibilidad: el valor final debe estar presente en el HTML como texto, para
  lectores de pantalla y sin JavaScript; respeta prefers-reduced-motion (si está
  activo, muestra el valor final sin animar).
- Sin librerías, sin Tailwind, sin CDN, sin variables globales ni onclick inline.
  La consola debe quedar sin errores ni advertencias.

ACCIÓN
Genera el componente con estas cuatro cifras reales del evento:
  2    Días de evento (4 y 5 de diciembre)
  3    Ponentes invitados
  2    Modalidades (presencial y streaming)
  100% Gratuito (acreditación sin costo)
Entrega tres bloques de código separados y etiquetados (HTML, CSS y JS), sin
explicaciones largas. Al final, lista los tokens var(--…) que usaste.
```

### 2. Registro del ciclo AVIA

**A — Analizar (antes de ejecutar).** Revisión del código generado:
- El número animado tiene `aria-hidden="true"` y cada tarjeta incluye un texto accesible oculto (`.lp-stats__sr`, p. ej. "100 %") para que un lector de pantalla no lea valores intermedios como "37%".
- El valor final está escrito en el HTML. El JS solo lo pone en 0 al iniciar si hay animación; con `prefers-reduced-motion` o sin `IntersectionObserver`, el componente retorna sin tocar el texto.
- El observador se desconecta tras la primera activación, así que la animación ocurre una sola vez.
- No hay colores escritos a mano: el bloque CSS usa **12 tokens** (`--bg-card`, `--border-radius`, `--color-ai-green`, `--color-bg-alt`, `--color-border`, `--color-java-orange`, `--color-text-main`, `--color-text-muted`, `--font-heading`, `--font-mono`, `--spacing-base`, `--transition-speed`).

**V — Verificar (ejecución).**
- `node --check script.js`: sin errores de sintaxis.
- Consola de DevTools al cargar la página: **sin errores**. Solo aparece la advertencia `cdn.tailwindcss.com should not be used in production`, que ya existía **antes** del snippet y viene del resto de la página (no del componente).
- Diseño: 4 columnas en escritorio; radio 16 px; fondo de sección `rgb(13, 9, 6)` (= `--color-bg-alt`).
- Lógica de los contadores, probada con sustitutos de `requestAnimationFrame` e `IntersectionObserver`: inicio `0, 0, 0, 0%` → final `2, 3, 2, 100%`; el observador se desconecta una vez.
- **Limitación:** en el navegador integrado usado para esta prueba la animación real no pudo verse (la pestaña no pintaba cuadros). Debe confirmarse a ojo en un navegador normal.

**I — Intervenir.** No hubo errores de código que corregir, por lo que **no se necesitaron prompts de corrección** en esta iteración.

**A — Ajustar el prompt base.** Sin cambios necesarios para este componente. Para los siguientes se conserva la restricción de dejar el valor final en el HTML.

### 3. Verificación de integración (captura de DevTools)
> **Pendiente:** captura de la consola (F12 → Console) en un navegador normal, tras cargar la página con el snippet integrado.

### 4. Verificación de sistema (≥ 3 tokens)
Usa **12** de los 15 tokens definidos en la Fase 1 (lista arriba). No contiene ningún valor de color escrito a mano.

---

## Snippet 2 · Preguntas frecuentes (`.lp-faq`)

| Dato | Valor |
|---|---|
| Tipo | Interacción (acordeón accesible) |
| Ubicación | Después de `#testimonios`, antes del aviso legal y de `#gestion-administrador` |
| Archivos | `index.html` (HTML) · `styles.css` (bloque "Snippet 2") · `script.js` (`LPFaq`) |

### 1. Prompt CREDA (textual)

```text
CONTEXTO
Sigo construyendo la landing page del evento "Java & AI Day Boyacá 2026"
(UPTC Tunja, 4 y 5 de diciembre de 2026, Auditorio Paraninfo San Jerónimo).
La página ya tiene inicio, razones para asistir (#valor), estadísticas
(#estadisticas), ponentes, agenda, alianzas, equipo y testimonios. Necesito un
componente de interacción: una sección de preguntas frecuentes en formato
acordeón, que irá después de la sección #testimonios y antes de
#gestion-administrador. Su objetivo es resolver dudas de asistencia y acreditación
sin que la persona tenga que escribir a nadie.

ROL
Actúa como ingeniero front-end senior especialista en HTML5, CSS3 y JavaScript
ES6+ sin frameworks, con experiencia en el patrón de acordeón accesible de WAI-ARIA.

ESTILO VISUAL
Tema oscuro con estética de editor de código. Fondo de la sección con
var(--bg-espresso). Cada pregunta es una fila con var(--bg-card), borde de 1px con
var(--color-border) y radio var(--border-radius); el padding se basa en
var(--spacing-base). El texto de la pregunta usa var(--font-heading) con
var(--color-text-main); la respuesta usa var(--color-text-muted). El indicador
(un "+" que gira a "×" al abrir) y el borde del ítem abierto usan
var(--color-java-orange); el título pequeño de la sección va en var(--font-mono)
con var(--color-ai-green). El despliegue de la respuesta se anima con
var(--transition-speed). No uses ningún color escrito a mano.

DETALLES TÉCNICOS
- HTML semántico: <section class="lp-faq" id="preguntas-frecuentes"
  aria-labelledby="preguntas-titulo"> con un título <h2> y una lista de ítems.
  Cada ítem tiene un <h3> que contiene un <button> (la pregunta) y un <div>
  (la respuesta) con role="region".
- Atributos ARIA obligatorios: aria-expanded (true/false) y aria-controls en el
  botón; id en la respuesta y aria-labelledby apuntando al botón. La respuesta
  cerrada no debe poder enfocarse ni leerse (hidden o inert).
- Nombres de clase con la convención lp-[componente]__[elemento]--[modificador]
  (ej.: lp-faq__item, lp-faq__question, lp-faq__answer, lp-faq__item--open).
- Mobile-first: una columna de ancho completo, con un ancho máximo de 48rem
  centrado en pantallas grandes.
- JavaScript en una IIFE con namespace LPFaq y 'use strict'. Solo UN ítem abierto
  a la vez (al abrir uno, se cierra el anterior). Usa un único listener por
  delegación de eventos sobre el contenedor, no uno por botón.
- Teclado: Enter y Espacio alternan el ítem (comportamiento nativo del <button>);
  además, las flechas arriba/abajo mueven el foco entre preguntas, y Inicio/Fin
  van a la primera y a la última.
- Sin JavaScript, todas las respuestas deben seguir siendo legibles (mejora
  progresiva). Respeta prefers-reduced-motion (sin animación si está activo).
- Sin librerías, sin Tailwind, sin CDN, sin variables globales ni onclick inline.
  La consola debe quedar sin errores ni advertencias.

ACCIÓN
Genera el acordeón con estas 5 preguntas y respuestas, tomadas de la información
real de la página (no inventes datos):
1. ¿Tiene costo asistir? — No. El registro y la acreditación son gratuitos.
2. ¿Cuándo y dónde se realiza? — El 4 y 5 de diciembre de 2026 en el Auditorio
   Paraninfo San Jerónimo de la UPTC, en Tunja.
3. ¿Puedo asistir si no estoy en Tunja? — Sí. Hay modalidad presencial (450 cupos
   en el Paraninfo) y modalidad streaming en HD.
4. ¿Recibiré certificado? — Sí. El certificado se entrega en la clausura del evento.
5. ¿Cómo me acredito? — Con el botón "Registrar Acreditación Gratuita": completas
   el formulario, aceptas el tratamiento de datos y recibes un número de ticket.
Entrega tres bloques de código separados y etiquetados (HTML, CSS y JS), sin
explicaciones largas. Al final, lista los tokens var(--…) que usaste.
```

### 2. Registro del ciclo AVIA

**A — Analizar (antes de ejecutar).** Revisión del código generado:
- *Mejora progresiva:* el HTML trae todas las respuestas visibles y `aria-expanded="true"`, coherente con un navegador sin JavaScript. El JS cierra todo al iniciar y añade la clase `lp-faq--js`; solo entonces el CSS pliega las respuestas.
- *Accesibilidad:* cada botón tiene `aria-expanded` y `aria-controls`; cada respuesta tiene `role="region"` y `aria-labelledby`. Las respuestas cerradas llevan `inert` (no enfocables ni leídas) y `visibility: hidden`.
- *Animación:* se pliega con `grid-template-rows` (0fr ↔ 1fr) en vez de `max-height`, así no hay que fijar una altura. El contenido interno lleva `overflow: hidden` para que la fila pueda colapsar a 0.
- *Eventos:* un `click` y un `keydown`, ambos por delegación sobre la lista (no un listener por botón).
- *Tokens:* el bloque CSS usa **12 tokens** y ningún color escrito a mano.

**V — Verificar (ejecución).**
- `node --check script.js`: sin errores de sintaxis.
- Consola de DevTools: **sin errores**.
- Estado inicial con JS: 5 ítems cerrados (`aria-expanded="false"`, `inert`).
- Clic: abrir la pregunta 2 → solo la 2 queda abierta; abrir la 4 → la 2 se cierra y queda solo la 4; clic en la 4 de nuevo → todas cerradas; clic fuera de un botón → sin cambios.
- Teclado: `ArrowDown` mueve el foco 0→1→2; `End` va a la última (4); `ArrowDown` desde la última vuelve a la primera (0); `ArrowUp` desde la primera va a la última (4); `Home` vuelve a la primera.
- ARIA: los 5 pares botón/respuesta cumplen `aria-controls` ↔ `id`, `aria-labelledby` y `role="region"`.
- Sin JavaScript (se quita la clase `lp-faq--js`): las 5 respuestas pasan a `visible` con altura 47–69 px. Con JavaScript cerradas: `hidden` y altura 0.
- Ancho máximo del contenedor: 768 px (= 48 rem). Fondo `rgb(10, 7, 5)` (= `--bg-espresso`).
- **Limitación:** la animación visual del despliegue no pudo observarse en el navegador integrado usado para la prueba, porque no pinta cuadros. Debe confirmarse a ojo en un navegador normal.

**I — Intervenir.** No hubo errores de código que corregir, por lo que **no se necesitaron prompts de corrección**.

**A — Ajustar el prompt base.** Sin cambios necesarios para este componente.

### 3. Verificación de integración (captura de DevTools)
> **Pendiente:** captura de la consola (F12 → Console) en un navegador normal, tras cargar la página con el snippet integrado.

### 4. Verificación de sistema (≥ 3 tokens)
Usa **12** de los 15 tokens definidos en la Fase 1: `--bg-card`, `--bg-espresso`, `--border-radius`, `--color-ai-green`, `--color-border`, `--color-java-orange`, `--color-text-main`, `--color-text-muted`, `--font-heading`, `--font-mono`, `--spacing-base` y `--transition-speed`. No contiene ningún valor de color escrito a mano.

---
## Snippet 3 · Barra de cupos (`.lp-cupos`)

| Dato | Valor |
|---|---|
| Tipo | Conversión (barra de progreso + llamada a la acción) |
| Ubicación | Después de `#testimonios` y antes de `#preguntas-frecuentes` |
| Archivos | `index.html` (HTML) · `styles.css` (bloque "Snippet 3") · `script.js` (`LPCupos`) |

> **Dato que mantener.** `data-registrados` en `index.html` (hoy **7**) es el número de cupos presenciales reservados, indicado por la estudiante. Debe actualizarse con el valor real antes de publicar. Consulta: `SELECT COUNT(*) FROM mariab.attendees WHERE attendance_type='presencial' AND status<>'cancelado';`
>
> **Sobre el prompt.** En el prompt enviado, la `N` quedó literal en dos líneas (`data-registrados="N"` y "N de 450 cupos reservados"); la línea de ACCIÓN "Cupos reservados: 7" indicó el valor. Se tomó **N = 7**.

### 1. Prompt CREDA (textual, tal como se envió)

```text
CONTEXTO
Sigo construyendo la landing page del evento "Java & AI Day Boyacá 2026"
(UPTC Tunja, 4 y 5 de diciembre de 2026, Auditorio Paraninfo San Jerónimo, con
450 cupos presenciales y también modalidad streaming). La página ya tiene
estadísticas (#estadisticas), preguntas frecuentes (#preguntas-frecuentes) y un
modal de registro (#registerModal) que se abre con cualquier elemento que tenga
el atributo data-open-modal="registerModal". Necesito un componente de
CONVERSIÓN: una barra de progreso de cupos presenciales con un botón que invite a
registrarse. Irá después de la sección #testimonios y antes de
#preguntas-frecuentes. Su objetivo es generar urgencia honesta y llevar a la
persona al formulario.

ROL
Actúa como ingeniero front-end senior especialista en HTML5, CSS3 y JavaScript
ES6+ sin frameworks, con experiencia en componentes de conversión accesibles y en
el rol ARIA progressbar.

ESTILO VISUAL
Tema oscuro con estética de editor de código. Fondo de la sección con
var(--color-bg-alt); una tarjeta central con var(--bg-card), borde de 1px con
var(--color-border), radio var(--border-radius) y padding basado en
var(--spacing-base). El título en var(--font-heading) con var(--color-text-main);
las cifras en var(--font-mono) con var(--color-java-orange); el texto de apoyo en
var(--color-text-muted). La pista de la barra usa var(--bg-card-elevated) y el
relleno un degradado de var(--color-java-orange) a var(--color-ai-green), con
transición de var(--transition-speed) o más lenta. El botón de llamada a la acción
usa var(--color-java-orange) de fondo. No uses ningún color escrito a mano.

DETALLES TÉCNICOS
- HTML semántico: <section class="lp-cupos" id="cupos" aria-labelledby="cupos-titulo">.
  La barra tiene role="progressbar" con aria-valuemin="0", aria-valuemax (la
  capacidad), aria-valuenow (los reservados) y aria-label descriptivo.
- Nombres de clase con la convención lp-[componente]__[elemento]--[modificador]
  (ej.: lp-cupos__bar, lp-cupos__fill, lp-cupos__cta, lp-cupos--casi-lleno).
- Los datos salen de atributos data-* de la sección: data-capacidad="450" y
  data-registrados="N". El JS calcula el porcentaje, valida los números (nunca
  menos de 0 ni más de 100 %, y sin dividir entre 0) y actualiza los textos y los
  atributos aria-valuenow.
- Si el porcentaje es 90 % o más, agrega el modificador lp-cupos--casi-lleno y
  cambia el mensaje a "¡Últimos cupos!". No uses urgencia falsa en otros casos.
- El botón "Reservar mi cupo" debe tener data-open-modal="registerModal" (el
  modal ya existe y escucha ese atributo por delegación; NO agregues otro
  listener ni onclick). Debajo, una línea: "También puedes asistir por streaming."
- Mobile-first: una columna en 375 px; la tarjeta se centra con un ancho máximo de
  40rem.
- JavaScript en una IIFE con namespace LPCupos y 'use strict'. El relleno se anima
  de 0 al porcentaje UNA sola vez al entrar en pantalla, con IntersectionObserver,
  y el ancho se controla con una custom property local (--lp-cupos-pct) leída en el
  CSS con calc().
- Sin JavaScript, el HTML debe mostrar el porcentaje correcto ya calculado (barra
  y texto). Respeta prefers-reduced-motion (sin animación si está activo).
- Sin librerías, sin Tailwind, sin CDN, sin variables globales ni onclick inline.
  La consola debe quedar sin errores ni advertencias.

ACCIÓN
Genera el componente con estos datos:
  Capacidad: 450 cupos presenciales
  Cupos reservados: 7
  Título: "Reserva tu cupo presencial"
  Texto de la barra: "N de 450 cupos reservados" y el porcentaje
  Botón: "Reservar mi cupo"
Calcula tú el porcentaje correcto con el valor de N y escríbelo en el HTML.
Entrega tres bloques de código separados y etiquetados (HTML, CSS y JS), sin
explicaciones largas. Al final, lista los tokens var(--…) que usaste.
```

### 2. Registro del ciclo AVIA

**A — Analizar (antes de ejecutar).**
- *ARIA:* la barra usa `role="progressbar"` con `aria-valuemin/max/now` y `aria-label`, que el JS mantiene sincronizados con los datos.
- *Datos:* se leen de `data-capacidad` y `data-registrados`; se validan (sin negativos, sin superar la capacidad, sin dividir entre 0).
- *Botón:* usa `data-open-modal="registerModal"`, el mecanismo existente por delegación; no agrega listeners ni `onclick`.
- *Animación:* la transición del relleno solo se activa con la clase `lp-cupos--js`; el ancho se controla con `--lp-cupos-pct`, una variable local del componente (no un token del sistema).
- *Sospecha anotada:* el porcentaje mostrado y la regla del 90 % podrían usar valores distintos (redondeado frente a exacto). Se comprobó en la etapa siguiente.

**V — Verificar (ejecución).**
- `node --check script.js`: sin errores. Consola de DevTools: **sin errores**.
- Orden en la página: `#testimonios` → `#cupos` → `#preguntas-frecuentes`.
- Casos probados (con un sustituto de `IntersectionObserver`, porque el navegador integrado no pinta cuadros):

| Entrada | Resultado inicial (antes de corregir) | Problema |
|---|---|---|
| 404 de 450 (89,8 %) | Texto "**90 %**" con el mensaje normal "Quedan 46 cupos…" | **Incoherencia:** el texto redondeaba hacia arriba, pero la regla de "últimos cupos" usaba el valor exacto. |
| Capacidad 0 | "**Quedan 0 cupos** presenciales disponibles." | **Engañoso:** con un dato inválido afirmaba que no quedaban cupos. |

- El resto de casos (7/450, 405/450, 450/450, 500/450, −5/450, "abc"/450) dieron resultados correctos desde el principio. El botón abrió el modal real de registro y no tiene `onclick` inline.

**I — Intervenir.** Se aplicaron dos correcciones. El prompt de corrección fue el siguiente (aplicado por Claude en la misma sesión, a partir de su propio análisis, sin que la estudiante lo enviara como mensaje aparte):

```text
Corrige dos problemas del componente lp-cupos:
(1) El porcentaje mostrado se redondea hacia arriba (404 de 450 = 89,8 % se ve
    como "90 %"), pero la regla de "últimos cupos" usa el valor exacto. Muestra el
    porcentaje truncado (Math.floor) y usa ese mismo valor para decidir el
    modificador lp-cupos--casi-lleno, para que nunca se diga "90 %" sin serlo.
(2) Con capacidad 0 o inválida, el mensaje dice "Quedan 0 cupos disponibles".
    En ese caso muestra "Cupos por confirmar.".
Mantén todo lo demás igual y actualiza el porcentaje escrito en el HTML estático
para que coincida (7 de 450 → "1 %").
```

**Resultado tras corregir:** 404/450 → "89 %", mensaje normal; 405/450 → "90 %" y "¡Últimos cupos!"; capacidad 0 → "Cupos por confirmar."; 7/450 → "1 %" (también en el HTML sin JavaScript). Consola sin errores.

**A — Ajustar el prompt base.** Para los siguientes componentes que muestran porcentajes o cantidades, el prompt debe indicar explícitamente: *"redondea siempre hacia abajo; nunca muestres un valor mayor que el real, y define qué se muestra cuando el dato es inválido."*

### 3. Verificación de integración (captura de DevTools)
> **Pendiente:** captura de la consola (F12 → Console) en un navegador normal, tras cargar la página con el snippet integrado.

### 4. Verificación de sistema (≥ 3 tokens)
Usa **14** de los 15 tokens de la Fase 1: `--bg-card`, `--bg-card-elevated`, `--bg-espresso`, `--border-radius`, `--color-ai-green`, `--color-bg-alt`, `--color-border`, `--color-java-orange`, `--color-text-main`, `--color-text-muted`, `--font-heading`, `--font-mono`, `--spacing-base` y `--transition-speed`. Además define una variable local, `--lp-cupos-pct`, que no es un token de diseño. No contiene ningún color escrito a mano.

---
## Snippet 4 · Progreso de lectura y botón "subir" (`.lp-progress`, `.lp-totop`)

| Dato | Valor |
|---|---|
| Tipo | Navegación / utilidad |
| Ubicación | Al final del `<body>`, justo antes de `<script src="script.js">` (elementos `position: fixed`) |
| Archivos | `index.html` (HTML) · `styles.css` (bloque "Snippet 4") · `script.js` (`LPScroll`) |

### 1. Prompt CREDA (textual, tal como se envió)

```text
CONTEXTO
Sigo construyendo la landing page del evento "Java & AI Day Boyacá 2026"
(UPTC Tunja, 4 y 5 de diciembre de 2026). La página es larga: tiene inicio,
razones para asistir, estadísticas, ponentes, agenda, alianzas, equipo,
testimonios, cupos, preguntas frecuentes, aviso legal y un panel de
administrador, con una barra de navegación fija arriba. Necesito un componente de
NAVEGACIÓN / UTILIDAD con dos piezas: (1) una barra fina de progreso de lectura
fija en el borde superior, que indique cuánto de la página se ha recorrido, y
(2) un botón flotante "volver arriba" que aparece al avanzar y devuelve al inicio.
Se insertarán al final del <body>, justo antes de la etiqueta <script>.

ROL
Actúa como ingeniero front-end senior especialista en HTML5, CSS3 y JavaScript
ES6+ sin frameworks, con experiencia en rendimiento de eventos de scroll y en
accesibilidad de controles flotantes.

ESTILO VISUAL
Tema oscuro con estética de editor de código. La barra de progreso mide 3px de
alto, ocupa el ancho completo en el borde superior y su relleno es un degradado de
var(--color-java-orange) a var(--color-ai-green); la pista queda transparente. El
botón es un círculo de 2.75rem con fondo var(--color-java-orange), icono de flecha
hacia arriba en var(--bg-espresso), esquinas con var(--border-radius) máximo
(circular), separado de los bordes por var(--spacing-base). Aparece con
desvanecimiento y desplazamiento corto usando var(--transition-speed). Al pasar el
cursor sube 2px y gana una sombra con var(--color-java-orange). No uses ningún
color escrito a mano.

DETALLES TÉCNICOS
- HTML: <div class="lp-progress" aria-hidden="true"> con un hijo
  <div class="lp-progress__bar"> (es decorativo: no uses role="progressbar" porque
  los lectores de pantalla anunciarían cada cambio de scroll) y un
  <button type="button" class="lp-totop" aria-label="Volver al inicio de la página">
  con un icono SVG en línea (aria-hidden="true", currentColor).
- Nombres de clase con la convención lp-[componente]__[elemento]--[modificador]
  (ej.: lp-progress__bar, lp-totop--visible, lp-totop__icon).
- Ambos elementos son position: fixed. La barra debe quedar por encima de la barra
  de navegación fija, y el botón por debajo de los modales y ventanas emergentes de
  la página (usa z-index sin invadirlos). Respeta el área segura de móviles con
  env(safe-area-inset-bottom).
- JavaScript en una IIFE con namespace LPScroll y 'use strict'. UN solo listener de
  scroll (y uno de resize), ambos con { passive: true }, y limitados con
  requestAnimationFrame (una actualización por cuadro, con una bandera para no
  encolar varias).
- El porcentaje = scrollTop / (alturaTotal − alturaVentana). Controla que, si la
  página no tiene desplazamiento (denominador 0 o negativo), el resultado sea 0 y
  nunca NaN ni Infinity, y que quede siempre entre 0 y 100. El ancho de la barra se
  controla con la custom property local --lp-progress-pct leída en el CSS con
  calc(), sin tocar estilos inline distintos de esa variable.
- El botón aparece (modificador lp-totop--visible) cuando el scroll supera 400 px,
  y desaparece al volver por debajo. Cuando NO es visible debe estar fuera del
  orden de tabulación y no leerse (usa inert, o visibility: hidden más tabindex).
- Al pulsarlo: window.scrollTo({ top: 0 }) con behavior "smooth", salvo que el
  usuario tenga prefers-reduced-motion, y entonces "auto". Después mueve el foco al
  inicio de la página para no dejarlo en un botón que se oculta.
- Sin JavaScript, el botón no debe mostrarse y la barra queda en 0 sin romper el
  diseño. Debe funcionar con teclado (Enter y Espacio) y mostrar un foco visible.
- Sin librerías, sin Tailwind, sin CDN, sin variables globales ni onclick inline.
  No debe provocar desplazamiento horizontal ni saltos de diseño. La consola debe
  quedar sin errores ni advertencias.

ACCIÓN
Genera ambos elementos con estos valores:
  Umbral de aparición del botón: 400 px de scroll
  Alto de la barra: 3px
  Etiqueta accesible del botón: "Volver al inicio de la página"
Entrega tres bloques de código separados y etiquetados (HTML, CSS y JS), sin
explicaciones largas. Al final, lista los tokens var(--…) que usaste.
```

### 2. Registro del ciclo AVIA

**A — Analizar (antes de ejecutar).**
- *Capas (`z-index`):* la navegación fija y los tres modales de la página usan el mismo `z-50`. Por eso el botón va en `z-index: 40` (bajo los modales) y la barra en `51` (sobre la navegación). Consecuencia aceptada: la barra, de 3 px, también queda visible sobre el fondo oscuro de un modal abierto.
- *Accesibilidad:* la barra es decorativa (`aria-hidden="true"`, sin `role="progressbar"`). El botón es un `<button>` nativo con `aria-label`; su icono SVG lleva `aria-hidden`. Oculto, el botón tiene `inert` (también en el HTML inicial) y `visibility: hidden`.
- *Rendimiento:* un solo listener de scroll y uno de resize, ambos pasivos, y limitados con `requestAnimationFrame` y una bandera (`ticking`).
- *Casos límite del porcentaje:* se comprueba `scrollable > 0`, que el resultado sea finito y se acota entre 0 y 100 (rebotes de scroll en móviles).
- *Sin JavaScript:* el botón queda oculto por CSS y la barra en 0.
- *Redondeo:* no hay valores mostrados al usuario, así que no aplica el problema de redondeo del snippet 3.

**V — Verificar (ejecución).**
- `node --check script.js`: sin errores. Consola de DevTools: **sin errores**. Sin desplazamiento horizontal.
- Capas medidas: barra 51 · navegación 50 · modales 50 · botón 40.
- Se simuló el scroll (el navegador integrado de la prueba no desplaza la página) sobre una página de 7315 px y una ventana de 800 px:

| Scroll | Porcentaje | Botón |
|---|---|---|
| 0 | 0,00 | oculto, `inert` |
| 400 | 6,14 | oculto |
| 401 | 6,16 | **visible**, enfocable |
| mitad (3258) | 50,01 | visible |
| final (6515) | 100,00 | visible |
| rebote por encima (+300) | 100,00 (acotado) | visible |
| rebote negativo (−50) | 0,00 (acotado) | oculto |
| página sin scroll | 0,00 (sin NaN ni Infinity) | oculto |
| denominador 0 | 0,00 | oculto |

- 50 eventos de scroll seguidos producen **1** actualización.
- Clic: `scrollTo({ top: 0, behavior: "smooth" })` y el foco pasa a `#inicio` (que recibe `tabindex="-1"`). Con `prefers-reduced-motion` el comportamiento es `"auto"`.
- Aspecto del botón (con las transiciones desactivadas): `44×44 px`, circular (`max(16px, 50%)`), a `24px` de los bordes, fondo `rgb(248,152,32)` y flecha `rgb(10,7,5)`.
- **Hallazgo que resultó ser del entorno:** al medirlo con transiciones activas, el botón visible aparecía con `visibility: hidden`. No era un fallo del CSS: este navegador integrado no avanza las transiciones; con la transición desactivada el botón sale `visible` y con `opacity: 1`.
- **Limitaciones:** el desplazamiento y las transiciones reales no pudieron verse en el navegador integrado. Enter y Espacio no se simularon porque los eventos de teclado sintéticos no activan un `<button>`; funcionan de forma nativa en un navegador normal. Debe confirmarse a ojo.

**I — Intervenir.** No hubo errores de código que corregir, por lo que **no se necesitaron prompts de corrección** en este snippet.

**A — Ajustar el prompt base.** Sin cambios necesarios. El ajuste del snippet 3 (definir qué se muestra con datos inválidos) ya estaba incorporado en este prompt y se cumplió: el porcentaje nunca da NaN ni Infinity.

### 3. Verificación de integración (captura de DevTools)
> **Pendiente:** captura de la consola (F12 → Console) en un navegador normal, tras cargar la página con el snippet integrado.

### 4. Verificación de sistema (≥ 3 tokens)
Usa **6** de los 15 tokens de la Fase 1: `--bg-espresso`, `--border-radius`, `--color-ai-green`, `--color-java-orange`, `--spacing-base` y `--transition-speed`. Además define una variable local, `--lp-progress-pct`, que no es un token de diseño. No contiene ningún color escrito a mano.

---

## Pendientes de la estudiante antes de entregar
1. Capturas de DevTools (consola sin errores) de cada snippet, en un navegador normal.
2. Confirmar a ojo las animaciones: contadores (1), despliegue del acordeón (2), barra de cupos (3), barra de progreso y botón "subir" (4).
3. Actualizar `data-registrados` del snippet 3 con el número real de cupos reservados.
4. Medir Lighthouse Performance (objetivo: ≥ 65).
5. Confirmar con el profesor los nombres de las etiquetas CREDA y las etapas AVIA.
