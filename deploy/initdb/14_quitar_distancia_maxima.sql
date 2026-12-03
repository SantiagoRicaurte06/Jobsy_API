-- Retira la distancia maxima de trabajo (Jobsy_Front#93). Es la migracion Up() de
--   Empleo_API/database/migrations/20261202_060000_quitar_distancia_maxima.go
-- Las bases nuevas ya no la crean (01_jobsy.sql); esto es para las existentes.
-- Idempotente. Hacer respaldo antes de correrla en produccion.

ALTER TABLE empleo.perfiles_empleado DROP COLUMN IF EXISTS distancia_max_km;
