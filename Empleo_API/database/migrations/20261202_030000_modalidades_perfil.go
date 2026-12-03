package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ModalidadesPerfil_20261202_030000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ModalidadesPerfil_20261202_030000{}
	m.Created = "20261202_030000"

	migration.Register("ModalidadesPerfil_20261202_030000", m)
}

// Run the migrations
//
// El registro deja elegir varias modalidades y la base guardaba una sola
// (id_modalidad_trabajo, que se conserva con la primera). modalidades guarda
// todas, con los nombres del front separados por coma. Los perfiles existentes
// se completan desde su modalidad unica.
func (m *ModalidadesPerfil_20261202_030000) Up() {
	m.SQL(`ALTER TABLE empleo.perfiles_empleado
		ADD COLUMN IF NOT EXISTS modalidades VARCHAR(100) NOT NULL DEFAULT '';`)
	m.SQL(`UPDATE empleo.perfiles_empleado p SET modalidades = CASE m.nombre
			WHEN 'por_horas' THEN 'por_horas'
			WHEN 'fines_semana' THEN 'fin_de_semana'
			ELSE 'jornada_completa' END
		FROM catalogo.modalidades_trabajo m
		WHERE m.id_modalidad_trabajo = p.id_modalidad_trabajo AND p.modalidades = '';`)
}

// Reverse the migrations
func (m *ModalidadesPerfil_20261202_030000) Down() {
	m.SQL(`ALTER TABLE empleo.perfiles_empleado DROP COLUMN IF EXISTS modalidades;`)
}
