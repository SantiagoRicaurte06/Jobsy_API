package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type CategoriaNombreUnico_20261203_010000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &CategoriaNombreUnico_20261203_010000{}
	m.Created = "20261203_010000"

	migration.Register("CategoriaNombreUnico_20261203_010000", m)
}

// Run the migrations
//
// Un nombre por categoria activa, sin distinguir mayusculas ni espacios en los
// extremos. El MID ya lo comprueba, pero dos altas a la vez pasaban las dos.
// Las duplicadas que ya existan se renombran con su id (no se desactivan para
// no esconder sus productos).
func (m *CategoriaNombreUnico_20261203_010000) Up() {
	m.SQL(`UPDATE tienda.categorias_tienda c SET nombre = left(c.nombre, 90) || ' (' || c.id_categorias_tienda || ')'
		WHERE activa AND EXISTS (SELECT 1 FROM tienda.categorias_tienda o
			WHERE o.activa AND lower(btrim(o.nombre)) = lower(btrim(c.nombre))
			AND o.id_categorias_tienda < c.id_categorias_tienda);`)
	m.SQL(`CREATE UNIQUE INDEX IF NOT EXISTS ux_categorias_tienda_nombre
		ON tienda.categorias_tienda (lower(btrim(nombre))) WHERE activa;`)
}

// Reverse the migrations
func (m *CategoriaNombreUnico_20261203_010000) Down() {
	m.SQL(`DROP INDEX IF EXISTS tienda.ux_categorias_tienda_nombre;`)
}
