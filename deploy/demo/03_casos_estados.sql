-- =====================================================================
--  Demo: casos limite y todos los estados nuevos (Jobsy_API#30)
--  Requiere demo/01_demo_base.sql y los initdb hasta 19.
--    * admin de demo (admin@jobsy.co) para el panel y como responsable;
--    * 50 empleados de demo para probar buscador y paginas, con
--      modalidades, anios de experiencia y privacidad en ambos valores;
--    * un pedido por estado (pendiente ... devolucion_solicitada);
--    * reportes resuelto y cerrado con responsable e historial (MID#64);
--    * notificaciones por evento.
--  Idempotente: si ya se cargo (existe admin@jobsy.co) no hace nada.
-- =====================================================================
SELECT EXISTS (SELECT 1 FROM core.usuarios WHERE correo = 'admin@jobsy.co') AS casos_cargados \gset
\if :casos_cargados
\echo 'casos de estados ya cargados: se omite'
\else
BEGIN;

INSERT INTO core.usuarios (nombre, apellido, correo, telefono, ciudad, fecha_nacimiento, id_genero, nacionalidad, foto_url, id_roles_usuarios)
VALUES ('Admin', 'Demo', 'admin@jobsy.co', '3000000000', 'Bogotá', '1990-01-01', 1, 'Colombiana', '', 1);

-- 50 empleados: ciudades, niveles, turnos y modalidades rotando; la mitad
-- con perfil publico y aparicion en busquedas, la otra mitad no.
INSERT INTO core.usuarios (nombre, apellido, correo, telefono, ciudad, fecha_nacimiento, id_genero, nacionalidad, foto_url, id_roles_usuarios, perfil_publico)
SELECT 'Empleado' || lpad(g::text, 2, '0'), 'Demo', 'demo.empleado' || lpad(g::text, 2, '0') || '@jobsy.co',
       '300' || lpad(g::text, 7, '0'), (ARRAY['Bogotá','Medellín','Cali','Barranquilla','Bucaramanga'])[1 + g % 5],
       DATE '1980-01-01' + g * 200, 1 + g % 2, 'Colombiana', '', 2, g % 2 = 0
FROM generate_series(1, 50) AS g;

INSERT INTO empleo.perfiles_empleado (id_usuarios, bio, id_nivel_experiencia, anios_experiencia, tarifa_hora,
       id_modalidad_trabajo, id_turno_preferido, barrio_zona, aparecer_busquedas, verificado)
SELECT u.id_usuarios, 'Perfil de demostracion ' || u.nombre,
       (SELECT min(id_nivel_experiencia) FROM catalogo.niveles_experiencia) + (g % 3),
       g % 16,                                   -- 0 (limite) a 15 anios
       15000 + (g % 10) * 2500,
       (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo ORDER BY id_modalidad_trabajo OFFSET (g % 4) LIMIT 1),
       (SELECT id_turno FROM catalogo.turnos ORDER BY id_turno OFFSET (g % 3) LIMIT 1),
       'Zona ' || g, g % 2 = 0, g % 3 = 0
FROM generate_series(1, 50) AS g
JOIN core.usuarios u ON u.correo = 'demo.empleado' || lpad(g::text, 2, '0') || '@jobsy.co';

-- Un pedido de laura (1) por cada estado, en el carrito 1 de la demo base.
INSERT INTO tienda.facturacion (id_usuarios, id_carritos, id_estado, subtotal, total, factura_nombre, factura_correo, factura_ciudad, creado_en)
SELECT 1, 1, e.id_estado, 50000, 50000, 'Laura Martínez', 'laura@jobsy.co', 'Medellín', now() - (n || ' days')::interval
FROM unnest(ARRAY['pendiente','pagado','procesando','enviado','entregado','cancelado','reembolsado','devolucion_solicitada'])
     WITH ORDINALITY AS s(nombre, n)
JOIN catalogo.estados e ON e.contexto = 'pedido' AND e.nombre = s.nombre;

-- Reportes resuelto y cerrado con responsable e historial.
WITH r AS (
    INSERT INTO soporte.reportes (id_usuarios, id_tipo, descripcion, id_estado, id_asignado)
    SELECT 2, (SELECT id_tipo FROM catalogo.tipos WHERE contexto='reporte' AND nombre='sugerencia'),
           s.texto, (SELECT id_estado FROM catalogo.estados WHERE contexto='reporte' AND nombre=s.estado),
           (SELECT id_usuarios FROM core.usuarios WHERE correo='admin@jobsy.co')
    FROM (VALUES ('Sugiero filtrar empleados por barrio.', 'resuelto'),
                 ('No puedo cambiar mi foto de perfil.',   'cerrado')) AS s(texto, estado)
    RETURNING id_reportes, id_estado
)
INSERT INTO soporte.reporte_historial (id_reportes, estado_anterior, estado_nuevo, id_actor, motivo)
SELECT r.id_reportes, h.de, h.a, (SELECT id_usuarios FROM core.usuarios WHERE correo='admin@jobsy.co'), h.motivo
FROM r
JOIN catalogo.estados e ON e.id_estado = r.id_estado
JOIN (VALUES ('resuelto','abierto','en_revision',''), ('resuelto','en_revision','respondido',''), ('resuelto','respondido','resuelto',''),
             ('cerrado','abierto','cerrado','Duplicado de un reporte anterior')) AS h(final, de, a, motivo)
  ON h.final = e.nombre;

-- Notificaciones de ejemplo, una por tipo.
INSERT INTO usuarios.notificaciones (id_usuarios, id_tipo, titulo, cuerpo, url_destino, leida)
SELECT 1, t.id_tipo, 'Ejemplo: ' || t.nombre, 'Notificacion de demostracion', '/app', t.nombre = 'sistema'
FROM catalogo.tipos t WHERE t.contexto = 'notificacion';

COMMIT;
\endif
