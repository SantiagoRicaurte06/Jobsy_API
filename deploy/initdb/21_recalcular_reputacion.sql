-- Recalcula la reputacion de los perfiles de empleado desde sus resenas y
-- contrataciones (MID_JOBSY#73). Es la migracion Up() de
--   Empleo_API/database/migrations/20261204_000000_recalcular_reputacion.go
-- Idempotente. demo/cargar.sh la vuelve a correr tras cargar la demo.
-- Comprobacion: debe devolver 0 filas.
--   SELECT p.id_usuarios FROM empleo.perfiles_empleado p WHERE p.total_resenas <> (
--     SELECT COUNT(*) FROM empleo.resenas r JOIN catalogo.tipos t ON t.id_tipo = r.id_tipo
--     WHERE t.nombre = 'empleador_a_empleado' AND r.id_reviewed = p.id_usuarios AND r.activo);

UPDATE empleo.perfiles_empleado p SET
  rating_promedio = COALESCE((
    SELECT ROUND(AVG(r.calificacion), 2) FROM empleo.resenas r
    JOIN catalogo.tipos t ON t.id_tipo = r.id_tipo AND t.contexto = 'resena' AND t.nombre = 'empleador_a_empleado'
    WHERE r.id_reviewed = p.id_usuarios AND r.activo), 0),
  total_resenas = (
    SELECT COUNT(*) FROM empleo.resenas r
    JOIN catalogo.tipos t ON t.id_tipo = r.id_tipo AND t.contexto = 'resena' AND t.nombre = 'empleador_a_empleado'
    WHERE r.id_reviewed = p.id_usuarios AND r.activo),
  total_trabajos = (
    SELECT COUNT(*) FROM empleo.contrataciones c
    JOIN catalogo.estados e ON e.id_estado = c.id_estado AND e.contexto = 'contratacion' AND e.nombre = 'completada'
    WHERE c.id_empleado = p.id_usuarios AND c.activo);
