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

## Historial de 12 meses y reseñas de producto (segunda iteración)
- `initdb/06_resenas_productos.sql`: una base nueva creada solo con initdb no tenía `tienda.resenas_productos` (solo la creaba la migración de Tienda_APi), así que la tienda fallaba al reseñar.
- `demo/04_historial_y_resenas.sql`: reparte la fecha de alta de usuarios, ofertas, postulaciones y contrataciones de la demo en los últimos 12 meses (regla fija por id) y añade reseñas verificadas de laura sobre lo que recibió en su pedido entregado.

Verificación sobre `jobsy_limpia` (initdb + demo 01–03), cargando 04 dos veces:
```
06 + 10 (initdb)                 -> sin errores
demo/04 (1.ª)                    -> sin errores
demo/04 (2.ª)                    -> "historial y resenas de demo ya cargados: se omite"
resenas_productos                -> 2 (verificadas, compra entregada)
meses distintos core.usuarios    -> 13
meses distintos contrataciones   -> 5   (hay pocas filas en la demo base)
reseñas activas duplicadas       -> 0
```

## Demo mínima (2026-12-06)
Los cinco archivos `demo/01`–`05` (54 usuarios) se reemplazaron por un solo `demo/01_demo.sql`, pequeño y conectado:

- **cuentas:** `admin@jobsy.co`, la empleada `laura@jobsy.co` y el empleador `carlos@jobsy.co`;
- **ofertas de carlos:**
  - oferta 1 cerrada: postulación aceptada, contratación completada y reseña mutua;
  - oferta 2 activa: postulación de laura pendiente;
- **productos:** tres, con imágenes locales `/fotos/*.webp`;
- **pedidos:**
  - el de laura está entregado y reseñado;
  - el de carlos está enviado, con guía;
- **soporte:** un reporte de laura resuelto por el admin, con mensajes e historial;
- **otros:** avisos, aceptaciones legales y bitácora.

`verificar.sql` ya no exige un ejemplo de cada estado de oferta y de pedido.

Verificación sobre una base nueva (`initdb/*.sql` + `demo/cargar.sh` dos veces):
```
cargar.sh (1.ª)  -> demo cargada y consistente
cargar.sh (2.ª)  -> demo ya cargada: se omite / demo cargada y consistente
usuarios=3 productos=3 ofertas=2 pedidos=2 postulaciones=2
laura: rating 5.00, total_resenas 1, total_trabajos 1 (derivados por initdb/21-22)
```
