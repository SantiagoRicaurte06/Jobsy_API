-- =====================================================================
--  Datos de DEMOSTRACION mínimos y conectados (Jobsy_API#30).
--
--  Tres cuentas, una por rol:
--    1 laura@jobsy.co   empleada   (perfil, disponibilidad, documento verificado)
--    2 carlos@jobsy.co  empleador  (publica las dos ofertas y compra en la tienda)
--    3 admin@jobsy.co   admin      (atendió el reporte y despachó los pedidos)
--
--  Lo que las une:
--    * oferta 1 (cerrada): laura se postuló, carlos la contrató, el servicio
--      terminó y se dejaron reseña mutua;
--    * oferta 2 (activa): laura se postuló y espera respuesta, así carlos
--      puede probar revisar y contratar;
--    * tres productos; laura recibió el desengrasante y lo reseñó; el pedido
--      de carlos va en camino con guía;
--    * un reporte de laura resuelto por el admin, con mensajes e historial;
--    * avisos en la campana, aceptaciones legales vigentes y bitácora.
--
--  Las calificaciones y conteos no se escriben aquí: los derivan
--  initdb/21 y 22 desde las reseñas (cargar.sh los ejecuta).
--  Imágenes: solo rutas locales del Front (/fotos/...).
--  Idempotente: si laura@jobsy.co ya existe no hace nada.
-- =====================================================================
SELECT EXISTS (SELECT 1 FROM core.usuarios WHERE correo = 'laura@jobsy.co') AS demo_cargada \gset
\if :demo_cargada
\echo 'demo ya cargada: se omite'
\else
BEGIN;

-- ---- Cuentas ---------------------------------------------------------
INSERT INTO core.usuarios
    (id_usuarios, nombre, apellido, correo, telefono, ciudad, fecha_nacimiento,
     id_genero, nacionalidad, foto_url, id_roles_usuarios, creado_en)
VALUES
    (1, 'Laura',  'Martínez', 'laura@jobsy.co',  '3001112233', 'Medellín', '1995-04-12', 2, 'Colombiana', '', 2, now() - interval '120 days'),
    (2, 'Carlos', 'Gómez',    'carlos@jobsy.co', '3004445566', 'Medellín', '1988-09-30', 1, 'Colombiana', '', 3, now() - interval '110 days'),
    (3, 'Admin',  'Jobsy',    'admin@jobsy.co',  '3000000000', 'Bogotá',   '1990-01-01', 1, 'Colombiana', '', 1, now() - interval '200 days');

-- ---- Perfil de la empleada -------------------------------------------
INSERT INTO empleo.perfiles_empleado
    (id_perfiles_empleado, id_usuarios, bio, id_nivel_experiencia, anios_experiencia, tarifa_hora,
     id_modalidad_trabajo, id_turno_preferido, barrio_zona, aparecer_busquedas, verificado, modalidades)
VALUES
    (1, 1, 'Responsable y puntual. Cuatro años en aseo de apartamentos y cocina casera.',
     2, 4, 20000.00,
     (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'),
     1, 'Laureles', TRUE, TRUE, 'por_horas');

INSERT INTO empleo.TR_perfil_especialidades (id_perfiles_empleado, id_especialidades)
SELECT 1, id_especialidades FROM empleo.especialidades WHERE nombre IN ('Limpieza general', 'Cocina y alimentación');

-- Lunes, miércoles y viernes en la mañana.
INSERT INTO empleo.disponibilidad_empleado (id_perfiles_empleado, id_dia_semana, id_turno, hora_inicio, hora_fin)
VALUES (1, 1, 1, '07:00', '12:00'), (1, 3, 1, '07:00', '12:00'), (1, 5, 1, '07:00', '12:00');

INSERT INTO empleo.documentos_usuario (id_usuarios, id_tipo, url_archivo, id_estado, verificado_en)
VALUES (1,
    (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'documento_usuario' AND nombre = 'antecedentes'),
    'demo/laura-antecedentes.pdf',
    (SELECT id_estado FROM catalogo.estados WHERE contexto = 'documento' AND nombre = 'verificado'),
    now() - interval '100 days');

-- La hoja de vida la genera el sistema; la postulación la referencia.
INSERT INTO empleo.hojas_vida (id_hojas_vida, id_usuarios, nombre, resumen, es_predeterminada, es_publica, progreso_pct)
VALUES (1, 1, 'Hoja de vida de Laura', 'Aseo de apartamentos y cocina casera.', TRUE, TRUE, 80);

-- ---- Ofertas de carlos -----------------------------------------------
INSERT INTO empleo.ofertas
    (id_ofertas, id_empleador, titulo, descripcion, id_tipo_inmueble, id_tamano_inmueble,
     num_habitaciones, num_banos, barrio, direccion, ciudad, tarifa_hora, horario_descripcion,
     id_modalidad_trabajo, insumos_cliente, id_tipo_mascota, id_estado,
     expira_en, creado_en, actualizado_en, cerrada_en)
VALUES
    (1, 2, 'Aseo semanal apartamento Laureles',
        'Aseo general los miércoles: cocina, baños y pisos. Ponemos los insumos.',
        2, 2, 3, 2, 'Laureles', 'Cra 76 # 35-12 Apto 401', 'Medellín', 20000.00, 'Mie · 08:00 a 12:00',
        (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'), TRUE,
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'mascota' AND nombre = 'ninguna'),
        (SELECT id_estado FROM catalogo.estados WHERE contexto = 'oferta' AND nombre = 'cerrada'),
        now() + interval '30 days', now() - interval '60 days', now() - interval '50 days', now() - interval '50 days'),
    (2, 2, 'Cocina y aseo de fin de semana',
        'Almuerzo para cuatro personas y aseo de la cocina los sábados. Hay un perro tranquilo.',
        2, 2, 3, 2, 'Laureles', 'Cra 76 # 35-12 Apto 401', 'Medellín', 22000.00, 'Sab · 09:00 a 14:00',
        (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'), TRUE,
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'mascota' AND nombre = 'perros'),
        (SELECT id_estado FROM catalogo.estados WHERE contexto = 'oferta' AND nombre = 'activa'),
        now() + interval '25 days', now() - interval '5 days', now() - interval '5 days', NULL);

INSERT INTO empleo.TR_oferta_servicios (id_ofertas, id_especialidades)
SELECT 1, id_especialidades FROM empleo.especialidades WHERE nombre = 'Limpieza general'
UNION ALL
SELECT 2, id_especialidades FROM empleo.especialidades WHERE nombre IN ('Cocina y alimentación', 'Limpieza general');

INSERT INTO empleo.oferta_fotos (id_ofertas, url_foto, orden, es_principal) VALUES
    (1, '/fotos/limpieza.webp', 1, TRUE),
    (2, '/fotos/cocina.webp',   1, TRUE),
    (2, '/fotos/mascotas.webp', 2, FALSE);

-- ---- Postulaciones de laura -------------------------------------------
INSERT INTO empleo.postulaciones
    (id_postulaciones, id_ofertas, id_empleado, id_hojas_vida, id_estado, disponible_desde,
     id_modalidad_disp, id_turno_postulacion, id_forma_cobro, mensaje_empleador, acepta_terminos, postulado_en)
VALUES
    (1, 1, 1, 1, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'postulacion' AND nombre = 'aceptado'),
        (now() - interval '55 days')::date,
        (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'), 1,
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'forma_cobro' AND nombre = 'transferencia'),
        'Vivo cerca de Laureles y tengo experiencia en apartamentos.', TRUE, now() - interval '58 days'),
    (2, 2, 1, 1, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'postulacion' AND nombre = 'pendiente'),
        (now() + interval '3 days')::date,
        (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'), 1,
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'forma_cobro' AND nombre = 'transferencia'),
        'Cocino casero y me llevo bien con los perros.', TRUE, now() - interval '2 days');

