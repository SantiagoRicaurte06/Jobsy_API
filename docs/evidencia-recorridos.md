# Evidencia: recorridos con PostgreSQL y las siete APIs (Jobsy_API#24)

Fecha: 2026-12-02. Base nueva `jobsy_limpia` (`initdb` más `demo/cargar.sh`), PostgreSQL 16.9, las 7 APIs y el MID compilados desde las ramas de cierre. Credenciales de demo creadas con `MID_JOBSY/cmd/sembrar-credenciales -password <clave>`.

## Reproducir
```
python3 deploy/pruebas/recorridos.py --mid http://localhost:9090 --clave <clave>
# reiniciar los 8 servicios (iniciar-local.ps1 -Detener y luego iniciar-local.ps1, o docker compose restart)
python3 deploy/pruebas/recorridos.py --mid http://localhost:9090 --clave <clave> --solo-persistencia
```

## Resultado
```
== 1. Registro y perfil
OK    registro empleado: POST /api/usuarios/registro -> 201
OK    perfil propio: GET /api/usuarios/perfil -> 200
OK    editar perfil: PUT /api/usuarios/perfil -> 200
OK    perfil editado: GET /api/usuarios/perfil -> 200          (la ciudad editada persiste)
== 2. Oferta, postulacion y contratacion
OK    crear oferta: POST /api/empleo/ofertas -> 201
OK    postularse: POST /api/empleo/postulaciones -> 201
OK    revisar postulacion: PUT /api/empleo/postulaciones/5/estado -> 200
OK    contratar: POST /api/empleo/contrataciones -> 201
OK    ver contratacion (empleado): GET /api/empleo/contrataciones/5 -> 200
== 3. Compra y reembolso demo
OK    catalogo: GET /api/tienda/productos -> 200
OK    checkout tarjeta: POST /api/tienda/pedidos -> 201       (pagado en el checkout)
OK    reembolsar (admin): POST /api/tienda/admin/pedidos/13/reembolsar -> 200
OK    mis pedidos: GET /api/tienda/pedidos/mios -> 200        (el pedido figura «reembolsado»)
== 4. Reporte y respuesta
OK    crear reporte: POST /api/soporte/reportes -> 201
OK    responder (admin): POST /api/soporte/admin/reportes/7/mensajes -> 201
OK    resolver (admin): PUT /api/soporte/admin/reportes/7/estado -> 200
OK    hilo del usuario: GET /api/soporte/reportes/7/mensajes -> 200
OK    historial del usuario: GET /api/soporte/reportes/7/historial -> 200   (incluye el paso a «resuelto»)
Resultado: TODO OK

-- tras reiniciar las 7 APIs y el MID --
OK    perfil tras reinicio: GET /api/usuarios/perfil -> 200
OK    contratacion tras reinicio: GET /api/empleo/contrataciones/5 -> 200
OK    reporte tras reinicio: GET /api/soporte/reportes/7/mensajes -> 200   (la respuesta de soporte sigue)
Resultado: TODO OK
```

En la primera ejecución fallaron dos pasos. Eran expectativas del script, no errores del sistema:
- «aceptada» no se fija a mano: aceptar es contratar (MID, transiciones de postulación);
- el pago con tarjeta demo se aprueba en el checkout, y confirmarlo otra vez da 409.

Se corrigió el script, no el código.
