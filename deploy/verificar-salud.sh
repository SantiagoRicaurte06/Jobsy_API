#!/bin/sh
# Comprueba que el MID y las 7 APIs responden con datos de la base (Jobsy_API#23).
# Las APIs solo se ven desde la red interna, asi que se corre dentro del MID:
#   docker compose exec -T mid sh -s < verificar-salud.sh
# En local (iniciar-local.ps1), con las URL por defecto:
#   URL_MID=http://localhost:9090 URL_CORE=http://localhost:8081 ... sh verificar-salud.sh
# Sale con 1 si alguno falla.
obtener() { if command -v wget >/dev/null 2>&1; then wget -qO- -T 5 "$1"; else curl -fsS -m 5 "$1"; fi; }
fallos=0
revisar() { # nombre url
  if r=$(obtener "$2" 2>&1) && echo "$r" | grep -q '"success": *true\|"estado": *"ok"'; then
    echo "OK    $1"
  else
    echo "FALLA $1 ($2)"; fallos=$((fallos + 1))
  fi
}
revisar mid           "${URL_MID:-http://localhost:9090}/api/salud"
revisar core          "${URL_CORE:-http://core:8081}/v1/roles_usuarios?limit=1"
revisar usuarios      "${URL_USUARIOS:-http://usuarios:8082}/v1/configuraciones?limit=1"
revisar empleo        "${URL_EMPLEO:-http://empleo:8083}/v1/especialidades?limit=1"
revisar catalogo      "${URL_CATALOGO:-http://catalogo:8084}/v1/estados?limit=1"
revisar tienda        "${URL_TIENDA:-http://tienda:8085}/v1/categorias_tienda?limit=1"
revisar suscripciones "${URL_SUSCRIPCIONES:-http://suscripciones:8086}/v1/planes?limit=1"
revisar soporte       "${URL_SOPORTE:-http://soporte:8087}/v1/reportes?limit=1"
[ "$fallos" -eq 0 ] && echo "Todo responde." || { echo "$fallos servicio(s) con fallo."; exit 1; }
