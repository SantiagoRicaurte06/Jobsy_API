package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type RecalcularReputacion_20261204_000000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &RecalcularReputacion_20261204_000000{}
	m.Created = "20261204_000000"

	migration.Register("RecalcularReputacion_20261204_000000", m)
}

// Run the migrations
//
// Deja rating_promedio, total_resenas y total_trabajos de cada perfil iguales
// a sus resenas activas de empleadores y contrataciones completadas
// (MID_JOBSY#73): venian de un respaldo con cifras sin respaldo. Idempotente.
func (m *RecalcularReputacion_20261204_000000) Up() {
	m.SQL(`UPDATE empleo.perfiles_empleado p SET
  rating_promedio = COALESCE((
    SELECT ROUND(AVG(r.calificacion), 2) FROM empleo.resenas r
    JOIN catalogo.tipos t ON t.id_tipo = r.id_tipo AND t.contexto = 'resena' AND t.nombre = 'empleador_a_empleado'
    WHERE r.id_reviewed = p.id_usuarios AND r.activo), 0),
  total_resenas = (
    SELECT COUNT(*) FROM empleo.resenas r
    JOIN catalogo.tipos t ON t.id_tipo = r.id_tipo AND t.contexto = 'resena' AND t.nombre = 'empleador_a_empleado'
    WHERE r.id_reviewed = p.id_usuarios AND r.activo),
  total_trabajos = (
    SELECT COUNT(*) FROM empleo.contrataciones c
    JOIN catalogo.estados e ON e.id_estado = c.id_estado AND e.contexto = 'contratacion' AND e.nombre = 'completada'
    WHERE c.id_empleado = p.id_usuarios AND c.activo);`)
}

// Reverse the migrations
//
// Sin vuelta atras: los valores anteriores no salian de ningun dato.
func (m *RecalcularReputacion_20261204_000000) Down() {
}