INSERT INTO empleo.TR_postulacion_dias (id_postulaciones, id_dia_semana) VALUES (1, 3), (2, 6);

-- ---- Contratación terminada y reseña mutua ----------------------------
INSERT INTO empleo.contrataciones
    (id_contrataciones, id_empleador, id_empleado, id_ofertas, id_postulaciones, id_estado,
     direccion_servicio, fecha_inicio, hora_inicio, duracion_horas, id_modalidad,
     tarifa_acordada, total_estimado, creado_en)
VALUES
    (1, 2, 1, 1, 1, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'contratacion' AND nombre = 'completada'),
     'Cra 76 # 35-12 Apto 401, Laureles, Medellín', (now() - interval '45 days')::date, '08:00', 4.0,
     (SELECT id_modalidad_trabajo FROM catalogo.modalidades_trabajo WHERE nombre = 'por_horas'),
     20000.00, 80000.00, now() - interval '50 days');

INSERT INTO empleo.TR_contratacion_especialidades (id_contrataciones, id_especialidades)
SELECT 1, id_especialidades FROM empleo.especialidades WHERE nombre = 'Limpieza general';

INSERT INTO empleo.horarios_agendados (id_contrataciones, id_dia_semana, id_turno, hora_inicio, hora_fin)
VALUES (1, 3, 1, '08:00', '12:00');

INSERT INTO empleo.resenas (id_postulaciones, id_reviewer, id_reviewed, calificacion, comentario, id_tipo)
VALUES
    (1, 2, 1, 5.0, 'Muy puntual y dejó todo impecable.',
     (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'resena' AND nombre = 'empleador_a_empleado')),
    (1, 1, 2, 4.0, 'Familia amable; los insumos estaban listos.',
     (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'resena' AND nombre = 'empleado_a_empleador'));

