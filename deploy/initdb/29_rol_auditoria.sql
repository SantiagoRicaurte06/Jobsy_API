-- Rol del usuario en el momento de la accion (MID_JOBSY#90). Es la migracion Up() de
--   Soporte_API/database/migrations/20261204_070000_rol_auditoria.go
-- Idempotente.
ALTER TABLE soporte.auditoria ADD COLUMN IF NOT EXISTS rol varchar(20);
