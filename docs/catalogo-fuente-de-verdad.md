# Catálogo: fuente de verdad (Jobsy_API#31)

**Fuente de verdad:** las migraciones de `Catalogo_api/database/migrations/` (y las de cada API para sus tablas). `deploy/initdb/` es su **espejo** para crear una base nueva en Docker: cada valor que agrega una migración se copia en un archivo idempotente de `initdb` (`01_jobsy_catalogos.sql` para la carga base, y archivos numerados para lo nuevo: `08_estados_completos`, `12_pedido_procesando`, `15_pedido_devolucion`, `17_reportes_estado_historial`, `20_retirar_hoja_vida`).

Regla al agregar un estado o tipo:
1. Migración en `Catalogo_api` (`INSERT ... WHERE NOT EXISTS` / `ON CONFLICT DO NOTHING`).
2. El mismo SQL en un archivo nuevo de `deploy/initdb/` (o en `01_jobsy_catalogos.sql`).
3. Si el MID lo usa por nombre, agregarlo a `EstadosRequeridos` (`MID_JOBSY/services/catalogo.go`): al arrancar, el MID registra `faltan estados en catalogo.estados` si una base no lo tiene.
4. Una base existente se actualiza con las migraciones (`iniciar-local.ps1` las reaplica en local; en Docker, aplicar el archivo de `initdb` a mano).

## Revisión de los demás catálogos (2026-12-03)
Comparación entre una base nueva solo con `initdb` (`jobsy_limpia`) y la base de desarrollo migrada (`jobsy_api`):

| Tabla | initdb | migrada | Resultado |
|---|---|---|---|
| estados | 42 | 39 | la base de desarrollo no tenía las 3 migraciones nuevas (`pedido/procesando`, `pedido/devolucion_solicitada`, `reporte/resuelto`); se aplican al arrancar con `iniciar-local.ps1` |
| tipos | 30 activos | 31 | la diferencia es `documento_usuario/hoja_vida`, retirado a propósito (Front#99) |
| turnos | 5 | 5 | igual |
| dias_semana | 7 | 7 | igual |
| generos | 3 | 3 | igual |
| modalidades_trabajo | 6 | 6 | igual |
| niveles_experiencia | 3 | 3 | igual |
| modalidades_suscripcion | 2 | 2 | igual |

Consulta para repetirla:
```sql
SELECT contexto || '/' || nombre FROM catalogo.estados ORDER BY 1;  -- en cada base, y comparar con diff
```
