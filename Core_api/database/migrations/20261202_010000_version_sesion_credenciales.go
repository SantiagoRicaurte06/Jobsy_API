package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type VersionSesionCredenciales_20261202_010000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &VersionSesionCredenciales_20261202_010000{}
	m.Created = "20261202_010000"

	migration.Register("VersionSesionCredenciales_20261202_010000", m)
}

// Run the migrations
//
// version_sesion viaja en el token del MID (claim ver). Subirla invalida los
// tokens emitidos antes: baja, cambio o restablecimiento de contrasena y
// cierre de sesion.
func (m *VersionSesionCredenciales_20261202_010000) Up() {
	m.SQL(`ALTER TABLE core.credenciales
		ADD COLUMN IF NOT EXISTS version_sesion INT NOT NULL DEFAULT 0;`)
}

// Reverse the migrations
func (m *VersionSesionCredenciales_20261202_010000) Down() {
	m.SQL(`ALTER TABLE core.credenciales DROP COLUMN IF EXISTS version_sesion;`)
}
