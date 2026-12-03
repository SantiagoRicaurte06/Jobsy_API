-- Version de sesion de las credenciales. Es la migracion Up() de
--   Core_api/database/migrations/20261202_010000_version_sesion_credenciales.go
-- El MID la firma en el token (claim ver) y la sube para revocar sesiones.
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

ALTER TABLE core.credenciales
    ADD COLUMN IF NOT EXISTS version_sesion INT NOT NULL DEFAULT 0;
