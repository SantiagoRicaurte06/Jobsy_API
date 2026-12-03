package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type PeriodoPagoOfertas_20261201_000000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &PeriodoPagoOfertas_20261201_000000{}
	m.Created = "20261201_000000"

	migration.Register("PeriodoPagoOfertas_20261201_000000", m)
}

// Run the migrations
//
// tarifa_hora guardaba igual tarifas por hora que salarios mensuales y la
// pantalla no tenia como distinguirlos. periodo_pago dice a que periodo
// corresponde ese valor. Las ofertas existentes de 500.000 o mas no pueden ser
// por hora: se marcan como mensuales.
func (m *PeriodoPagoOfertas_20261201_000000) Up() {
	m.SQL(`ALTER TABLE empleo.ofertas
		ADD COLUMN IF NOT EXISTS periodo_pago VARCHAR(10) NOT NULL DEFAULT 'hora'
		CHECK (periodo_pago IN ('hora', 'quincena', 'mes'));`)
	m.SQL(`UPDATE empleo.ofertas SET periodo_pago = 'mes'
		WHERE periodo_pago = 'hora' AND tarifa_hora >= 500000;`)
}

// Reverse the migrations
func (m *PeriodoPagoOfertas_20261201_000000) Down() {
	m.SQL(`ALTER TABLE empleo.ofertas DROP COLUMN IF EXISTS periodo_pago;`)
}
