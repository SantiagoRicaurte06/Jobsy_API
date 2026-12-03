package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ResenaUnicaProducto_20261202_020000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ResenaUnicaProducto_20261202_020000{}
	m.Created = "20261202_020000"

	migration.Register("ResenaUnicaProducto_20261202_020000", m)
}

// Run the migrations
//
// Una resena activa por usuario y producto. El MID ya lo comprueba antes de
// insertar, pero dos peticiones a la vez pasaban las dos. Las duplicadas que
// ya existan quedan inactivas (se conserva la primera).
func (m *ResenaUnicaProducto_20261202_020000) Up() {
	m.SQL(`UPDATE tienda.resenas_productos r SET activo = false
		WHERE activo AND EXISTS (SELECT 1 FROM tienda.resenas_productos o
			WHERE o.activo AND o.id_productos = r.id_productos AND o.id_usuarios = r.id_usuarios
			AND o.id_resenas_productos < r.id_resenas_productos);`)
	m.SQL(`CREATE UNIQUE INDEX IF NOT EXISTS ux_resenas_productos_usuario
		ON tienda.resenas_productos (id_productos, id_usuarios) WHERE activo;`)
}

// Reverse the migrations
func (m *ResenaUnicaProducto_20261202_020000) Down() {
	m.SQL(`DROP INDEX IF EXISTS tienda.ux_resenas_productos_usuario;`)
}
