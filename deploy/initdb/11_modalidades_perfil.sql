-- Todas las modalidades elegidas por el empleado. Es la migracion Up() de
--   Empleo_API/database/migrations/20261202_030000_modalidades_perfil.go
-- Idempotente: se puede volver a correr sobre una base ya actualizada.

ALTER TABLE empleo.perfiles_empleado
    ADD COLUMN IF NOT EXISTS modalidades VARCHAR(100) NOT NULL DEFAULT '';

UPDATE empleo.perfiles_empleado p SET modalidades = CASE m.nombre
        WHEN 'por_horas' THEN 'por_horas'
        WHEN 'fines_semana' THEN 'fin_de_semana'
        ELSE 'jornada_completa' END
FROM catalogo.modalidades_trabajo m
WHERE m.id_modalidad_trabajo = p.id_modalidad_trabajo AND p.modalidades = '';
