package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type PedidoDevolucion_20261202_070000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &PedidoDevolucion_20261202_070000{}
	m.Created = "20261202_070000"

	migration.Register("PedidoDevolucion_20261202_070000", m)
}

// Run the migrations
//
// Retracto del comprador (MID#55): entregado -> devolucion_solicitada ->
// reembolsado (aprobada) o entregado (rechazada).
func (m *PedidoDevolucion_20261202_070000) Up() {
	m.SQL(`INSERT INTO catalogo.estados (contexto, nombre, descripcion)
		SELECT 'pedido', 'devolucion_solicitada', 'El comprador pidio la devolucion; falta la revision'
		WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'devolucion_solicitada');`)
}

// Reverse the migrations
func (m *PedidoDevolucion_20261202_070000) Down() {
	m.SQL(`DELETE FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'devolucion_solicitada';`)
}
