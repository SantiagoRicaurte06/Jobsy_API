-- =====================================================================
--  Catalogos de produccion (Jobsy_API#30)
--
--  Separado de 01_jobsy.sql (que queda solo con el esquema). Sin usuarios
--  ni datos de ejemplo: esos viven en deploy/demo/ y solo se cargan con
--  JOBSY_DEMO=1 (ver 98_demo.sh).
--  Idempotente: ON CONFLICT / NOT EXISTS en cada insercion.
-- =====================================================================
-- =====================================================================
-- DATOS: catalogo
-- =====================================================================
-- Semilla de los catalogos maestros que no tenian ninguna.
--
-- Los scripts de semilla de Empleo, Tienda, Soporte, Suscripciones y Usuarios
-- resuelven sus claves foraneas con subconsultas del tipo:
--
--     (SELECT id_tipo FROM catalogo.tipos WHERE contexto='pago' AND nombre='tienda')
--
-- Contra una tabla vacia eso devuelve NULL y el INSERT falla por NOT NULL.
--
-- QUE CUBRE ESTE ARCHIVO
--   catalogo.tipos                       (no se sembraba en ninguna parte)
--   catalogo.generos                     (idem)
--   catalogo.niveles_experiencia         (idem)
--   catalogo.modalidades_trabajo         (idem)
--   catalogo.turnos                      (idem)
--   catalogo.dias_semana                 (idem)
--   catalogo.modalidades_suscripcion     (idem)
--
-- catalogo.estados
--   Fuente de verdad: Catalogo_api/database/migrations/20260520_221642_estados.go.
--   initdb no ejecuta migraciones, asi que sus 39 filas se copian en la seccion
--   "DATOS: semilla minima". Las bases existentes se completan con la migracion
--   20261202_000000_estados_completos.go o, en Docker, con 08_estados_completos.sql.
--   Catalogo_api/database/estados_test.go comprueba que todas las listas coinciden.
--
-- Si anades una subconsulta nueva a un seed, anade aqui la fila que necesita.
--
-- ORDEN DE EJECUCION: despues de crear el esquema catalogo y antes de
-- cualquier otra semilla.

-- ---- catalogo.generos ------------------------------------------
-- Referenciado por core.usuarios.id_genero.
INSERT INTO catalogo.generos (nombre) VALUES
    ('Masculino'), ('Femenino'), ('Otro')
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.niveles_experiencia ------------------------------
-- Referenciado por empleo.perfiles_empleado.id_nivel_experiencia.
INSERT INTO catalogo.niveles_experiencia (nombre, descripcion) VALUES
    ('sin_experiencia', 'Sin experiencia previa comprobable'),
    ('intermedio',      'Entre uno y tres anos de experiencia'),
    ('experto',         'Mas de tres anos de experiencia')
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.modalidades_trabajo ------------------------------
-- OJO: el frontend solo modela cuatro modalidades y con otros nombres
-- (por_horas, jornada_completa, fin_de_semana, presencial). El middleware
-- traduce entre ambos vocabularios; 'presencial' no tiene equivalente aqui
-- porque es una modalidad de lugar, no de jornada.
INSERT INTO catalogo.modalidades_trabajo (nombre, descripcion) VALUES
    ('por_horas',        'Servicio cobrado por hora trabajada'),
    ('tiempo_completo',  'Jornada laboral completa'),
    ('por_jornadas',     'Jornadas sueltas acordadas con el empleador'),
    ('fines_semana',     'Solo sabados y domingos'),
    ('interno',          'El empleado reside en el lugar de trabajo'),
    ('dias_especificos', 'Dias concretos pactados de antemano')
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.turnos -------------------------------------------
INSERT INTO catalogo.turnos (nombre, descripcion) VALUES
    ('manana',   'Desde la manana hasta el mediodia'),
    ('tarde',    'Desde el mediodia hasta la noche'),
    ('noche',    'Horario nocturno'),
    ('completo', 'Todo el dia'),
    ('jornada',  'Jornada pactada sin franja fija')
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.dias_semana --------------------------------------
INSERT INTO catalogo.dias_semana (nombre, nombre_completo, orden) VALUES
    ('lun', 'Lunes',     1),
    ('mar', 'Martes',    2),
    ('mie', 'Miercoles', 3),
    ('jue', 'Jueves',    4),
    ('vie', 'Viernes',   5),
    ('sab', 'Sabado',    6),
    ('dom', 'Domingo',   7)
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.modalidades_suscripcion --------------------------
INSERT INTO catalogo.modalidades_suscripcion (nombre, descripcion) VALUES
    ('mensual', 'Cobro cada mes'),
    ('anual',   'Cobro cada ano')
ON CONFLICT (nombre) DO NOTHING;

-- ---- catalogo.tipos --------------------------------------------
INSERT INTO catalogo.tipos (contexto, nombre, descripcion) VALUES
    ('producto_tienda',   'insumos_aseo',          'Productos de limpieza'),
    ('producto_tienda',   'equipo',                'Equipos y herramientas'),
    ('producto_tienda',   'proteccion',            'Elementos de proteccion personal'),
    ('producto_tienda',   'uniforme',              'Uniformes y ropa de trabajo'),

    ('pago',              'tienda',                'Pago de un pedido de la tienda'),
    ('pago',              'contratacion',          'Pago de un servicio contratado'),
    ('pago',              'suscripcion',           'Pago de una suscripcion'),

    ('cuenta_bancaria',   'ahorros',               'Cuenta de ahorros'),
    ('cuenta_bancaria',   'corriente',             'Cuenta corriente'),

    ('documento_usuario', 'foto',                  'Fotografia del documento de identidad'),
    ('documento_usuario', 'antecedentes',          'Certificado de antecedentes'),

    ('mascota',           'ninguna',               'Sin mascotas en la vivienda'),
    ('mascota',           'perros',                'Perros en la vivienda'),
    ('mascota',           'gatos',                 'Gatos en la vivienda'),
    ('mascota',           'varias',                'Varias especies'),

    ('experiencia_hv',    'hogar_residencial',     'Experiencia en hogares'),
    ('experiencia_hv',    'oficina_comercial',     'Experiencia en oficinas o locales'),

    ('forma_cobro',       'efectivo',              'Cobro en efectivo'),
    ('forma_cobro',       'transferencia',         'Cobro por transferencia'),
    ('forma_cobro',       'saldo_jobsy',           'Cobro al saldo de la plataforma'),

    ('resena',            'empleador_a_empleado',  'Resena escrita por el empleador'),
    ('resena',            'empleado_a_empleador',  'Resena escrita por el empleado'),

    ('reporte',           'tecnico',               'Problema tecnico de la plataforma'),
    ('reporte',           'usuario',               'Reporte sobre otro usuario'),
    ('reporte',           'pago',                  'Problema con un cobro o transferencia'),
    ('reporte',           'sugerencia',            'Sugerencia de mejora'),

    ('notificacion',      'sistema',               'Aviso generado por la plataforma'),
    ('notificacion',      'postulacion',           'Novedad sobre una postulacion'),
    ('notificacion',      'mensaje',               'Mensaje recibido'),
    ('notificacion',      'pago',                  'Novedad sobre un pago')
ON CONFLICT (contexto, nombre) DO NOTHING;


-- =====================================================================
-- DATOS: semilla minima (roles, usuarios, estados)
-- =====================================================================
-- Semilla minima de desarrollo (NO son datos reales).
-- Cubre los dos huecos de la rama: roles+usuarios en core y los estados de
-- catalogo que los inserts resuelven por subconsulta (contexto, nombre).

-- ---- core.roles_usuarios ----
INSERT INTO core.roles_usuarios (id_roles_usuarios, nombre, descripcion) VALUES
    (1, 'admin',     'Administrador de la plataforma'),
    (2, 'empleado',  'Persona que ofrece servicios'),
    (3, 'empleador', 'Persona que contrata servicios')
ON CONFLICT (id_roles_usuarios) DO NOTHING;

-- ---- catalogo.estados (los 39 de Catalogo_api/database/migrations/20260520_221642_estados.go) ----
-- El MID resuelve los estados por (contexto, nombre): si falta uno, la operacion da 502.
INSERT INTO catalogo.estados (contexto, nombre, descripcion) VALUES
    ('documento',     'pendiente',   'Documento recibido, pendiente de revisión por el equipo'),
    ('documento',     'verificado',  'Documento revisado y aprobado correctamente'),
    ('documento',     'rechazado',   'Documento rechazado por inconsistencias o ilegibilidad'),
    ('certificacion', 'pendiente',   'Certificación enviada, en espera de validación'),
    ('certificacion', 'validado',    'Certificación verificada y marcada como válida'),
    ('certificacion', 'rechazado',   'Certificación no aprobada por la plataforma'),
    ('oferta',        'activa',      'Oferta publicada y visible para los empleados'),
    ('oferta',        'pausada',     'Oferta temporalmente ocultada por el empleador'),
    ('oferta',        'cerrada',     'Oferta cerrada: ya no acepta postulaciones'),
    ('oferta',        'borrada',     'Oferta eliminada por el empleador o administrador'),
    ('postulacion',   'pendiente',   'Postulación enviada y en espera de revisión'),
    ('postulacion',   'revisando',   'El empleador está evaluando activamente la postulación'),
    ('postulacion',   'aceptado',    'Postulación aprobada, se procede a contratación'),
    ('postulacion',   'rechazado',   'Postulación no fue aceptada por el empleador'),
    ('postulacion',   'cancelado',   'El empleado retiró su postulación antes de recibir respuesta'),
    ('contratacion',  'activa',      'Contratación en curso, servicio siendo prestado'),
    ('contratacion',  'completada',  'Servicio finalizado correctamente por ambas partes'),
    ('contratacion',  'cancelada',   'Contratación cancelada antes o durante la prestación'),
    ('carrito',       'activo',      'Carrito con productos seleccionados pendientes de pago'),
    ('carrito',       'pagado',      'Carrito procesado y convertido en pedido pagado'),
    ('carrito',       'abandonado',  'Carrito sin actividad por más de 24 horas'),
    ('pedido',        'pendiente',   'Pedido generado, en espera de confirmación de pago'),
    ('pedido',        'pagado',      'Pago confirmado, pedido listo para despacho'),
    ('pedido',        'enviado',     'Pedido entregado al operador logístico'),
    ('pedido',        'entregado',   'Pedido recibido satisfactoriamente por el cliente'),
    ('pedido',        'cancelado',   'Pedido cancelado antes del despacho'),
    ('pedido',        'reembolsado', 'Pago devuelto al cliente por devolución o inconveniente'),
    ('pago',          'pendiente',   'Pago iniciado, esperando respuesta de la pasarela'),
    ('pago',          'procesando',  'Pago en proceso de verificación bancaria'),
    ('pago',          'aprobado',    'Pago aprobado y fondos debitados exitosamente'),
    ('pago',          'rechazado',   'Pago rechazado por la entidad financiera'),
    ('pago',          'reembolsado', 'Monto devuelto al usuario por error o cancelación'),
    ('suscripcion',   'activa',      'Suscripción vigente con todos los beneficios del plan activos'),
    ('suscripcion',   'cancelada',   'Suscripción cancelada por el usuario antes de su vencimiento'),
    ('suscripcion',   'expirada',    'Suscripción vencida sin renovación automática'),
    ('reporte',       'abierto',     'Reporte registrado, pendiente de atención por soporte'),
    ('reporte',       'en_revision', 'Un agente de soporte está analizando el caso'),
    ('reporte',       'respondido',  'El equipo de soporte envió respuesta al usuario'),
    ('reporte',       'cerrado',     'Caso resuelto y cerrado por soporte o el usuario')
ON CONFLICT (contexto, nombre) DO NOTHING;


-- =====================================================================
-- DATOS: empleo
-- =====================================================================
-- ---- empleo.especialidades -----------------------------------
INSERT INTO empleo.especialidades (nombre, descripcion, icono)
SELECT nombre, descripcion, icono FROM (VALUES
    ('Limpieza general',     'Aseo y limpieza de espacios del hogar',      'icon-spray'),
    ('Cocina y alimentación','Preparación de alimentos y limpieza de cocina','icon-chef'),
    ('Cuidado de niños',     'Acompañamiento y cuidado de menores de edad', 'icon-baby')
) AS v(nombre, descripcion, icono)
WHERE NOT EXISTS (SELECT 1 FROM empleo.especialidades t WHERE t.nombre = v.nombre);
 
-- ---- empleo.tipo_inmueble ------------------------------------
INSERT INTO empleo.tipo_inmueble (nombre, descripcion)
SELECT nombre, descripcion FROM (VALUES
    ('casa',          'Casa unifamiliar independiente'),
    ('apartamento',   'Unidad residencial en conjunto o edificio'),
    ('oficina_local', 'Espacio de trabajo comercial o empresarial')
) AS v(nombre, descripcion)
WHERE NOT EXISTS (SELECT 1 FROM empleo.tipo_inmueble t WHERE t.nombre = v.nombre);
 
-- ---- empleo.tamano_inmueble ----------------------------------
INSERT INTO empleo.tamano_inmueble (nombre, descripcion)
SELECT nombre, descripcion FROM (VALUES
    ('pequeno', 'Menos de 60 m² aproximadamente'),
    ('mediano', 'Entre 60 m² y 120 m²'),
    ('grande',  'Más de 120 m² o propiedades amplias')
) AS v(nombre, descripcion)
WHERE NOT EXISTS (SELECT 1 FROM empleo.tamano_inmueble t WHERE t.nombre = v.nombre);
 
-- =====================================================================
-- DATOS: tienda
-- =====================================================================
-- ---- tienda.metodo_pago --------------------------------------
INSERT INTO tienda.metodo_pago (nombre, descripcion)
SELECT nombre, descripcion FROM (VALUES
    ('tarjeta',     'Tarjeta débito o crédito Visa / Mastercard'),
    ('pse',         'Pago en línea PSE desde cuenta bancaria'),
    ('nequi',       'Pago desde billetera digital Nequi'),
    ('daviplata',   'Pago desde billetera digital Daviplata'),
    ('saldo_jobsy', 'Pago descontado del saldo disponible en la plataforma')
) AS v(nombre, descripcion)
WHERE NOT EXISTS (SELECT 1 FROM tienda.metodo_pago t WHERE t.nombre = v.nombre);

-- ---- tienda.tipo_transaccion ---------------------------------
INSERT INTO tienda.tipo_transaccion (nombre, descripcion)
SELECT nombre, descripcion FROM (VALUES
    ('ingreso',   'Entrada de dinero a la cuenta del usuario'),
    ('egreso',    'Salida de dinero de la cuenta del usuario'),
    ('reembolso', 'Devolución de fondos al usuario por cancelación')
) AS v(nombre, descripcion)
WHERE NOT EXISTS (SELECT 1 FROM tienda.tipo_transaccion t WHERE t.nombre = v.nombre);

-- ---- tienda.categorias_tienda --------------------------------
INSERT INTO tienda.categorias_tienda (nombre, icono)
SELECT nombre, icono FROM (VALUES
    ('Limpieza del hogar',    'icon-broom'),
    ('Equipos y herramientas','icon-wrench'),
    ('Uniformes y ropa',      'icon-shirt')
) AS v(nombre, icono)
WHERE NOT EXISTS (SELECT 1 FROM tienda.categorias_tienda t WHERE t.nombre = v.nombre);
