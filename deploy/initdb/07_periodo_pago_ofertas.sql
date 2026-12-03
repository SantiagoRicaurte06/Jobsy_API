-- Periodo de pago de las ofertas. Es la migracion Up() de
--   Empleo_API/database/migrations/20261201_000000_periodo_pago_ofertas.go
-- tarifa_hora guardaba igual tarifas por hora que salarios mensuales; ahora
-- periodo_pago dice a que periodo corresponde ese valor.
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

ALTER TABLE empleo.ofertas
    ADD COLUMN IF NOT EXISTS periodo_pago VARCHAR(10) NOT NULL DEFAULT 'hora'
    CHECK (periodo_pago IN ('hora', 'quincena', 'mes'));

-- 500.000 o mas no puede ser una tarifa por hora: son salarios mensuales.
UPDATE empleo.ofertas SET periodo_pago = 'mes'
WHERE periodo_pago = 'hora' AND tarifa_hora >= 500000;
