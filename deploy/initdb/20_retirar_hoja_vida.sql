-- Retira el tipo de documento hoja_vida (SantiagoRicaurte06/Jobsy_Front#99,
-- Jobsy_API#30): la hoja de vida la genera el sistema y ya no se sube.
-- Es la migracion Up() de
--   Catalogo_api/database/migrations/20261203_140000_retirar_hoja_vida.go
-- Se desactiva en lugar de borrar para no romper documentos antiguos.
-- Idempotente.

UPDATE catalogo.tipos SET activo = false, actualizado_en = now()
WHERE contexto = 'documento_usuario' AND nombre = 'hoja_vida' AND activo;
