#!/bin/sh
# Carga la demo al crear el volumen solo si JOBSY_DEMO=1 (por defecto no).
# Produccion arranca sin usuarios de ejemplo (Jobsy_API#23, #30).
set -e
if [ "${JOBSY_DEMO:-0}" = "1" ]; then
  echo "JOBSY_DEMO=1: cargando datos de demostracion"
  PGDATABASE="$POSTGRES_DB" PGUSER="$POSTGRES_USER" sh /demo/cargar.sh
fi
