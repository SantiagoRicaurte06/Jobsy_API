package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type QuitarDistanciaMaxima_20261202_060000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &QuitarDistanciaMaxima_20261202_060000{}
	m.Created = "20261202_060000"

	migration.Register("QuitarDistanciaMaxima_20261202_060000", m)
}

// Run the migrations
//
// La distancia maxima de trabajo se pedia en el registro y nada la usaba
// (Jobsy_Front#93). Hacer respaldo antes de correrla en produccion.
func (m *QuitarDistanciaMaxima_20261202_060000) Up() {
	m.SQL(`ALTER TABLE empleo.perfiles_empleado DROP COLUMN IF EXISTS distancia_max_km;`)
}

// Reverse the migrations
func (m *QuitarDistanciaMaxima_20261202_060000) Down() {
	m.SQL(`ALTER TABLE empleo.perfiles_empleado ADD COLUMN IF NOT EXISTS distancia_max_km INT;`)
}
