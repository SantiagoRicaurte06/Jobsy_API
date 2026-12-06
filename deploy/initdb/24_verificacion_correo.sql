-- Verificacion del correo con codigo (MID_JOBSY#78). Es la migracion Up() de
--   Core_api/database/migrations/20261204_020000_verificacion_correo.go
-- Idempotente. Las cuentas existentes quedan verificadas.

-- Las cuentas que ya existen quedan verificadas: el DEFAULT now() solo rellena
-- las filas al crear la columna; despues se quita y las nuevas nacen en NULL.
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS correo_verificado_en TIMESTAMP DEFAULT (now() AT TIME ZONE 'UTC');
ALTER TABLE core.credenciales ALTER COLUMN correo_verificado_en DROP DEFAULT;
-- Hash del codigo vigente y, tras ':', el del anterior (para decir 'reemplazado').
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_verificacion VARCHAR(140) NOT NULL DEFAULT '';
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_expira_en TIMESTAMP;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_intentos INT NOT NULL DEFAULT 0;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_enviado_en TIMESTAMP;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_envios INT NOT NULL DEFAULT 0;
