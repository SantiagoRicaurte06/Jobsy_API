# Evidencia: purga de soporte.auditoria (Jobsy_API#26)

Fecha: 2026-12-02. PostgreSQL 16.9 portátil. Base desechable `prueba_purga` creada con `05_auditoria.sql` y `19_purga_auditoria.sql`; este último se aplicó dos veces para comprobar que es idempotente. `app_prueba` tiene los mismos permisos que `jobsy_app` (`SELECT, INSERT, UPDATE, DELETE` sobre `soporte`).

Filas sembradas: `/vieja1` (hace 5 años), `/vieja2` (hace 4 años), `/reciente1` (hace 2 años) y `/hoy`.

**AC-02: el usuario de las APIs no puede purgar**
```
app_prueba=> DELETE FROM soporte.auditoria WHERE ruta='/vieja1';
ERROR:  soporte.auditoria es de solo insercion
app_prueba=> SELECT soporte.purgar_auditoria();
ERROR:  permission denied for function purgar_auditoria
app_prueba=> ALTER TABLE soporte.auditoria DISABLE TRIGGER tr_auditoria_inmutable;
ERROR:  must be owner of table auditoria
```

**Protección ante un plazo erróneo**
```
postgres=# SELECT soporte.purgar_auditoria(interval '1 month');
ERROR:  plazo de retencion invalido (1 mon): minimo 1 anio
```

**AC-01 y AC-03: purga con plazo de 3 años**
```
postgres=# SELECT soporte.purgar_auditoria(interval '3 years') AS filas;
 filas
-------
     2
postgres=# SELECT ruta, accion, detalle FROM soporte.auditoria ORDER BY id_auditoria;
 /reciente1 | peticion        |
 /hoy       | peticion        |
            | purga_auditoria | {"plazo" : "3 years", "corte" : "2023-12-03T04:15:46", "desde" : "2021-12-02T23:15:46", "hasta" : "2022-12-02T23:15:46", "filas" : 2, "ejecutor" : "postgres"}
```

**El trigger queda activo después de la purga**
```
postgres=# DELETE FROM soporte.auditoria WHERE accion='purga_auditoria';
ERROR:  soporte.auditoria es de solo insercion
```

Pendiente legal, fuera del alcance: el plazo definitivo y si se excluyen las filas ligadas a reclamaciones abiertas.
