package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type PedidoProcesando_20261202_040000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &PedidoProcesando_20261202_040000{}
	m.Created = "20261202_040000"

	migration.Register("PedidoProcesando_20261202_040000", m)
}

// Run the migrations
//
// Estado intermedio del ciclo de envio (pagado -> procesando -> enviado ->
// entregado). El Front ya lo mostraba como «Preparando».
func (m *PedidoProcesando_20261202_040000) Up() {
	m.SQL(`INSERT INTO catalogo.estados (contexto, nombre, descripcion)
		SELECT 'pedido', 'procesando', 'Pedido pagado en preparación para el despacho'
		WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'procesando');`)
}

// Reverse the migrations
func (m *PedidoProcesando_20261202_040000) Down() {
	m.SQL(`DELETE FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'procesando';`)
}
