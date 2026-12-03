# Evidencia: datos iniciales separados e idempotentes (Jobsy_API#30)

Fecha: 2026-12-02. PostgreSQL 16.9 portátil, base nueva `jobsy_limpia`.

## Inventario y destino
| Antes | Propósito | Ahora |
|---|---|---|
| `initdb/01_jobsy.sql`, sección de esquema | DDL | `initdb/01_jobsy.sql` (solo DDL) |
| `01_jobsy.sql`: catálogos, roles, estados, especialidades, inmuebles, métodos de pago, tipos de transacción, categorías | producción | `initdb/01_jobsy_catalogos.sql`, idempotente |
| `01_jobsy.sql`: usuarios 1-3, perfiles, ofertas, postulaciones, contrataciones, reseñas, reportes, productos, cupones, carritos, pedidos, pagos, saldo, métodos guardados | demo | `demo/01_demo_base.sql` |
| `initdb/06_seed_horarios.sql` | demo | `demo/02_horarios.sql` |
| (nuevo) | casos límite y estados nuevos | `demo/03_casos_estados.sql` |
| `catalogo.tipos` `documento_usuario/hoja_vida` | obsoleto (Front#99) | quitado de la semilla; `initdb/20_retirar_hoja_vida.sql` y su migración lo desactivan en bases existentes |

Otros obsoletos revisados:
- distancia máxima: ya retirada en `14_quitar_distancia_maxima.sql`;
- billetera: ya no existe como método; Nequi y Daviplata siguen, por nombre (Front#91);
- boletín: sin datos sembrados.

## Resultados
```
initdb/*.sql sobre base nueva                      -> sin errores
producción: usuarios=0 estados=42                  -> sin usuarios de ejemplo
initdb/01_jobsy_catalogos.sql por segunda vez      -> sin errores
demo/cargar.sh (1.ª)                               -> sin errores
demo/cargar.sh (2.ª)                               -> "demo base ya cargada: se omite" / "casos de estados ya cargados: se omite"
conteos 1.ª vs 2.ª carga (diff)                    -> SIN DUPLICADOS
  usuarios|54 perfiles|52 pedidos|11 reportes|5 historial|4 notif|4
estados de pedido  -> cancelado,devolucion_solicitada,entregado,enviado,pagado,pendiente,procesando,reembolsado
estados de reporte -> abierto,cerrado,en_revision,resuelto
privacidad         -> perfil_publico f=25 / t=29
INSERT nuevo en core.usuarios tras la demo          -> id 55 (secuencias ajustadas)
Catalogo_api/database estados_test.go              -> ok
```
Las FK impiden huérfanos: la carga falla entera si falta una referencia.

## No cubierto (queda para otra iteración)
- Analíticas con historial de 12 meses: los pedidos de demo cubren solo los últimos 8 días.
- Reseñas de producto.
