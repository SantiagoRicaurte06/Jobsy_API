-- Una resena activa por autor y contratacion. Es la migracion Up() de
--   Empleo_API/database/migrations/20261202_050000_resena_unica_contratacion.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

UPDATE empleo.resenas r SET activo = false
WHERE activo AND EXISTS (SELECT 1 FROM empleo.resenas o
    WHERE o.activo AND o.id_postulaciones = r.id_postulaciones AND o.id_reviewer = r.id_reviewer
    AND o.id_resenas < r.id_resenas);

CREATE UNIQUE INDEX IF NOT EXISTS ux_resenas_autor_postulacion
    ON empleo.resenas (id_postulaciones, id_reviewer) WHERE activo;
