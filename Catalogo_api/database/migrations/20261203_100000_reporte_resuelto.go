package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ReporteResuelto_20261203_100000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ReporteResuelto_20261203_100000{}
	m.Created = "20261203_100000"

	migration.Register("ReporteResuelto_20261203_100000", m)
}

// Run the migrations
//
// Estado reporte/resuelto (MID#64): antes «resuelto» y «cerrado» se guardaban
// igual (cerrado) y no se distinguian.
func (m *ReporteResuelto_20261203_100000) Up() {
	m.SQL(`INSERT INTO catalogo.estados (contexto, nombre, descripcion)
SELECT 'reporte', 'resuelto', 'Soporte dio el caso por resuelto; el usuario puede reabrirlo durante 7 dias'
WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'reporte' AND nombre = 'resuelto');`)
}

// Reverse the migrations
func (m *ReporteResuelto_20261203_100000) Down() {
	m.SQL(`DELETE FROM catalogo.estados WHERE contexto = 'reporte' AND nombre = 'resuelto'
		AND NOT EXISTS (SELECT 1 FROM soporte.reportes r WHERE r.id_estado = catalogo.estados.id_estado);`)
}
