package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ResenaUnicaContratacion_20261202_050000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ResenaUnicaContratacion_20261202_050000{}
	m.Created = "20261202_050000"

	migration.Register("ResenaUnicaContratacion_20261202_050000", m)
}

// Run the migrations
//
// Una resena activa por autor y contratacion (su postulacion). Las duplicadas
// que ya existan quedan inactivas (se conserva la primera) y luego se
// recalculan los promedios desde el MID al publicar la siguiente.
func (m *ResenaUnicaContratacion_20261202_050000) Up() {
	m.SQL(`UPDATE empleo.resenas r SET activo = false
		WHERE activo AND EXISTS (SELECT 1 FROM empleo.resenas o
			WHERE o.activo AND o.id_postulaciones = r.id_postulaciones AND o.id_reviewer = r.id_reviewer
			AND o.id_resenas < r.id_resenas);`)
	m.SQL(`CREATE UNIQUE INDEX IF NOT EXISTS ux_resenas_autor_postulacion
		ON empleo.resenas (id_postulaciones, id_reviewer) WHERE activo;`)
}

// Reverse the migrations
func (m *ResenaUnicaContratacion_20261202_050000) Down() {
	m.SQL(`DROP INDEX IF EXISTS empleo.ux_resenas_autor_postulacion;`)
}
