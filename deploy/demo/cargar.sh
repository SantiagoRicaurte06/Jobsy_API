#!/bin/sh
# Carga los datos de DEMOSTRACION sobre una base ya creada con initdb/.
# Idempotente: cada archivo se omite si ya se cargo. Nunca en produccion.
#   docker compose exec -T db sh /demo/cargar.sh           (desde deploy/)
#   PGHOST=localhost PGPORT=55432 PGUSER=postgres sh demo/cargar.sh
set -e
DIR=$(cd "$(dirname "$0")" && pwd)
BD=${PGDATABASE:-jobsy_api}
SEC="$DIR/../initdb/03_secuencias.sql"
[ -f "$SEC" ] || SEC=/docker-entrypoint-initdb.d/03_secuencias.sql
for f in "$DIR"/0*.sql; do
  psql -v ON_ERROR_STOP=1 -q -d "$BD" -f "$f"
  # La demo base inserta ids fijos: las secuencias van al maximo de cada tabla.
  psql -v ON_ERROR_STOP=1 -q -d "$BD" -f "$SEC"
done
# Las columnas de reputacion se derivan de lo cargado (MID_JOBSY#73, #74).
INI=$(dirname "$SEC")
for f in "$INI"/2[1-9]_recalcular_*.sql; do
  [ -f "$f" ] && psql -v ON_ERROR_STOP=1 -q -d "$BD" -f "$f"
done
# Las cuentas de demostracion nacen con el correo verificado, salvo una para
# probar el caso sin verificar (MID_JOBSY#78). Las credenciales las crea
# MID_JOBSY/cmd/sembrar-credenciales: relanzar este script despues.
psql -v ON_ERROR_STOP=1 -q -d "$BD" -c "UPDATE core.credenciales SET correo_verificado_en = creado_en WHERE correo_verificado_en IS NULL AND id_usuarios <> (SELECT id_usuarios FROM core.usuarios WHERE correo = 'demo.empleado50@jobsy.co');"
psql -v ON_ERROR_STOP=1 -q -d "$BD" -c "UPDATE core.credenciales SET correo_verificado_en = NULL WHERE id_usuarios = (SELECT id_usuarios FROM core.usuarios WHERE correo = 'demo.empleado50@jobsy.co');"
# Consistencia (Jobsy_API#30): cualquier fila es un problema.
PROBLEMAS=$(psql -v ON_ERROR_STOP=1 -At -F ': ' -d "$BD" -f "$DIR/verificar.sql")
if [ -n "$PROBLEMAS" ]; then
  echo "La demo no es consistente:"; echo "$PROBLEMAS"; exit 1
fi
echo "demo cargada y consistente"
