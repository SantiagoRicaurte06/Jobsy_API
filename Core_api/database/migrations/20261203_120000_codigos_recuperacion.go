package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type CodigosRecuperacion_20261203_120000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &CodigosRecuperacion_20261203_120000{}
	m.Created = "20261203_120000"

	migration.Register("CodigosRecuperacion_20261203_120000", m)
}

// Run the migrations
//
// Hashes de los codigos de recuperacion del doble factor (Front#110).
func (m *CodigosRecuperacion_20261203_120000) Up() {
	m.SQL(`ALTER TABLE core.credenciales
    ADD COLUMN IF NOT EXISTS codigos_recuperacion TEXT NOT NULL DEFAULT '';`)
}

// Reverse the migrations
func (m *CodigosRecuperacion_20261203_120000) Down() {
	m.SQL(`ALTER TABLE core.credenciales DROP COLUMN IF EXISTS codigos_recuperacion;`)
}
