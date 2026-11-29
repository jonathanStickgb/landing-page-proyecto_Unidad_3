# Base de datos MARIAB

Esquema de la base que usa la API (`api/`). En producción está en **Railway (MySQL 8.4)** y la API desplegada en **Render** se conecta a ella; GitHub Pages solo sirve la landing estática y habla con la API, nunca con la base directamente.

| Archivo | Uso |
|---|---|
| `schema_MARIAB.sql` | Esquema MySQL 8.0.16+ / MariaDB 10.5+ / XAMPP: base `mariab`, tabla `attendees`, auditoría `attendee_audit_log` con 3 triggers y datos semilla ficticios |
| `create_api_user.sql` | Crea el usuario `mariab_api@'localhost'` con permisos mínimos (API y base en el mismo equipo) |
| `create_api_user_remoto.sql` | Crea el usuario `mariab_api@'%'` con permisos mínimos (API en otro servidor, como Render → Railway) |
| `setup_manual_mariab.sh` | Crea la base con Docker (`mariadb:11`) o con el cliente `mariadb`/`mysql` local |

## Cómo crearla en local
```bash
export DB_PASS="tu_clave_segura"
bash docs/db/setup_manual_mariab.sh
```
O en XAMPP: phpMyAdmin → Importar → `schema_MARIAB.sql`.

## Cómo crearla en la nube (Railway)
Ver la guía paso a paso en [`api/README.md` → Despliegue actual](../../api/README.md#despliegue-actual-render--railway): habilitar el TCP Proxy público, importar `schema_MARIAB.sql` como root y crear el usuario con `create_api_user_remoto.sql`.

## Cómo persiste datos la landing page hoy
- **Borrador del formulario:** `localStorage`, claves `lp_jai2026_*` (se borra al enviar).
- **Usuario convertido:** `lp_jai2026_convertido`.
- **Registro del asistente:** `POST /api/attendees` → tabla `mariab.attendees` (con su evento en `attendee_audit_log`); además se notifica por Formspree.
- **Panel Gestión Administrador:** lee y modifica los registros a través de la API con el `ADMIN_TOKEN`, que se guarda solo en `sessionStorage`. Los datos de demostración antiguos de `localStorage` (`MARIAB_DB_ATTENDEES_2026`) ya no se usan.
