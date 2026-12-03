-- Una resena activa por usuario y producto. Es la migracion Up() de
--   Tienda_APi/database/migrations/20261202_020000_resena_unica_producto.go
-- Solo si la tabla ya existe (la crea la migracion 20261126_150000).
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

DO $$
BEGIN
  IF to_regclass('tienda.resenas_productos') IS NOT NULL THEN
    UPDATE tienda.resenas_productos r SET activo = false
    WHERE activo AND EXISTS (SELECT 1 FROM tienda.resenas_productos o
      WHERE o.activo AND o.id_productos = r.id_productos AND o.id_usuarios = r.id_usuarios
      AND o.id_resenas_productos < r.id_resenas_productos);
    CREATE UNIQUE INDEX IF NOT EXISTS ux_resenas_productos_usuario
      ON tienda.resenas_productos (id_productos, id_usuarios) WHERE activo;
  END IF;
END $$;
