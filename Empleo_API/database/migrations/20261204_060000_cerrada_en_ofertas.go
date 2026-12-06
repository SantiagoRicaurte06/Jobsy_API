package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type CerradaEnOfertas_20261204_060000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &CerradaEnOfertas_20261204_060000{}
	m.Created = "20261204_060000"

	migration.Register("CerradaEnOfertas_20261204_060000", m)
}

// Run the migrations
//
// Fecha de cierre de cada oferta y marca de las de contratacion directa,
// para las metricas de ofertas (MID_JOBSY#89). Las ya cerradas toman actualizado_en como mejor
// aproximacion. Idempotente.
func (m *CerradaEnOfertas_20261204_060000) Up() {
	m.SQL(`ALTER TABLE empleo.ofertas ADD COLUMN IF NOT EXISTS cerrada_en timestamp without time zone;
UPDATE empleo.ofertas o SET cerrada_en = o.actualizado_en
	FROM catalogo.estados e
	WHERE e.id_estado = o.id_estado AND e.contexto = 'oferta' AND e.nombre = 'cerrada' AND o.cerrada_en IS NULL;
-- Ofertas que respaldan una contratacion directa: no se publicaron. Las
-- anteriores no se pueden distinguir con certeza y quedan en false.
ALTER TABLE empleo.ofertas ADD COLUMN IF NOT EXISTS dirigida boolean NOT NULL DEFAULT false;`)
}

// Reverse the migrations
func (m *CerradaEnOfertas_20261204_060000) Down() {
	m.SQL(`ALTER TABLE empleo.ofertas DROP COLUMN IF EXISTS cerrada_en, DROP COLUMN IF EXISTS dirigida;`)
}
