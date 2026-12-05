-- Ajustes globales clave/valor (MID_JOBSY#77). Es la migracion Up() de
--   Soporte_API/database/migrations/20261204_010000_configuracion.go
-- Idempotente.

CREATE TABLE IF NOT EXISTS soporte.configuracion (
    clave          VARCHAR(60) PRIMARY KEY,
    valor          TEXT        NOT NULL DEFAULT '',
    actualizado_en TIMESTAMP   NOT NULL DEFAULT NOW()
);
