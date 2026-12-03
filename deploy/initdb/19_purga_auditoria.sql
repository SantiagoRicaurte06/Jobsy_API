-- =====================================================================
--  Purga controlada de soporte.auditoria por retencion (Jobsy_API#26)
--
--  soporte.auditoria es de solo insercion (05_auditoria.sql). La unica via
--  para suprimir filas vencidas es esta funcion:
--    * solo borra filas con creado_en anterior a (ahora - plazo);
--    * se niega con plazos menores de 1 anio (proteccion ante un error);
--    * la ejecuta solo el dueno (postgres) o quien reciba EXECUTE a mano:
--      jobsy_app no puede (sin EXECUTE, y no es dueno de la tabla para
--      desactivar el trigger);
--    * deja una fila 'purga_auditoria' en la propia bitacora con el corte,
--      el rango purgado, la cantidad y quien la ejecuto.
--  El plazo (la politica dice "hasta 3 anios") es decision legal: se pasa
--  como argumento y por defecto es 3 anios.
--
--  Uso (ver deploy/README.md):
--    SELECT soporte.purgar_auditoria(interval '3 years');
--  Idempotente: se puede correr sobre una base ya creada.
-- =====================================================================

CREATE OR REPLACE FUNCTION soporte.purgar_auditoria(p_plazo interval DEFAULT interval '3 years')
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
$$;

REVOKE ALL ON FUNCTION soporte.purgar_auditoria(interval) FROM PUBLIC;