-- ---- Tienda: tres productos -------------------------------------------
INSERT INTO tienda.productos
    (id_productos, id_categorias_tienda, nombre, descripcion, id_tipo, precio, precio_original,
     descuento_pct, stock, imagen_url, imagenes, es_nuevo, destacado)
VALUES
    (1, (SELECT id_categorias_tienda FROM tienda.categorias_tienda WHERE nombre = 'Limpieza del hogar'),
        'Desengrasante multiusos 1L', 'Limpiador para cocinas y superficies grasosas.',
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'producto_tienda' AND nombre = 'insumos_aseo'),
        18900.00, 22000.00, 14, 120, '/fotos/limpieza.webp', '["/fotos/limpieza.webp","/fotos/cocina.webp"]', FALSE, TRUE),
    (2, (SELECT id_categorias_tienda FROM tienda.categorias_tienda WHERE nombre = 'Equipos y herramientas'),
        'Kit guantes de nitrilo x3 pares', 'Guantes resistentes para limpieza profunda.',
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'producto_tienda' AND nombre = 'proteccion'),
        12500.00, NULL, 0, 200, '/fotos/huerta.webp', '["/fotos/huerta.webp"]', FALSE, FALSE),
    (3, (SELECT id_categorias_tienda FROM tienda.categorias_tienda WHERE nombre = 'Uniformes y ropa'),
        'Delantal impermeable', 'Delantal lavable con bolsillo frontal.',
        (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'producto_tienda' AND nombre = 'uniforme'),
        24900.00, NULL, 0, 40, '/fotos/ropa.webp', '["/fotos/ropa.webp","/fotos/portada.webp"]', TRUE, TRUE);

INSERT INTO tienda.cupones (codigo, descuento_pct, usos_maximos, expira_en)
VALUES ('BIENVENIDO10', 10, 500, now() + interval '60 days');

-- Laura: pedido entregado. Carlos: pedido enviado con guía.
INSERT INTO tienda.carritos (id_carritos, id_usuarios, id_estado) VALUES
    (1, 1, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'carrito' AND nombre = 'pagado')),
    (2, 2, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'carrito' AND nombre = 'pagado'));

INSERT INTO tienda.TR_carrito_items (id_carritos, id_productos, cantidad, precio_unitario) VALUES
    (1, 1, 2, 18900.00),
    (2, 2, 1, 12500.00), (2, 3, 1, 24900.00);

INSERT INTO tienda.facturacion
    (id_pedidos, id_usuarios, id_carritos, id_estado, subtotal, envio, total,
     factura_nombre, factura_doc, factura_correo, factura_telefono, factura_direccion, factura_ciudad,
     transportadora, numero_guia, enviado_en, entregado_en, creado_en)
VALUES
    (1, 1, 1, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'entregado'),
     37800.00, 8000.00, 45800.00, 'Laura Martínez', '1020304050', 'laura@jobsy.co', '3001112233',
     'Cra 70 # 44-10', 'Medellín', 'Servientrega', 'DEMO-000001',
     now() - interval '20 days', now() - interval '18 days', now() - interval '21 days'),
    (2, 2, 2, (SELECT id_estado FROM catalogo.estados WHERE contexto = 'pedido' AND nombre = 'enviado'),
     37400.00, 8000.00, 45400.00, 'Carlos Gómez', '1098765432', 'carlos@jobsy.co', '3004445566',
     'Cra 76 # 35-12 Apto 401', 'Medellín', 'Interrapidísimo', 'DEMO-000002',
     now() - interval '1 day', NULL, now() - interval '2 days');

INSERT INTO tienda.pedido_items (id_pedidos, id_productos, cantidad, precio_unitario, subtotal) VALUES
    (1, 1, 2, 18900.00, 37800.00),
    (2, 2, 1, 12500.00, 12500.00), (2, 3, 1, 24900.00, 24900.00);

INSERT INTO tienda.pagos (id_pedidos, id_usuarios, id_metodo_pago, id_tipo_pago, id_estado, monto, creado_en)
SELECT v.pedido, v.usuario, (SELECT id_metodo_pago FROM tienda.metodo_pago WHERE nombre = 'tarjeta'),
       (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'pago' AND nombre = 'tienda'),
       (SELECT id_estado FROM catalogo.estados WHERE contexto = 'pago' AND nombre = 'aprobado'),
       v.monto, v.fecha
FROM (VALUES (1, 1, 45800.00, now() - interval '21 days'), (2, 2, 45400.00, now() - interval '2 days')) AS v(pedido, usuario, monto, fecha);

