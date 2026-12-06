-- =====================================================================
--  Demo: requerimientos de la segunda auditoria (Jobsy_API#30, reapertura)
--  Requiere demo/01 a 04 e initdb hasta 29.
--    * contratacion 1 completada: las resenas de la demo base quedan sobre
--      servicios terminados (las calificaciones las recalculan 21 y 22);
--    * empleadora sin resenas (marta) y empleados sin resenas (los 50 de 03);
--    * ofertas en activa, pausada, cerrada, borrada y vencida, con fechas
--      repartidas para analiticas (MID#88, MID#89);
--    * pedidos con seguimiento y con un articulo cada uno (MID#84);
--    * disponibilidad con una franja corta, varias franjas y dias sueltos (MID#72);
--    * documentos pendiente, verificado, rechazado y reemplazado (MID#80);
--    * productos con varias imagenes locales, varios destacados y una
--      categoria sin destacados (MID#76, Front#120);
--    * imagenes sin dominios externos: fotos de /fotos del Front o vacias;
--    * aceptaciones legales vigentes (1.0) para todos los usuarios de la
--      demo y peticiones de ejemplo en la bitacora (Front#128, MID#90).
--  Idempotente: si ya existe marta@jobsy.co no hace nada.
-- =====================================================================
SELECT EXISTS (SELECT 1 FROM core.usuarios WHERE correo = 'marta@jobsy.co') AS segunda_cargada \gset
\if :segunda_cargada
\echo 'demo de la segunda auditoria ya cargada: se omite'
\else
BEGIN;

-- ---- Resenas sobre servicios terminados ----------------------------
UPDATE empleo.contrataciones
SET id_estado = (SELECT id_estado FROM catalogo.estados WHERE contexto = 'contratacion' AND nombre = 'completada')
WHERE id_postulaciones = 1;

-- ---- Imagenes sin dominios externos ---------------------------------
UPDATE core.usuarios SET foto_url = '' WHERE foto_url ~* '^https?://';
DELETE FROM empleo.oferta_fotos WHERE url_foto ~* '^https?://';
INSERT INTO empleo.oferta_fotos (id_ofertas, url_foto, orden, es_principal)
SELECT o.id_ofertas, f.url, f.orden, f.orden = 1
FROM empleo.ofertas o
JOIN (VALUES (1, '/fotos/limpieza.webp', 1), (1, '/fotos/cocina.webp', 2),
             (2, '/fotos/limpieza.webp', 1), (3, '/fotos/ninos.webp', 1)) AS f(id, url, orden)
  ON f.id = o.id_ofertas;

-- ---- Empleadora sin resenas y sus ofertas en todos los estados -------
INSERT INTO core.usuarios (nombre, apellido, correo, telefono, ciudad, fecha_nacimiento, id_genero, nacionalidad, foto_url, id_roles_usuarios)
VALUES ('Marta', 'Rincón', 'marta@jobsy.co', '3011234567', 'Bogotá', '1979-06-15', 2, 'Colombiana', '', 3);

INSERT INTO empleo.ofertas
    (id_empleador, titulo, descripcion, id_tipo_inmueble, id_tamano_inmueble, num_habitaciones, num_banos,
     barrio, direccion, ciudad, tarifa_hora, horario_descripcion, id_modalidad_trabajo, insumos_cliente,
     id_tipo_mascota, id_estado, expira_en, creado_en, actualizado_en, cerrada_en)
SELECT CASE WHEN s.de_marta THEN (SELECT id_usuarios FROM core.usuarios WHERE correo = 'marta@jobsy.co') ELSE 2 END,
       s.titulo, 'Oferta de demostración (' || s.estado || ').', 2, 2, 3, 2,
       s.barrio, 'Cl ' || s.n || ' # 10-20', s.ciudad, 20000, 'Lun, Mie · 08:00 a 12:00', 1, TRUE,
       (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'mascota' AND nombre = 'ninguna'),
       (SELECT id_estado FROM catalogo.estados WHERE contexto = 'oferta' AND nombre = s.estado),
       now() + s.expira, now() - s.edad, now() - s.edad,
       CASE WHEN s.estado = 'cerrada' THEN now() - s.edad + interval '10 days' END
FROM (VALUES
    (1, 'Aseo semanal casa Cedritos',        'activa',  true,  'Cedritos',   'Bogotá',   interval '30 days',  interval '5 days'),
    (2, 'Planchado quincenal Chapinero',     'pausada', true,  'Chapinero',  'Bogotá',   interval '30 days',  interval '40 days'),
    (3, 'Limpieza de vidrios local',         'cerrada', false, 'Laureles',   'Medellín', interval '-20 days', interval '100 days'),
    (4, 'Cocina para evento familiar',       'borrada', false, 'Belén',      'Medellín', interval '10 days',  interval '200 days'),
    (5, 'Aseo de fin de mes (vencida)',      'activa',  false, 'Envigado',   'Envigado', interval '-3 days',  interval '300 days')
) AS s(n, titulo, estado, de_marta, barrio, ciudad, expira, edad);

-- ---- Pedidos: un articulo cada uno y seguimiento si salieron ---------
INSERT INTO tienda.pedido_items (id_pedidos, id_productos, cantidad, precio_unitario, subtotal)
SELECT f.id_pedidos, 3, 1, 12500, 12500
FROM tienda.facturacion f
WHERE NOT EXISTS (SELECT 1 FROM tienda.pedido_items i WHERE i.id_pedidos = f.id_pedidos);

UPDATE tienda.facturacion f
SET transportadora = 'Servientrega',
    numero_guia    = 'DEMO-' || lpad(f.id_pedidos::text, 6, '0'),
    enviado_en     = f.creado_en + interval '1 day',
    entregado_en   = CASE WHEN e.nombre IN ('entregado', 'devolucion_solicitada', 'reembolsado')
                          THEN f.creado_en + interval '3 days' END
FROM catalogo.estados e
WHERE e.id_estado = f.id_estado AND e.contexto = 'pedido'
  AND e.nombre IN ('enviado', 'entregado', 'devolucion_solicitada', 'reembolsado');

-- ---- Disponibilidad: casos para el filtro por dias sin horas ---------
INSERT INTO empleo.disponibilidad_empleado (id_perfiles_empleado, id_dia_semana, id_turno, hora_inicio, hora_fin)
SELECT p.id_perfiles_empleado, d.dia, d.turno, d.ini, d.fin
FROM (VALUES
    ('demo.empleado01@jobsy.co', 1, 1, '08:00', '10:00'),  -- una franja corta
    ('demo.empleado02@jobsy.co', 2, 1, '07:00', '11:00'),  -- varias franjas el mismo dia
    ('demo.empleado02@jobsy.co', 2, 2, '14:00', '18:00'),
    ('demo.empleado02@jobsy.co', 4, 2, '13:00', '17:00'),
    ('demo.empleado03@jobsy.co', 2, 4, '08:00', '16:00'),  -- dias sueltos
    ('demo.empleado03@jobsy.co', 6, 4, '08:00', '16:00')
) AS d(correo, dia, turno, ini, fin)
JOIN core.usuarios u ON u.correo = d.correo
JOIN empleo.perfiles_empleado p ON p.id_usuarios = u.id_usuarios;

-- Perfil incompleto: sin presentacion ni disponibilidad.
UPDATE empleo.perfiles_empleado SET bio = ''
WHERE id_usuarios = (SELECT id_usuarios FROM core.usuarios WHERE correo = 'demo.empleado08@jobsy.co');

-- ---- Documentos de verificacion en todos los estados -----------------
INSERT INTO empleo.documentos_usuario (id_usuarios, id_tipo, url_archivo, id_estado, notas, activo, verificado_en)
SELECT u.id_usuarios,
       (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'documento_usuario' AND nombre = 'antecedentes'),
       'demo/' || d.correo || '-' || d.estado || '.pdf',
       (SELECT id_estado FROM catalogo.estados WHERE contexto = 'documento' AND nombre = d.estado),
       d.notas, d.activo, CASE WHEN d.estado = 'verificado' THEN now() - interval '2 days' END
FROM (VALUES
    ('demo.empleado04@jobsy.co', 'pendiente',  '',                             true),
    ('demo.empleado05@jobsy.co', 'verificado', '',                             true),
    ('demo.empleado06@jobsy.co', 'rechazado',  'El documento no es legible.',  true),
    ('demo.empleado07@jobsy.co', 'rechazado',  'Venció hace más de un año.',   false), -- reemplazado
    ('demo.empleado07@jobsy.co', 'pendiente',  '',                             true)
) AS d(correo, estado, notas, activo)
JOIN core.usuarios u ON u.correo = d.correo;

-- ---- Productos: varias imagenes locales y destacados -----------------
UPDATE tienda.productos SET
    imagen_url = v.img,
    imagenes   = v.imgs,
    destacado  = v.destacado
FROM (VALUES
    (1, '/fotos/limpieza.webp', '["/fotos/limpieza.webp","/fotos/cocina.webp","/fotos/ropa.webp"]', true),
    (2, '/fotos/portada.webp',  '["/fotos/portada.webp","/fotos/limpieza.webp"]',                   true),
    (3, '/fotos/cocina.webp',   '["/fotos/cocina.webp"]',                                           false)
) AS v(id, img, imgs, destacado)
WHERE tienda.productos.id_productos = v.id;

-- Uniformes y ropa: productos sin destacados.
INSERT INTO tienda.productos (id_categorias_tienda, nombre, descripcion, id_tipo, precio, stock, imagen_url, imagenes, destacado, es_nuevo)
SELECT c.id_categorias_tienda, p.nombre, p.descripcion,
       (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'producto_tienda' ORDER BY id_tipo LIMIT 1),
       p.precio, p.stock, '/fotos/ropa.webp', '["/fotos/ropa.webp","/fotos/portada.webp"]', false, p.nuevo
FROM (VALUES ('Delantal impermeable',     'Delantal lavable con bolsillo frontal.', 24900, 40, true),
             ('Uniforme de dos piezas',   'Camisa y pantalón antifluidos.',         69900,  0, false)) AS p(nombre, descripcion, precio, stock, nuevo)
JOIN tienda.categorias_tienda c ON c.nombre = 'Uniformes y ropa';

-- ---- Aceptaciones legales vigentes y bitacora de ejemplo -------------
INSERT INTO soporte.auditoria (creado_en, id_usuarios, accion, metodo, ruta, estado, ip, agente_usuario, rol, detalle)
SELECT u.creado_en, u.id_usuarios, 'aceptacion_legal', 'POST', '/api/legal/aceptaciones', 204, '127.0.0.1', 'demo',
       r.nombre,
       '{"documentos":[{"documento":"terminos_usuarios","version":"1.0"},{"documento":"tratamiento_datos","version":"1.0"},'
       '{"documento":"condiciones_compra","version":"1.0"},{"documento":"autorizacion_perfil","version":"1.0"},'
       '{"documento":"referencias_consentidas","version":"1.0"},{"documento":"uso_imagen","version":"1.0"}]}'
FROM core.usuarios u
JOIN core.roles_usuarios r ON r.id_roles_usuarios = u.id_roles_usuarios
WHERE u.correo LIKE '%@jobsy.co';

INSERT INTO soporte.auditoria (creado_en, id_usuarios, accion, metodo, ruta, estado, ip, agente_usuario, rol, detalle)
SELECT now() - b.hace, u.id_usuarios, 'peticion', b.metodo, b.ruta, b.estado, '127.0.0.1', 'demo', r.nombre, b.detalle
FROM (VALUES
    ('carlos@jobsy.co', 'POST', '/api/empleo/ofertas',                 201, '',                                        interval '9 days'),
    ('laura@jobsy.co',  'POST', '/api/empleo/postulaciones',           201, '',                                        interval '8 days'),
    ('laura@jobsy.co',  'POST', '/api/usuarios/login',                 401, '{"email":"laura@jobsy.co"}',               interval '3 days'),
    ('admin@jobsy.co',  'PUT',  '/api/tienda/admin/pedidos/4/estado',  200, '{"estado":{"de":"pagado","a":"procesando"}}', interval '2 days')
) AS b(correo, metodo, ruta, estado, detalle, hace)
JOIN core.usuarios u ON u.correo = b.correo
JOIN core.roles_usuarios r ON r.id_roles_usuarios = u.id_roles_usuarios;

COMMIT;
\endif
