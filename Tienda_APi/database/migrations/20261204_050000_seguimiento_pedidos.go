package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type SeguimientoPedidos_20261204_050000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &SeguimientoPedidos_20261204_050000{}
	m.Created = "20261204_050000"

	migration.Register("SeguimientoPedidos_20261204_050000", m)
}

// Run the migrations
//
// Seguimiento del envio de un pedido (MID_JOBSY#84): transportadora, guia,
// rastreo y fechas de envio y entrega. Idempotente.
func (m *SeguimientoPedidos_20261204_050000) Up() {
	m.SQL(`ALTER TABLE tienda.facturacion
	ADD COLUMN IF NOT EXISTS transportadora varchar(60),
	ADD COLUMN IF NOT EXISTS numero_guia varchar(60),
	ADD COLUMN IF NOT EXISTS url_rastreo varchar(300),
	ADD COLUMN IF NOT EXISTS enviado_en timestamp without time zone,
	ADD COLUMN IF NOT EXISTS entregado_en timestamp without time zone;`)
}

// Reverse the migrations
func (m *SeguimientoPedidos_20261204_050000) Down() {
	m.SQL(`ALTER TABLE tienda.facturacion
	DROP COLUMN IF EXISTS transportadora, DROP COLUMN IF EXISTS numero_guia, DROP COLUMN IF EXISTS url_rastreo,
	DROP COLUMN IF EXISTS enviado_en, DROP COLUMN IF EXISTS entregado_en;`)
}
