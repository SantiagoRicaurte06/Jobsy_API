-- Fecha de cierre de cada oferta y marca de las de contratacion directa (MID_JOBSY#89). Es la migracion Up() de
--   Empleo_API/database/migrations/20261204_060000_cerrada_en_ofertas.go
-- Idempotente.
ALTER TABLE empleo.ofertas ADD COLUMN IF NOT EXISTS cerrada_en timestamp without time zone;
UPDATE empleo.ofertas o SET cerrada_en = o.actualizado_en
	FROM catalogo.estados e
	WHERE e.id_estado = o.id_estado AND e.contexto = 'oferta' AND e.nombre = 'cerrada' AND o.cerrada_en IS NULL;
-- Ofertas que respaldan una contratacion directa: no se publicaron. Las
-- anteriores no se pueden distinguir con certeza y quedan en false.
ALTER TABLE empleo.ofertas ADD COLUMN IF NOT EXISTS dirigida boolean NOT NULL DEFAULT false;
