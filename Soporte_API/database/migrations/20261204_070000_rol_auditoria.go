package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type RolAuditoria_20261204_070000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &RolAuditoria_20261204_070000{}
	m.Created = "20261204_070000"

	migration.Register("RolAuditoria_20261204_070000", m)
}

// Run the migrations
//
// Rol del usuario en el momento de la accion (MID_JOBSY#90): si despues
// cambia de rol, la fila sigue diciendo con cual actuo. Idempotente.
func (m *RolAuditoria_20261204_070000) Up() {
	m.SQL(`ALTER TABLE soporte.auditoria ADD COLUMN IF NOT EXISTS rol varchar(20);`)
}

// Reverse the migrations
func (m *RolAuditoria_20261204_070000) Down() {
	m.SQL(`ALTER TABLE soporte.auditoria DROP COLUMN IF EXISTS rol;`)
}
