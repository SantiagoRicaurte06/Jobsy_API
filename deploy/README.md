# Despliegue del backend

Todo el backend (Postgres, las 7 APIs, el MID y Caddy) corre en un solo servidor con
Docker Compose. El front va aparte, en Vercel.

```
front (Vercel) ──HTTPS──> caddy :443 ──> mid :9090 ──> 7 APIs ──> db
                          (lo unico publico)          (red interna de Docker)
```

## Requisitos

- Un servidor Linux con Docker y el plugin compose (1 vCPU / 2 GB alcanza).
- Un dominio con un registro **A** apuntando a la IP del servidor (ej. `api.tudominio.com`).
- Puertos **80 y 443** abiertos. No abrir 5432 ni 8081-8087.

## Primera vez

```bash
mkdir ~/jobsy && cd ~/jobsy
git clone https://github.com/SantiagoRicaurte06/Jobsy_API.git
git clone https://github.com/juanezzzzz/MID_JOBSY.git
# Hoy se despliega develop: main de MID_JOBSY solo tiene el README y el de
# Jobsy_API no tiene estos archivos. Cambiar a main cuando se fusione.
git -C Jobsy_API checkout develop && git -C MID_JOBSY checkout develop

cd Jobsy_API/deploy
cp .env.ejemplo .env
nano .env                  # dominio, URL del front y claves (openssl rand -base64 48)
docker compose up -d --build
docker compose ps          # todo "running"; mid y db "healthy"
curl https://api.tudominio.com/api/salud
docker compose exec -T mid sh -s < verificar-salud.sh   # MID y las 7 APIs
```

La primera vez Postgres carga `initdb/` (esquema y datos de ejemplo) y crea el usuario
`jobsy_app`, que solo lee y escribe datos. Eso pasa **solo con el volumen vacio**.

Despues, en Vercel: `environment.prod.ts` del front debe tener
`apiUrl: 'https://api.tudominio.com/api'`, y `URL_FRONT` en `.env` el dominio exacto del front.

## Actualizar

```bash
cd ~/jobsy
git -C Jobsy_API pull && git -C MID_JOBSY pull
cd Jobsy_API/deploy && docker compose up -d --build
```

Los cambios de esquema **no** se aplican solos: `initdb/` solo corre la primera vez.
Cada migracion nueva se aplica a mano:

```bash
docker compose exec -T db psql -U postgres -d jobsy_api -v ON_ERROR_STOP=1 < cambio.sql
```

## Datos: produccion y demostracion

| Conjunto | Archivos | Se carga |
|---|---|---|
| Esquema | `initdb/01_jobsy.sql`, `02_usuarios.sql` y cambios `04`-`29` | siempre, al crear el volumen |
| Catalogos de produccion | `initdb/01_jobsy_catalogos.sql` (estados, tipos, roles, especialidades, metodos de pago...) | siempre; idempotente |
| Demostracion | `demo/01_demo.sql`: tres cuentas (`admin@jobsy.co`, la empleada `laura@jobsy.co` y el empleador `carlos@jobsy.co`), dos ofertas de carlos (una cerrada con contratación terminada y reseña mutua, otra activa con la postulación de laura pendiente), tres productos, un pedido entregado y reseñado y otro en camino con guía, un reporte resuelto, avisos, aceptaciones legales y bitácora | solo con `JOBSY_DEMO=1` al crear el volumen, o a mano: `docker compose exec -T db sh /demo/cargar.sh` |

La demo es idempotente (cada archivo se omite si ya se cargo) y no trae contrasenas: en
desarrollo las crea `MID_JOBSY/cmd/sembrar-credenciales` con la clave que se le pase.
Evidencia de carga en base limpia: `docs/evidencia-datos-iniciales.md`.

Al terminar, `cargar.sh` corre `demo/verificar.sql` y falla si algo no cuadra: calificaciones y
conteos derivados de reseñas y contrataciones reales, reseñas solo sobre servicios terminados o
compras entregadas, imágenes sin dominios externos, aceptaciones legales y pedidos con artículos.
Tras sembrar credenciales hay que relanzarlo para marcar los correos como verificados.

