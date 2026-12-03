# Evidencia: despliegue integrado y configuración de producción (Jobsy_API#23)

Fecha: 2026-12-02.

| Punto | Resolución |
|---|---|
| Compose sin `MID_GOOGLE_CLIENT_ID` | `docker-compose.yml` lo pasa desde `GOOGLE_CLIENT_ID` (`.env.ejemplo`); vacío apaga «Entrar con Google» |
| Front con `api.jobsy.com` fijo | `environment.prod.ts` debe apuntar a `https://<DOMINIO_API>/api` y `URL_FRONT` debe ser el origen exacto del front (CORS y enlaces de correo). Paso obligatorio del despliegue en `deploy/README.md`. El dominio real todavía no existe, así que el valor no se puede fijar en el código |
| Datos demo en el SQL inicial | separados en `deploy/demo/` (Jobsy_API#30). Producción arranca sin usuarios; demo solo con `JOBSY_DEMO=1` |
| Salud de los 7 servicios | `deploy/verificar-salud.sh` lee una tabla de cada API, además de `/api/salud` del MID |

## Salud sobre base inicializada desde cero
Base nueva `jobsy_limpia`: `initdb/*.sql` más `demo/cargar.sh`, con PostgreSQL 16.9, las 7 APIs y el MID compilados desde estas ramas.
```
$ URL_MID=http://localhost:9090 URL_CORE=http://localhost:8081 ... sh verificar-salud.sh
OK    mid
OK    core
OK    usuarios
OK    empleo
OK    catalogo
OK    tienda
OK    suscripciones
OK    soporte
Todo responde.
```
En el servidor: `docker compose exec -T mid sh -s < verificar-salud.sh`.

**No verificado aquí:** el `docker compose up` en un servidor con dominio y TLS. No hay servidor disponible en este entorno; el procedimiento está en `deploy/README.md`.
