package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type Configuracion_20261204_010000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &Configuracion_20261204_010000{}
	m.Created = "20261204_010000"

	migration.Register("Configuracion_20261204_010000", m)
}

// Run the migrations
//
// Ajustes globales clave/valor; el primero es el correo que recibe el
// formulario de contacto (MID_JOBSY#77). Idempotente.
func (m *Configuracion_20261204_010000) Up() {
	m.SQL(`CREATE TABLE IF NOT EXISTS soporte.configuracion (
    clave          VARCHAR(60) PRIMARY KEY,
    valor          TEXT        NOT NULL DEFAULT '',
    actualizado_en TIMESTAMP   NOT NULL DEFAULT NOW()
);`)
}

// Reverse the migrations
func (m *Configuracion_20261204_010000) Down() {
	m.SQL(`DROP TABLE IF EXISTS soporte.configuracion;`)
}
