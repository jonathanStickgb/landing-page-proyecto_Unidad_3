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
## Snippet 3 · Barra de cupos (`.lp-cupos`) — pendiente
## Snippet 4 · Progreso de lectura y botón "subir" (`.lp-progress`, `.lp-totop`) — pendiente