INSERT INTO tienda.resenas_productos (id_productos, id_usuarios, autor, calificacion, titulo, comentario, verificado)
VALUES (1, 1, 'Laura Martínez', 5, 'Saca la grasa sin esfuerzo', 'Lo uso en la cocina de mis clientes y rinde mucho.', TRUE);

-- ---- Soporte: reporte de laura resuelto por el admin -------------------
INSERT INTO soporte.reportes (id_reportes, id_usuarios, id_tipo, descripcion, id_estado, id_asignado, creado_en)
VALUES (1, 1, (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'reporte' AND nombre = 'tecnico'),
        E'No carga mi foto de perfil\nAl subir la foto desde el celular se queda cargando.',
        (SELECT id_estado FROM catalogo.estados WHERE contexto = 'reporte' AND nombre = 'resuelto'), 3,
        now() - interval '15 days');

INSERT INTO soporte.reporte_mensajes (id_reportes, id_remitente, mensaje, creado_en) VALUES
    (1, 1, 'Pasa con fotos de más de 5 MB.',                              now() - interval '15 days'),
    (1, 3, 'Ya subimos el límite a 12 MB. ¿Puedes intentarlo de nuevo?',  now() - interval '14 days'),
    (1, 1, 'Listo, ya quedó. Gracias.',                                   now() - interval '14 days');

INSERT INTO soporte.reporte_historial (id_reportes, estado_anterior, estado_nuevo, id_actor, motivo, creado_en) VALUES
    (1, 'abierto',    'respondido', 3, '', now() - interval '14 days'),
    (1, 'respondido', 'resuelto',   3, '', now() - interval '13 days');

-- ---- Campana ----------------------------------------------------------
INSERT INTO usuarios.notificaciones (id_usuarios, id_tipo, titulo, cuerpo, url_destino, leida, creado_en)
SELECT v.usuario, (SELECT id_tipo FROM catalogo.tipos WHERE contexto = 'notificacion' AND nombre = v.tipo),
       v.titulo, v.cuerpo, v.destino, v.leida, now() - v.hace
FROM (VALUES
    (2, 'postulacion', 'Nueva postulación', 'Laura se postuló a tu oferta «Cocina y aseo de fin de semana».', '/app/mis-ofertas', FALSE, interval '2 days'),
    (1, 'sistema',     'Tu pedido enviado', 'Tu pedido #1 va en camino (guía DEMO-000001).',                  '/app/pedidos',     TRUE,  interval '20 days'),
    (2, 'sistema',     'Tu pedido enviado', 'Tu pedido #2 va en camino (guía DEMO-000002).',                  '/app/pedidos',     FALSE, interval '1 day')
) AS v(usuario, tipo, titulo, cuerpo, destino, leida, hace);

-- ---- Aceptaciones legales vigentes y bitácora --------------------------
INSERT INTO soporte.auditoria (creado_en, id_usuarios, accion, metodo, ruta, estado, ip, agente_usuario, rol, detalle)
SELECT u.creado_en, u.id_usuarios, 'aceptacion_legal', 'POST', '/api/legal/aceptaciones', 204, '127.0.0.1', 'demo', r.nombre,
       '{"documentos":[{"documento":"terminos_usuarios","version":"1.0"},{"documento":"tratamiento_datos","version":"1.0"},'
       '{"documento":"condiciones_compra","version":"1.0"},{"documento":"autorizacion_perfil","version":"1.0"},'
       '{"documento":"referencias_consentidas","version":"1.0"},{"documento":"uso_imagen","version":"1.0"}]}'
FROM core.usuarios u JOIN core.roles_usuarios r ON r.id_roles_usuarios = u.id_roles_usuarios
WHERE u.id_usuarios IN (1, 2, 3);

INSERT INTO soporte.auditoria (creado_en, id_usuarios, accion, metodo, ruta, estado, ip, agente_usuario, rol, detalle)
VALUES
    (now() - interval '60 days', 2, 'peticion', 'POST', '/api/empleo/ofertas',                   201, '127.0.0.1', 'demo', 'empleador', ''),
    (now() - interval '50 days', 2, 'peticion', 'POST', '/api/empleo/contrataciones',            201, '127.0.0.1', 'demo', 'empleador', ''),
    (now() - interval '20 days', 3, 'peticion', 'PUT',  '/api/tienda/admin/pedidos/1/estado',    200, '127.0.0.1', 'demo', 'admin', '{"estado":{"de":"procesando","a":"enviado"}}'),
    (now() - interval '1 day',   3, 'peticion', 'PUT',  '/api/tienda/admin/pedidos/2/estado',    200, '127.0.0.1', 'demo', 'admin', '{"estado":{"de":"procesando","a":"enviado"}}');

COMMIT;
\endif
