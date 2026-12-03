-- Estado pedido/procesando. Es la migracion Up() de
--   Catalogo_api/database/migrations/20261202_040000_pedido_procesando.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

INSERT INTO catalogo.estados (contexto, nombre, descripcion)
SELECT 'pedido', 'procesando', 'Pedido pagado en preparación para el despacho'
WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'procesando');