La única fuente de demostración es `demo/`. El respaldo `jobsy_api_2026-11-30.sql` se retiró
(Jobsy_API#30): traía calificaciones inventadas, productos duplicados y fotos de dominios
externos. Sigue en el historial de git si hiciera falta consultarlo.

## Pruebas de recorrido

`deploy/pruebas/recorridos.py` (Python 3, sin dependencias) recorre contra el MID: registro y
perfil; oferta, postulacion y contratacion; compra y reembolso demo; reporte, respuesta y
resolucion. Con `--solo-persistencia`, tras reiniciar, comprueba que lo creado sigue ahi.
Necesita la demo cargada y sus credenciales sembradas. Resultados: `docs/evidencia-recorridos.md`.

La cuenta nueva debe verificar su correo para postularse (MID_JOBSY#78). En local, arranca el MID sin
`MID_SMTP_HOST` para que el código quede en su log en lugar de enviarse, y pásale ese log:
`python recorridos.py --clave Jobsy2026 --log-mid ../../../.local/mid.log`. Las versiones legales
del registro se leen de `GET /api/legal/versiones`.

## Retencion de la bitacora (purga controlada)

`soporte.auditoria` es de solo insercion: nadie puede editar ni borrar filas, tampoco
`jobsy_app`. Las filas vencidas solo se suprimen con `soporte.purgar_auditoria`
(`initdb/19_purga_auditoria.sql`), que ejecuta `postgres`:

```bash
# 1. Cuantas filas se irian (el plazo lo fija el area legal; la politica dice "hasta 3 anios")
docker compose exec -T db psql -U postgres -d jobsy_api -c   "SELECT count(*), min(creado_en), max(creado_en) FROM soporte.auditoria WHERE creado_en < (now() AT TIME ZONE 'UTC') - interval '3 years'"
# 2. Respaldo previo (opcional, recomendado)
docker compose exec -T db pg_dump -U postgres -d jobsy_api -t soporte.auditoria > auditoria-$(date +%Y%m%d).sql
# 3. Purga: devuelve las filas borradas
docker compose exec -T db psql -U postgres -d jobsy_api -c "SELECT soporte.purgar_auditoria(interval '3 years')"
# 4. Constancia
docker compose exec -T db psql -U postgres -d jobsy_api -c   "SELECT creado_en, detalle FROM soporte.auditoria WHERE accion = 'purga_auditoria' ORDER BY creado_en DESC LIMIT 5"
```

- Solo borra filas con `creado_en` anterior al corte. Rechaza plazos menores de 1 año.
- `jobsy_app` recibe `permission denied` al ejecutarla y el trigger le rechaza cualquier `DELETE`.
- Cada purga deja una fila `purga_auditoria` con plazo, corte, rango purgado (`desde`, `hasta`), cantidad y ejecutor.
- Sin decision legal sobre reclamaciones abiertas, la funcion no excluye filas: antes de purgar, confirmar que
  ninguna reclamacion vigente depende de filas anteriores al corte (si alguna depende, ampliar el plazo).

Evidencia de la prueba en base desechable: `docs/evidencia-purga-auditoria.md`.

## Operacion

| Que | Comando |
|---|---|
| Logs de un servicio | `docker compose logs -f mid` |
| Consola SQL | `docker compose exec db psql -U postgres -d jobsy_api` |
| Backup | `docker compose exec -T db pg_dump -U postgres -Fc jobsy_api > jobsy_$(date +%F).dump` |
| Restaurar | `docker compose exec -T db pg_restore -U postgres -d jobsy_api --clean < archivo.dump` |
| Reiniciar uno | `docker compose restart empleo` |

Programar el backup con cron y copiarlo **fuera** del servidor. Los archivos que suben los
usuarios estan en el volumen `archivos_mid`: tambien entran en el backup.

## Pendiente antes de abrirlo al publico

- La base de produccion arranca **sin usuarios**: solo esquema y catalogos. El primer
  administrador se registra desde el front y se le asigna el rol a mano:
  `UPDATE core.usuarios SET id_roles_usuarios = 1 WHERE correo = '...';`
- La pasarela de pago necesita `MID_SECRETO_PASARELA` y que el proveedor apunte a
  `https://<DOMINIO_API>`.

Fuente de verdad del catálogo y cómo agregar un estado: `docs/catalogo-fuente-de-verdad.md`.
