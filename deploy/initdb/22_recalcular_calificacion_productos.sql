-- Recalcula la calificacion de los productos desde sus resenas activas
-- (MID_JOBSY#74). Es la migracion Up() de
--   Tienda_APi/database/migrations/20261204_000000_recalcular_calificacion_productos.go
-- Idempotente. demo/cargar.sh la vuelve a correr tras cargar la demo.
-- Comprobacion: debe devolver 0.
--   SELECT count(*) FROM tienda.productos p WHERE total_resenas <> (
--     SELECT count(*) FROM tienda.resenas_productos r WHERE r.id_productos = p.id_productos AND r.activo);

UPDATE tienda.productos p SET
  rating_promedio = COALESCE((SELECT ROUND(AVG(r.calificacion), 2) FROM tienda.resenas_productos r
    WHERE r.id_productos = p.id_productos AND r.activo), 0),
  total_resenas = (SELECT COUNT(*) FROM tienda.resenas_productos r
    WHERE r.id_productos = p.id_productos AND r.activo);
