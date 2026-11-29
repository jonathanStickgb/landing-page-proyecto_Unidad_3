# ☕🤖 Java & AI Day Boyacá 2026 — Landing Page

> Landing page oficial del evento **Java & AI Day Boyacá 2026**: dos jornadas presenciales en el Auditorio Paraninfo San Jerónimo de la **UPTC (Tunja)** sobre la JVM, Virtual Threads, LangChain4j, modelos multimodales y agentes autónomos. Permite conocer a los ponentes, consultar la agenda y registrar una acreditación gratuita.

[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-En%20l%C3%ADnea-success?style=for-the-badge&logo=github)](https://jonathanstickgb.github.io/landing-page-proyecto_Unidad_3/)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=flat-square&logo=html5&logoColor=white)](https://developer.mozilla.org/es/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=flat-square&logo=css3&logoColor=white)](https://developer.mozilla.org/es/docs/Web/CSS)
[![JavaScript](https://img.shields.io/badge/JavaScript-ES6%2B-F7DF1E?style=flat-square&logo=javascript&logoColor=black)](https://developer.mozilla.org/es/docs/Web/JavaScript)
[![Google AI Studio](https://img.shields.io/badge/Google-AI%20Studio-4285F4?style=flat-square&logo=google&logoColor=white)](https://aistudio.google.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat-square)](LICENSE)

🔗 **Sitio en vivo:** [https://jonathanstickgb.github.io/landing-page-proyecto_Unidad_3/](https://jonathanstickgb.github.io/landing-page-proyecto_Unidad_3/)

---

## 📸 Vista previa

![Captura de la landing page Java & AI Day Boyacá 2026 desplegada en GitHub Pages](docs/captura-landing.jpg)

---

## 📑 Tabla de contenido

- [Características](#-características)
- [Tecnologías utilizadas](#️-tecnologías-utilizadas)
- [Proceso de desarrollo (metodología de 5 fases)](#-proceso-de-desarrollo-metodología-de-5-fases)
- [Estructura del proyecto](#-estructura-del-proyecto)
- [Ejecución local](#-ejecución-local)
- [Despliegue en producción](#-despliegue-en-producción)
- [Instrucciones de personalización](#-instrucciones-de-personalización)
- [Gestión del proyecto](#-gestión-del-proyecto)
- [Créditos](#-créditos)
- [Licencia](#-licencia)

---

## ✨ Características

- **Hero con cuenta regresiva** en tiempo real hasta el inicio del evento (4 y 5 de diciembre de 2026).
- **Sección de ponentes** con animación *reveal-on-scroll* implementada con la API `IntersectionObserver`, con retrasos escalonados (retrasos calculados en JavaScript).
- **Agenda** del evento organizada por jornadas.
- **Sección "Organizan y Apoyan"** con tarjetas de borde punteado: UPTC, Boyacá Devs y Java User Group Colombia.
- **Equipo UPTC** responsable del proyecto.
- **Propuesta de valor y testimonios** con tres beneficios, características de la acreditación y comentarios de la comunidad.
- **Registro de acreditación gratuita** mediante formulario modal con validación, **autoguardado en `localStorage`** (claves `lp_jai2026_*`), restauración al recargar, **envío real por POST a Formspree**, limpieza del borrador tras enviar y mensaje de agradecimiento para el usuario ya convertido.
- **Aviso legal** de tratamiento de datos (Ley 1581 de 2012) y pie de página con contacto.
- **Panel de gestión de acreditaciones** (búsqueda, check-in, edición y eliminación de registros) conectado a la API y a la base de datos MariaDB, protegido con un token de administrador.
- **Cuatro componentes propios en CSS y JavaScript puros** (generados con IA y documentados en [`docs/fase2-snippets-evidencia.md`](docs/fase2-snippets-evidencia.md)): estadísticas animadas (`lp-stats`), preguntas frecuentes en acordeón accesible (`lp-faq`), barra de cupos presenciales (`lp-cupos`) y barra de progreso de lectura con botón "volver arriba" (`lp-progress`, `lp-totop`). Cada uno es una IIFE con su propio *namespace* (`LPStats`, `LPFaq`, `LPCupos`, `LPScroll`).
- **Sistema de diseño** con 19 *design tokens* CSS en `:root` y una convención de nombres `lp-[componente]__[elemento]--[modificador]` ([`docs/sistema-de-diseno.md`](docs/sistema-de-diseno.md)). Tailwind lee sus colores de esos mismos tokens, de modo que hay una sola fuente de verdad.
- **Tema visual Java & IA:** fondo espresso (`#0a0705`), acentos naranja Java (`#f89820`) y verde IA (`#00e676`), y una malla decorativa inspirada en un IDE (`.bg-code-grid`).
- **Diseño responsive** para móvil, tablet y escritorio.

---

## 🛠️ Tecnologías utilizadas

| Tecnología | Uso en el proyecto |
|---|---|
| **HTML5** | Estructura semántica (`header`, `main`, `section`, `footer`), metadatos SEO y Open Graph, formularios accesibles. |
| **CSS3** | Variables CSS (*design tokens*) en `:root`, Flexbox, CSS Grid, animaciones y transiciones. |
| **Tailwind CSS (CDN)** | Clases utilitarias para maquetación rápida y responsive. |
| **JavaScript ES6+** | `IntersectionObserver`, cuenta regresiva, manipulación del DOM, módulo de registros con `localStorage`, funciones flecha y *template literals*. Código organizado en módulos IIFE con namespace (`LPModal`, `LPUi`, `LPForm`, `LPAdmin`), sin variables globales ni manejadores `onclick` en el HTML. |
| **Google AI Studio** | Asistente de IA para generar el prototipo inicial del diseño, proponer la estructura de secciones y apoyar la redacción del contenido; el código resultante fue revisado y adaptado por el equipo. |
| **Git & GitHub** | Control de versiones, ramas `feature/*` y `fix/*`, Pull Requests, Issues y GitHub Projects (Kanban). |
| **GitHub Pages** | Despliegue público y continuo desde la rama `main`. |

---

## 🔄 Proceso de desarrollo (metodología de 5 fases)

### Fase 1 — Análisis y planificación
- Definición del objetivo de la landing (promocionar el evento y captar registros) y de su público (estudiantes, docentes y profesionales de Boyacá).
- Creación del repositorio, del tablero Kanban en **GitHub Projects** y de los **Issues** iniciales con prefijos `[TAREA]`, `[BUG]` y `[MEJORA]`.

### Fase 2 — Diseño y prototipado con IA
- Generación de un primer prototipo en **Google AI Studio** a partir de un *prompt* con el concepto del evento.
- Definición de la identidad visual: paleta Java & IA, tipografías *Plus Jakarta Sans* y *JetBrains Mono*, y estética de editor de código.

### Fase 3 — Desarrollo (maquetación e interactividad)
- Maquetación semántica en HTML5 y estilos con variables CSS y Tailwind.
- Implementación en JavaScript del menú, la cuenta regresiva, las animaciones con `IntersectionObserver` y el módulo de registro de acreditaciones.
- Trabajo en ramas de características y fusión mediante **Pull Requests**.

### Fase 4 — Pruebas y auditoría
- Pruebas en distintos tamaños de pantalla (375 px, 768 px y 1280 px) y en varios navegadores.
- Auditoría de accesibilidad, contraste y rendimiento, y corrección de los errores registrados como Issues `[BUG]`.

### Fase 5 — Despliegue y documentación
- Publicación en **GitHub Pages** desde la rama `main`.
- Despliegue de la API en **Render** y de la base de datos en **Railway** (ver [Despliegue en producción](#-despliegue-en-producción)).
- Redacción de este README, actualización del tablero Kanban y cierre de Issues con referencia al commit que los resolvió.

---

## 📁 Estructura del proyecto

```
landing-page-proyecto_Unidad_3/
├── index.html          # Estructura de la landing (secciones y modales)
├── styles.css          # Variables de diseño, animaciones y estilos propios
├── script.js           # Interactividad: módulos con IIFE (LPModal, LPUi, LPForm, LPAdmin, LPStats, LPFaq, LPCupos, LPScroll)
├── images/             # Imágenes del hero y de los ponentes
├── docs/               # Documentación: sistema de diseño, evidencia de los snippets y captura del README
├── api/                # API REST (Node.js + MariaDB) que guarda los registros
├── docs/db/            # Esquema MariaDB y scripts de instalación (no se ejecutan en GitHub Pages)
├── LICENSE
└── README.md
```

---

## 💻 Ejecución local

1. Clona el repositorio:
   ```bash
   git clone https://github.com/jonathanStickgb/landing-page-proyecto_Unidad_3.git
   ```
2. Entra a la carpeta del proyecto:
   ```bash
   cd landing-page-proyecto_Unidad_3
   ```
3. Abre `index.html` en el navegador, o usa la extensión **Live Server** de Visual Studio Code.

> No requiere instalación ni dependencias: Tailwind y las fuentes se cargan desde CDN.

---

## 🚀 Despliegue en producción

El proyecto funciona en tres servicios gratuitos o de prueba, cada uno con una responsabilidad:

```
Visitante ──► GitHub Pages (landing estática, HTTPS)
                 │  fetch POST/GET  (CORS solo desde jonathanstickgb.github.io)
                 ▼
              Render · Web Service "mariab-api" (Node.js 22, carpeta api/)
                 │  mysql2 · usuario mariab_api (permisos mínimos)
                 ▼
              Railway · MySQL 8.4 · base "mariab" (acceso público TCP)
```

| Componente | Servicio | URL / ubicación |
|---|---|---|
| Landing page | GitHub Pages (rama `main`) | https://jonathanstickgb.github.io/landing-page-proyecto_Unidad_3/ |
| API REST | Render, plan Free, región Virginia (US East) | https://mariab-api.onrender.com · salud: [`/api/health`](https://mariab-api.onrender.com/api/health) |
| Base de datos | Railway, MySQL 8.4 | Base `mariab` creada con `docs/db/schema_MARIAB.sql` |

**Cómo se conectan**
- `script.js` elige solo la URL de la API: en `localhost` usa `MARIAB_API_URL_LOCAL` y en el sitio publicado usa `MARIAB_API_URL_PRODUCCION` (`https://mariab-api.onrender.com`).
- La API lee su configuración de **variables de entorno de Render**: `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, `ALLOWED_ORIGINS`, `ADMIN_TOKEN`, `TRUST_PROXY` y `NODE_VERSION`. Los valores secretos **no están en el repositorio**.
- La API usa el usuario `mariab_api@'%'` (ver `docs/db/create_api_user_remoto.sql`), que solo puede leer y escribir la tabla `attendees`. La auditoría la escriben los triggers.

**Para tener en cuenta**
- El plan Free de Render **se duerme tras unos 15 minutos sin uso**: la primera petición puede tardar ~50 segundos. Antes de una demostración, abre `/api/health` para despertarlo.
- Render despliega desde el repositorio público **sin auto-deploy**: si cambias algo en `api/`, entra al servicio en Render y usa **Manual Deploy → Deploy latest commit**.
- El panel **Gestión Administrador** pide el `ADMIN_TOKEN` en un modal y lo guarda solo en `sessionStorage` de esa pestaña. Compártelo únicamente por privado.

Guía paso a paso del despliegue: [`api/README.md`](api/README.md#despliegue-actual-render--railway).

---

## 🎨 Instrucciones de personalización

Puedes reutilizar esta landing para otro evento cambiando estos puntos:

1. **Colores:** edita las variables de `:root` en `styles.css`. El bloque `tailwind.config` de `index.html` lee esos mismos tokens, así que no hay que repetir los valores.
   ```css
   :root {
     --bg-espresso: #0a0705;        /* fondo principal */
     --color-java-orange: #f89820;  /* color de acento */
     --color-ai-green: #00e676;     /* color secundario */
   }
   ```
2. **Textos:** cambia el título, la descripción, la agenda y los ponentes directamente en `index.html`. Cada sección está marcada con un comentario (`<!-- ===== ... ===== -->`) y un `id` (`ponentes`, `agenda`, `alianzas`, `equipo`).
3. **Fecha del evento:** modifica la fecha objetivo de la cuenta regresiva en `script.js`:
   ```js
   const targetTime = new Date('2026-12-04T08:00:00-05:00').getTime();
   ```
4. **Imágenes:** reemplaza los archivos de `images/` conservando el mismo nombre, o actualiza la ruta en el atributo `src`. Usa rutas relativas (`images/foto.jpg`) y respeta mayúsculas y minúsculas para que funcionen en GitHub Pages.
5. **Tipografías:** cambia la URL de Google Fonts en el `<head>` de `index.html` y los nombres de fuente en `tailwind.config`.
6. **Metadatos y SEO:** actualiza `<title>`, `meta description` y las etiquetas Open Graph (`og:*`) para que el enlace se vea bien al compartirlo.
7. **Formulario:** crea un formulario en [Formspree](https://formspree.io) y pega su URL en `FORMSPREE_ENDPOINT` dentro de `script.js` (módulo `LPForm`).
8. **Publicar tu versión:** haz un *fork*, ve a **Settings → Pages → Deploy from a branch → `main` / `root`** y espera un par de minutos.

---

## 📋 Gestión del proyecto

- **Tablero Kanban:** [GitHub Project](https://github.com/users/jonathanStickgb/projects/3)
- **Issues:** [Issues del repositorio](https://github.com/jonathanStickgb/landing-page-proyecto_Unidad_3/issues)
- **Historial de cambios:** [Commits](https://github.com/jonathanStickgb/landing-page-proyecto_Unidad_3/commits/main)
- **Convención de commits:** [Conventional Commits](https://www.conventionalcommits.org/es/v1.0.0/) (`feat:`, `fix:`, `style:`, `refactor:`, `docs:`, `chore:`).

---

## 👥 Créditos

**Equipo de desarrollo — Escuela de Ingeniería de Sistemas y Computación, UPTC**

| Integrante | Rol |
|---|---|
| **María Medina** ([@mariamedina-cmd](https://github.com/mariamedina-cmd)) | Arquitectura HTML semántica, accesibilidad (WCAG) y SEO / Open Graph. |
| **Natalia Cruz** ([@nataliacruzmoreno](https://github.com/nataliacruzmoreno)) | Interactividad en JavaScript, `IntersectionObserver`, animaciones *reveal-on-scroll* y estilos CSS. |
| **Jonathan Stick Fuentes** ([@jonathanStickgb](https://github.com/jonathanStickgb)) | Documentación, configuración del repositorio, flujo de ramas y despliegue en GitHub Pages. |

**Recursos de terceros**

- [Google AI Studio](https://aistudio.google.com/): prototipado y apoyo en la generación de contenido.
- [Tailwind CSS](https://tailwindcss.com/): framework de utilidades CSS.
- [Google Fonts](https://fonts.google.com/): *Plus Jakarta Sans* y *JetBrains Mono*.
- [Shields.io](https://shields.io/): insignias del README.
- Imágenes de la carpeta `images/`: uso ilustrativo con fines académicos.

Proyecto académico de la Unidad 3, Universidad Pedagógica y Tecnológica de Colombia (UPTC), Tunja, 2026.

---

## 📄 Licencia

Distribuido bajo la licencia **MIT**. Consulta el archivo [LICENSE](LICENSE).
