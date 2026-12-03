-- Un nombre por categoria activa (sin distinguir mayusculas). Es la migracion Up() de
--   Tienda_APi/database/migrations/20261203_010000_categoria_nombre_unico.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

UPDATE tienda.categorias_tienda c SET nombre = left(c.nombre, 90) || ' (' || c.id_categorias_tienda || ')'
WHERE activa AND EXISTS (SELECT 1 FROM tienda.categorias_tienda o
  WHERE o.activa AND lower(btrim(o.nombre)) = lower(btrim(c.nombre))
  AND o.id_categorias_tienda < c.id_categorias_tienda);

CREATE UNIQUE INDEX IF NOT EXISTS ux_categorias_tienda_nombre
  ON tienda.categorias_tienda (lower(btrim(nombre))) WHERE activa;
