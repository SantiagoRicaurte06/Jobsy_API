package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type RetirarHojaVida_20261203_140000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &RetirarHojaVida_20261203_140000{}
	m.Created = "20261203_140000"

	migration.Register("RetirarHojaVida_20261203_140000", m)
}

// Run the migrations
//
// La hoja de vida ya no se sube como documento (Jobsy_Front#99).
func (m *RetirarHojaVida_20261203_140000) Up() {
	m.SQL(`UPDATE catalogo.tipos SET activo = false, actualizado_en = now()
		WHERE contexto = 'documento_usuario' AND nombre = 'hoja_vida' AND activo;`)
}

// Reverse the migrations
func (m *RetirarHojaVida_20261203_140000) Down() {
	m.SQL(`UPDATE catalogo.tipos SET activo = true
		WHERE contexto = 'documento_usuario' AND nombre = 'hoja_vida';`)
}
