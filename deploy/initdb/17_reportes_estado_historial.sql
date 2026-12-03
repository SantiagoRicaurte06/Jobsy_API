-- Estados de reportes con responsable e historial (juanezzzzz/MID_JOBSY#64).
-- Es la migracion Up() de
--   Catalogo_api/database/migrations/20261203_100000_reporte_resuelto.go
--   Soporte_API/database/migrations/20261203_110000_reporte_asignado_historial.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

INSERT INTO catalogo.estados (contexto, nombre, descripcion)
SELECT 'reporte', 'resuelto', 'Soporte dio el caso por resuelto; el usuario puede reabrirlo durante 7 dias'
WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'reporte' AND nombre = 'resuelto');

ALTER TABLE soporte.reportes ADD COLUMN IF NOT EXISTS id_asignado INT REFERENCES core.usuarios(id_usuarios);

CREATE TABLE IF NOT EXISTS soporte.reporte_historial (
    id_reporte_historial SERIAL    PRIMARY KEY,
    id_reportes          INT       NOT NULL REFERENCES soporte.reportes(id_reportes),
    estado_anterior      VARCHAR(30) NOT NULL,
    estado_nuevo         VARCHAR(30) NOT NULL,
    id_actor             INT       NOT NULL REFERENCES core.usuarios(id_usuarios),
    motivo               TEXT      NOT NULL DEFAULT '',
    creado_en            TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS ix_reporte_historial_reporte ON soporte.reporte_historial (id_reportes);
