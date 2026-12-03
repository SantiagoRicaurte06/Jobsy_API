package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ReporteAsignadoHistorial_20261203_110000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ReporteAsignadoHistorial_20261203_110000{}
	m.Created = "20261203_110000"

	migration.Register("ReporteAsignadoHistorial_20261203_110000", m)
}

// Run the migrations
//
// Responsable del reporte e historial de cambios de estado con quien, cuando
// y por que (MID#64). El historial solo se inserta: la API no expone Put ni
// Delete.
func (m *ReporteAsignadoHistorial_20261203_110000) Up() {
	m.SQL(`ALTER TABLE soporte.reportes ADD COLUMN IF NOT EXISTS id_asignado INT REFERENCES core.usuarios(id_usuarios);`)
	m.SQL(`CREATE TABLE IF NOT EXISTS soporte.reporte_historial (
    id_reporte_historial SERIAL    PRIMARY KEY,
    id_reportes          INT       NOT NULL REFERENCES soporte.reportes(id_reportes),
    estado_anterior      VARCHAR(30) NOT NULL,
    estado_nuevo         VARCHAR(30) NOT NULL,
    id_actor             INT       NOT NULL REFERENCES core.usuarios(id_usuarios),
    motivo               TEXT      NOT NULL DEFAULT '',
    creado_en            TIMESTAMP NOT NULL DEFAULT NOW()
);`)
	m.SQL(`CREATE INDEX IF NOT EXISTS ix_reporte_historial_reporte ON soporte.reporte_historial (id_reportes);`)
}

// Reverse the migrations
func (m *ReporteAsignadoHistorial_20261203_110000) Down() {
	m.SQL(`DROP TABLE IF EXISTS soporte.reporte_historial;`)
	m.SQL(`ALTER TABLE soporte.reportes DROP COLUMN IF EXISTS id_asignado;`)
}
