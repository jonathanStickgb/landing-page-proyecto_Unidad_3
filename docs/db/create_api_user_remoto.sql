-- Usuario de BD con permisos mínimos para la API cuando la base está en la nube
-- (Railway) y la API corre en OTRO servidor (Render). Por eso el host es '%'
-- y no 'localhost' como en create_api_user.sql.
--
-- Ejecutar como root DESPUÉS de schema_MARIAB.sql, cambiando antes la clave por
-- una larga y aleatoria (32 caracteres o más). La misma clave va en DB_PASSWORD
-- de Render. No subas este archivo con la clave real.
--   mysql -h <HOST_PUBLICO> -P <PUERTO_PUBLICO> -u root -p < docs/db/create_api_user_remoto.sql
CREATE USER IF NOT EXISTS 'mariab_api'@'%' IDENTIFIED BY 'CAMBIA_ESTA_CLAVE';
GRANT SELECT, INSERT, UPDATE, DELETE ON mariab.attendees TO 'mariab_api'@'%';
-- Los triggers de auditoría escriben en attendee_audit_log con los permisos de su
-- definer (root); mariab_api no puede leer ni modificar esa tabla.
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'mariab_api'@'%';
