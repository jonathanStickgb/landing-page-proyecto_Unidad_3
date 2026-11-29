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

## Snippet 2 · Preguntas frecuentes (`.lp-faq`) — pendiente
## Snippet 3 · Barra de cupos (`.lp-cupos`) — pendiente
## Snippet 4 · Progreso de lectura y botón "subir" (`.lp-progress`, `.lp-totop`) — pendiente
