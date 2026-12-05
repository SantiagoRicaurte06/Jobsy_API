-- Varias imagenes por producto (MID_JOBSY#76). Es la migracion Up() de
--   Tienda_APi/database/migrations/20261204_040000_imagenes_producto.go
-- Idempotente. La imagen_url actual pasa a ser la primera imagen.
ALTER TABLE tienda.productos ADD COLUMN IF NOT EXISTS imagenes text NOT NULL DEFAULT '[]';
UPDATE tienda.productos SET imagenes = json_build_array(imagen_url)::text
	WHERE imagenes IN ('', '[]') AND COALESCE(imagen_url, '') <> '';
