package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type RecalcularCalificacionProductos_20261204_000000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &RecalcularCalificacionProductos_20261204_000000{}
	m.Created = "20261204_000000"

	migration.Register("RecalcularCalificacionProductos_20261204_000000", m)
}

// Run the migrations
//
// Deja rating_promedio y total_resenas de cada producto iguales a sus resenas
// activas (MID_JOBSY#74): venian de un respaldo sin resenas. Idempotente.
func (m *RecalcularCalificacionProductos_20261204_000000) Up() {
	m.SQL(`UPDATE tienda.productos p SET
  rating_promedio = COALESCE((SELECT ROUND(AVG(r.calificacion), 2) FROM tienda.resenas_productos r
    WHERE r.id_productos = p.id_productos AND r.activo), 0),
  total_resenas = (SELECT COUNT(*) FROM tienda.resenas_productos r
    WHERE r.id_productos = p.id_productos AND r.activo);`)
}

// Reverse the migrations
//
// Sin vuelta atras: los valores anteriores no salian de ningun dato.
func (m *RecalcularCalificacionProductos_20261204_000000) Down() {
}
