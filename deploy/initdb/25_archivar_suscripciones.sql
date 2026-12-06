-- Retiro de planes y suscripciones (MID_JOBSY#81, Jobsy_API#38). Es la migracion Up() de
--   Catalogo_api/database/migrations/20261204_030000_archivar_suscripciones.go
-- No borra datos: renombra el esquema a suscripciones_archivo y mueve alli
-- catalogo.modalidades_suscripcion. Idempotente; el Down() de la migracion lo revierte.
DO $$ BEGIN
	IF EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones')
	   AND NOT EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones_archivo') THEN
		ALTER SCHEMA suscripciones RENAME TO suscripciones_archivo;
	END IF;
	CREATE SCHEMA IF NOT EXISTS suscripciones_archivo;
	IF to_regclass('catalogo.modalidades_suscripcion') IS NOT NULL THEN
		ALTER TABLE catalogo.modalidades_suscripcion SET SCHEMA suscripciones_archivo;
	END IF;
END $$;
