-- Estado pedido/devolucion_solicitada (MID#55). Es la migracion Up() de
--   Catalogo_api/database/migrations/20261202_070000_pedido_devolucion.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

INSERT INTO catalogo.estados (contexto, nombre, descripcion)
SELECT 'pedido', 'devolucion_solicitada', 'El comprador pidio la devolucion; falta la revision'
WHERE NOT EXISTS (SELECT 1 FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'devolucion_solicitada');
