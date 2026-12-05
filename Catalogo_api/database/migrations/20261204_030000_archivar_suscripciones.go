package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ArchivarSuscripciones_20261204_030000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ArchivarSuscripciones_20261204_030000{}
	m.Created = "20261204_030000"

	migration.Register("ArchivarSuscripciones_20261204_030000", m)
}

// Run the migrations
//
// Los planes se retiraron (MID_JOBSY#81, Jobsy_API#38). No se borra nada: el
// esquema se renombra a suscripciones_archivo y la tabla de modalidades del
// catalogo se mueve alli, con sus filas. Aplicar despues de desplegar el MID
// sin suscripciones. Idempotente.
func (m *ArchivarSuscripciones_20261204_030000) Up() {
	m.SQL(sqlArchivarSuscripciones)
}

// Reverse the migrations
func (m *ArchivarSuscripciones_20261204_030000) Down() {
	m.SQL(`DO $$ BEGIN
	IF to_regclass('suscripciones_archivo.modalidades_suscripcion') IS NOT NULL THEN
		ALTER TABLE suscripciones_archivo.modalidades_suscripcion SET SCHEMA catalogo;
	END IF;
	IF EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones_archivo')
	   AND NOT EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones') THEN
		ALTER SCHEMA suscripciones_archivo RENAME TO suscripciones;
	END IF;
END $$;`)
}

const sqlArchivarSuscripciones = `DO $$ BEGIN
	IF EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones')
	   AND NOT EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'suscripciones_archivo') THEN
		ALTER SCHEMA suscripciones RENAME TO suscripciones_archivo;
	END IF;
	CREATE SCHEMA IF NOT EXISTS suscripciones_archivo;
	IF to_regclass('catalogo.modalidades_suscripcion') IS NOT NULL THEN
		ALTER TABLE catalogo.modalidades_suscripcion SET SCHEMA suscripciones_archivo;
	END IF;
END $$;`
