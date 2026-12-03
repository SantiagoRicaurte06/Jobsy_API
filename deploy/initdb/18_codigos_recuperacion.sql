-- Codigos de recuperacion del doble factor (SantiagoRicaurte06/Jobsy_Front#110).
-- Es la migracion Up() de
--   Core_api/database/migrations/20261203_120000_codigos_recuperacion.go
-- Guarda los SHA-256 de los codigos de un solo uso separados por comas; el
-- MID borra cada uno al usarlo. La fuente de verdad del doble factor es
-- core.credenciales.doble_factor.
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

ALTER TABLE core.credenciales
    ADD COLUMN IF NOT EXISTS codigos_recuperacion TEXT NOT NULL DEFAULT '';
