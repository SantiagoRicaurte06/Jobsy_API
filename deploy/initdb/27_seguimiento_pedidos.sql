-- Seguimiento del envio de un pedido (MID_JOBSY#84). Es la migracion Up() de
--   Tienda_APi/database/migrations/20261204_050000_seguimiento_pedidos.go
-- Idempotente.
ALTER TABLE tienda.facturacion
	ADD COLUMN IF NOT EXISTS transportadora varchar(60),
	ADD COLUMN IF NOT EXISTS numero_guia varchar(60),
	ADD COLUMN IF NOT EXISTS url_rastreo varchar(300),
	ADD COLUMN IF NOT EXISTS enviado_en timestamp without time zone,
	ADD COLUMN IF NOT EXISTS entregado_en timestamp without time zone;
