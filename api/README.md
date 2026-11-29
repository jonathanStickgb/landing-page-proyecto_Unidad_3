# API MARIAB (Node.js + MariaDB)

API REST mínima que recibe los registros de la landing y los guarda en MariaDB (`docs/db/schema_MARIAB.sql`).
Sin frameworks: solo módulos nativos de Node y el conector `mysql2` (versión fija).

## Requisitos
Node.js 22.9 o superior y una base `mariab` creada con el esquema.

## Puesta en marcha
```bash
# 1. Base de datos y usuario con permisos mínimos
mariadb -uroot -p < docs/db/schema_MARIAB.sql
#    edita la clave en docs/db/create_api_user.sql y ejecútalo:
mariadb -uroot -p < docs/db/create_api_user.sql

# 2. API
cd api
cp .env.example .env        # completa DB_PASSWORD y ADMIN_TOKEN
npm install
npm test                    # 13 pruebas (no requieren base de datos)
npm start                   # http://localhost:3000
```

## Endpoints
| Método y ruta | Acceso | Descripción |
|---|---|---|
| `GET /api/health` | Público | Verifica la conexión con la base |
| `POST /api/attendees` | Público (10 por minuto por IP) | Registra un asistente; devuelve `{ ticket }` |
| `GET /api/attendees?q=&limit=&offset=` | `Authorization: Bearer <ADMIN_TOKEN>` | Lista y busca |
| `PATCH /api/attendees/:id` | Bearer | Actualiza `status`, `rol`, `modalidad`, `organizacion`, `nombre`, `correo`, `notas` |
| `DELETE /api/attendees/:id` | Bearer | Elimina un registro |

Cuerpo de `POST /api/attendees` (JSON):
```json
{ "nombre": "Ana Prueba", "correo": "ana@correo.com", "rol": "Estudiante UPTC",
  "modalidad": "presencial", "organizacion": "UPTC Tunja", "consentimiento": true }
```
Errores: `400` validación, `409` correo repetido, `415` tipo de contenido, `413` cuerpo grande, `429` límite de solicitudes, `401/503` administración.

## Seguridad incluida
Consultas preparadas (sin SQL concatenado), validación con listas cerradas, CORS solo para `ALLOWED_ORIGINS`, límite de tamaño y de solicitudes, comparación del token en tiempo constante, usuario de BD sin permisos de DDL, honeypot anti-bots y mensajes de error genéricos.

## Conectar la landing
1. Publica la API con **HTTPS** (GitHub Pages es HTTPS; el navegador bloquea llamadas a HTTP). Opciones: Render, Railway o un VPS con Nginx. La base debe ser accesible desde ese servidor.
2. En `.env` del servidor: `ALLOWED_ORIGINS=https://jonathanstickgb.github.io`.
3. En `script.js`, al inicio del archivo, escribe la URL pública (HTTPS, sin barra final) en `MARIAB_API_URL_PRODUCCION`. En tu computador (`localhost` o `127.0.0.1`) la página usa sola `MARIAB_API_URL_LOCAL`, así que no hay que cambiarla para desarrollar. Mientras `MARIAB_API_URL_PRODUCCION` esté vacía, el sitio publicado envía el formulario solo a Formspree y el panel de administrador queda deshabilitado.

El panel **Gestión Administrador** de la página usa estos endpoints: pide el `ADMIN_TOKEN` en un modal y lo guarda solo en `sessionStorage` de esa pestaña (se borra al cerrarla). El token **nunca** va escrito en `script.js` ni en el repositorio; compártelo solo por privado. También puedes usar los endpoints `GET/PATCH/DELETE` con Postman o `curl`.

## Despliegue actual (Render + Railway)

Así está publicada la API hoy (noviembre de 2026). Ningún valor secreto se guarda en el repositorio.

### 1. Base de datos en Railway (MySQL 8.4)
1. Proyecto en Railway con un servicio **MySQL** (crea un volumen persistente).
2. **Settings → Networking → Public access (TCP Proxy)** hacia el puerto 3306. Es obligatorio porque Render es otro proveedor y no puede usar el host interno `*.railway.internal`. Railway muestra el host y el puerto públicos (`xxxx.proxy.rlwy.net:NNNNN`).
3. Importa el esquema con el usuario root de Railway (crea la base `mariab`, las 2 tablas y los 3 triggers):
   ```bash
   mysql -h <HOST_PUBLICO> -P <PUERTO_PUBLICO> -u root -p < docs/db/schema_MARIAB.sql
   ```
   Alternativa sin pegar claves: instala la [Railway CLI](https://docs.railway.com/guides/cli), ejecuta `railway login` y `railway link`, y lanza el cliente con `railway run`, que inyecta `MYSQL_ROOT_PASSWORD`, `RAILWAY_TCP_PROXY_DOMAIN` y `RAILWAY_TCP_PROXY_PORT` solo durante ese comando.
4. Crea el usuario de la API para conexiones remotas con `docs/db/create_api_user_remoto.sql` (cambia antes la clave por una larga y aleatoria).

### 2. API en Render (Web Service, plan Free)
| Campo | Valor |
|---|---|
| Source | Repositorio público `jonathanStickgb/landing-page-proyecto_Unidad_3`, rama `main` |
| Root Directory | `api` |
| Runtime / Build / Start | Node · `npm install` · `npm start` |
| Región | Virginia (US East), cerca de la base en Railway |
| Health Check Path | `/api/health` |

Variables de entorno en Render (**Environment**):

| Variable | Valor |
|---|---|
| `DB_HOST`, `DB_PORT` | Host y puerto **públicos** del TCP Proxy de Railway |
| `DB_USER` | `mariab_api` |
| `DB_PASSWORD` | La clave del usuario `mariab_api` (secreta) |
| `DB_NAME` | `mariab` |
| `ALLOWED_ORIGINS` | `https://jonathanstickgb.github.io` (solo el origen, sin ruta ni barra final) |
| `ADMIN_TOKEN` | Token aleatorio de 20 caracteres o más (secreto) |
| `TRUST_PROXY` | `true` (Render usa un proxy) |
| `NODE_VERSION` | `22` |

`PORT` no se define: Render lo asigna solo y la API lo lee de `process.env.PORT`.

### 3. Verificación
```bash
curl https://mariab-api.onrender.com/api/health       # {"ok":true}  → la API alcanza la base
curl -i https://mariab-api.onrender.com/api/attendees  # 401 sin token → la administración está protegida
```
Pruebas realizadas el 29/11/2026: `/api/health` responde `{"ok":true}`; el preflight CORS desde `https://jonathanstickgb.github.io` responde `204` y desde otro origen `403`; los registros hechos desde el sitio publicado quedan en `mariab.attendees` con su evento `INSERT` en `attendee_audit_log`.

### Mantenimiento
- **Plan Free:** el servicio se duerme tras ~15 minutos sin uso; la primera petición tarda ~50 s.
- **Redesplegar:** el servicio no tiene auto-deploy (repositorio público). Tras cambiar `api/`, usa **Manual Deploy → Deploy latest commit**.
- **Rotar secretos:** cambia la clave con `ALTER USER 'mariab_api'@'%' IDENTIFIED BY '…';` en Railway y actualiza `DB_PASSWORD` en Render; para el token, cambia `ADMIN_TOKEN` en Render. Render redespliega solo al guardar variables.
