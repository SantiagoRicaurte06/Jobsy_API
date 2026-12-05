package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type VerificacionCorreo_20261204_020000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &VerificacionCorreo_20261204_020000{}
	m.Created = "20261204_020000"

	migration.Register("VerificacionCorreo_20261204_020000", m)
}

// Run the migrations
//
// Verificacion del correo con codigo al registrarse (MID_JOBSY#78). Los
// codigos se guardan (hash, vencimiento UTC, intentos) para sobrevivir a un
// reinicio del MID. Idempotente.
func (m *VerificacionCorreo_20261204_020000) Up() {
	m.SQL(`-- Las cuentas que ya existen quedan verificadas: el DEFAULT now() solo rellena
-- las filas al crear la columna; despues se quita y las nuevas nacen en NULL.
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS correo_verificado_en TIMESTAMP DEFAULT (now() AT TIME ZONE 'UTC');
ALTER TABLE core.credenciales ALTER COLUMN correo_verificado_en DROP DEFAULT;
-- Hash del codigo vigente y, tras ':', el del anterior (para decir 'reemplazado').
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_verificacion VARCHAR(140) NOT NULL DEFAULT '';
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_expira_en TIMESTAMP;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_intentos INT NOT NULL DEFAULT 0;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_enviado_en TIMESTAMP;
ALTER TABLE core.credenciales ADD COLUMN IF NOT EXISTS codigo_envios INT NOT NULL DEFAULT 0;`)
}

// Reverse the migrations
func (m *VerificacionCorreo_20261204_020000) Down() {
	m.SQL(`ALTER TABLE core.credenciales
    DROP COLUMN IF EXISTS correo_verificado_en, DROP COLUMN IF EXISTS codigo_verificacion,
    DROP COLUMN IF EXISTS codigo_expira_en, DROP COLUMN IF EXISTS codigo_intentos,
    DROP COLUMN IF EXISTS codigo_enviado_en, DROP COLUMN IF EXISTS codigo_envios;`)
}
