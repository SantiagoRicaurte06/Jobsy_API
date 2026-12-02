-- =====================================================================
--  soporte.auditoria: bitacora de lo que hace cada usuario
--
--  La escribe el MID: una fila por peticion (metodo, ruta, resultado, IP,
--  navegador, dispositivo) y una fila por cada aceptacion de documentos
--  legales (que documento, que version, cuando y desde donde). Sirve de
--  prueba ante un reclamo o una demanda, asi que es de solo insercion: el
--  trigger impide editar o borrar filas, tambien al usuario de las APIs.
--
--  Idempotente: se puede correr sobre una base ya creada.
--    docker compose exec -T db psql -U postgres -d jobsy_api -v ON_ERROR_STOP=1 < initdb/05_auditoria.sql
-- =====================================================================

CREATE TABLE IF NOT EXISTS soporte.auditoria (
    id_auditoria   BIGSERIAL PRIMARY KEY,
    creado_en      TIMESTAMP    NOT NULL DEFAULT (now() AT TIME ZONE 'UTC'),
    id_usuarios    INTEGER      NULL,          -- NULL: visitante sin sesion
    accion         VARCHAR(40)  NOT NULL,      -- peticion | aceptacion_legal | ...
    metodo         VARCHAR(10)  NOT NULL DEFAULT '',
    ruta           VARCHAR(300) NOT NULL DEFAULT '',
    estado         INTEGER      NOT NULL DEFAULT 0,
    ip             VARCHAR(64)  NOT NULL DEFAULT '',
    agente_usuario VARCHAR(400) NOT NULL DEFAULT '',
    dispositivo    VARCHAR(64)  NOT NULL DEFAULT '',
    peticion_id    VARCHAR(64)  NOT NULL DEFAULT '',
    detalle        TEXT         NOT NULL DEFAULT ''
);

CREATE INDEX IF NOT EXISTS ix_auditoria_usuario ON soporte.auditoria (id_usuarios, creado_en DESC);
CREATE INDEX IF NOT EXISTS ix_auditoria_accion  ON soporte.auditoria (accion, creado_en DESC);

CREATE OR REPLACE FUNCTION soporte.auditoria_inmutable() RETURNS trigger AS $$
BEGIN
    RAISE EXCEPTION 'soporte.auditoria es de solo insercion';
END
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS tr_auditoria_inmutable ON soporte.auditoria;
CREATE TRIGGER tr_auditoria_inmutable
    BEFORE UPDATE OR DELETE ON soporte.auditoria
    FOR EACH ROW EXECUTE FUNCTION soporte.auditoria_inmutable();

DROP TRIGGER IF EXISTS tr_auditoria_sin_truncate ON soporte.auditoria;
CREATE TRIGGER tr_auditoria_sin_truncate
    BEFORE TRUNCATE ON soporte.auditoria
    FOR EACH STATEMENT EXECUTE FUNCTION soporte.auditoria_inmutable();
