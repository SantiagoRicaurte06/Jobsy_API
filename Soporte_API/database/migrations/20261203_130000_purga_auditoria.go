package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type PurgaAuditoria_20261203_130000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &PurgaAuditoria_20261203_130000{}
	m.Created = "20261203_130000"

	migration.Register("PurgaAuditoria_20261203_130000", m)
}

// Run the migrations
//
// Purga controlada de soporte.auditoria por retencion (Jobsy_API#26). Es
// deploy/initdb/19_purga_auditoria.sql; el procedimiento esta en deploy/README.md.
func (m *PurgaAuditoria_20261203_130000) Up() {
	m.SQL(`CREATE OR REPLACE FUNCTION soporte.purgar_auditoria(p_plazo interval DEFAULT interval '3 years')
RETURNS bigint
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = soporte, pg_temp
AS $$
DECLARE
    corte timestamp := (now() AT TIME ZONE 'UTC') - p_plazo;
    desde timestamp;
    hasta timestamp;
    n     bigint;
BEGIN
    IF p_plazo IS NULL OR p_plazo < interval '1 year' THEN
        RAISE EXCEPTION 'plazo de retencion invalido (%): minimo 1 anio', p_plazo;
    END IF;
    SELECT min(creado_en), max(creado_en) INTO desde, hasta
      FROM soporte.auditoria WHERE creado_en < corte;

    -- El ALTER toma un bloqueo exclusivo hasta el fin de la transaccion: nadie
    -- mas borra mientras el trigger esta apagado, y un error lo deja como estaba.
    ALTER TABLE soporte.auditoria DISABLE TRIGGER tr_auditoria_inmutable;
    DELETE FROM soporte.auditoria WHERE creado_en < corte;
    GET DIAGNOSTICS n = ROW_COUNT;
    ALTER TABLE soporte.auditoria ENABLE TRIGGER tr_auditoria_inmutable;

    INSERT INTO soporte.auditoria (accion, detalle)
    VALUES ('purga_auditoria', json_build_object(
        'plazo', p_plazo::text, 'corte', corte, 'desde', desde, 'hasta', hasta,
        'filas', n, 'ejecutor', session_user)::text);
    RETURN n;
END
$$;`)
	m.SQL(`REVOKE ALL ON FUNCTION soporte.purgar_auditoria(interval) FROM PUBLIC;`)
}

// Reverse the migrations
func (m *PurgaAuditoria_20261203_130000) Down() {
	m.SQL(`DROP FUNCTION IF EXISTS soporte.purgar_auditoria(interval);`)
}
