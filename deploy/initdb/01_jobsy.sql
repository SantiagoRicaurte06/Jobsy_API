-- =====================================================================
--  Jobsy - esquema (PostgreSQL)
--  Generado a partir de la rama fix-ddl-desplegable de Jobsy_API, con
--  erratas de sintaxis corregidas. Solo DDL: los catalogos estan en
--  01_jobsy_catalogos.sql y los datos de ejemplo en deploy/demo/ (#30).
-- =====================================================================

CREATE SCHEMA IF NOT EXISTS catalogo;
CREATE SCHEMA IF NOT EXISTS core;
CREATE SCHEMA IF NOT EXISTS empleo;
CREATE SCHEMA IF NOT EXISTS soporte;
CREATE SCHEMA IF NOT EXISTS suscripciones;
CREATE SCHEMA IF NOT EXISTS tienda;


-- =====================================================================
-- Esquema EMPLEADOS/CATALOGO
-- =====================================================================
--CREATE DATABASE IF NOT EXISTS tienda_db;

--Creacion de Schema
CREATE SCHEMA IF NOT EXISTS catalogo;


CREATE TABLE catalogo.generos (
    id_genero       SERIAL          PRIMARY KEY,
    nombre          VARCHAR(30)     NOT NULL UNIQUE,   -- Masculino | Femenino | Otro
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalogo.niveles_experiencia (
    id_nivel_experiencia  SERIAL      PRIMARY KEY,
    nombre          VARCHAR(40)     NOT NULL UNIQUE,   -- sin_experiencia | intermedio | experto
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalogo.modalidades_trabajo (
    id_modalidad_trabajo  SERIAL      PRIMARY KEY,
    nombre          VARCHAR(40)     NOT NULL UNIQUE,   -- por_horas | tiempo_completo | por_jornadas | fines_semana | interno | dias_especificos
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalogo.turnos (
    id_turno        SERIAL          PRIMARY KEY,
    nombre          VARCHAR(30)     NOT NULL UNIQUE,   -- manana | tarde | noche | completo | jornada
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE catalogo.dias_semana (
    id_dia_semana   SERIAL          PRIMARY KEY,
    nombre          VARCHAR(10)     NOT NULL UNIQUE,   -- lun | mar | mie | jue | vie | sab | dom
    nombre_completo VARCHAR(20),                       -- Lunes | Martes | ...
    orden           INT             NOT NULL,          -- 1–7 para ordenar
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

  
CREATE TABLE catalogo.estados (
    id_estado       SERIAL          PRIMARY KEY,
    contexto        VARCHAR(40)     NOT NULL,          -- ver contextos válidos en cabecera
    nombre          VARCHAR(30)     NOT NULL,
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (contexto, nombre)
);


CREATE TABLE catalogo.tipos (
    id_tipo         SERIAL          PRIMARY KEY,
    contexto        VARCHAR(40)     NOT NULL,          -- ver contextos válidos en cabecera
    nombre          VARCHAR(50)     NOT NULL,
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (contexto, nombre)
);


CREATE TABLE catalogo.modalidades_suscripcion (
    id_modalidad_suscripcion SERIAL  PRIMARY KEY,
    nombre          VARCHAR(20)     NOT NULL UNIQUE,   -- mensual | anual
    descripcion     VARCHAR(200),
    activo          BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en       TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- =====================================================================
-- Esquema CORE (usuarios)
-- =====================================================================
-- Esquema core: usuarios, roles, documentos de identidad, credenciales y sesiones.
--
-- ORDEN DE EJECUCION: este script depende de catalogo.generos (ver la FK de
-- core.usuarios), asi que el esquema catalogo debe crearse ANTES que este.

CREATE SCHEMA IF NOT EXISTS core;

CREATE TABLE core.roles_usuarios (
    id_roles_usuarios   SERIAL          PRIMARY KEY,
    nombre              VARCHAR(50)     NOT NULL UNIQUE,     -- admin | empleado | empleador
    descripcion         VARCHAR(200),
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE core.usuarios (
    id_usuarios         SERIAL          PRIMARY KEY,
    nombre              VARCHAR(80)     NOT NULL,
    apellido            VARCHAR(80)     NOT NULL,
    correo              VARCHAR(150)    NOT NULL UNIQUE,
    telefono            VARCHAR(20)     NOT NULL,
    ciudad              VARCHAR(80)     NOT NULL,
    fecha_nacimiento    DATE            NOT NULL,
    id_genero           INT             NOT NULL,            -- FK → catalogo.generos
    nacionalidad        VARCHAR(60)     NOT NULL,
    foto_url            VARCHAR(300)    NOT NULL,
    id_roles_usuarios   INT             NOT NULL,
    disponible          BOOLEAN         NOT NULL DEFAULT TRUE,
    perfil_publico      BOOLEAN         NOT NULL DEFAULT TRUE,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_roles  FOREIGN KEY (id_roles_usuarios) REFERENCES core.roles_usuarios(id_roles_usuarios),
    CONSTRAINT fk_usuarios_genero FOREIGN KEY (id_genero)         REFERENCES catalogo.generos(id_genero)
);

CREATE TABLE core.tipo_documento (
    id_tipo_documento   SERIAL          PRIMARY KEY,
    nombre              VARCHAR(50)     NOT NULL UNIQUE,     -- cedula | pasaporte | tarjeta_extranjeria | nit | otro
    descripcion         VARCHAR(200),
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE core.documentos_identidad (
    id_documentos_identidad SERIAL      PRIMARY KEY,
    id_usuarios             INT         NOT NULL,
    id_tipo_documento       INT         NOT NULL,
    numero_documento        VARCHAR(30) NOT NULL UNIQUE,
    fecha_expedicion        DATE,
    lugar_expedicion        VARCHAR(100),
    activo                  BOOLEAN     NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_usuarios, id_tipo_documento),
    CONSTRAINT fk_docid_usuarios FOREIGN KEY (id_usuarios)       REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_docid_tipo     FOREIGN KEY (id_tipo_documento) REFERENCES core.tipo_documento(id_tipo_documento)
);

CREATE TABLE core.credenciales (
    id_credenciales     SERIAL          PRIMARY KEY,
    id_usuarios         INT             NOT NULL,
    password_hash       VARCHAR(255)    NOT NULL,
    salt                VARCHAR(100),
    doble_factor        BOOLEAN         NOT NULL DEFAULT FALSE,
    token_reset         VARCHAR(200),
    token_expira_en     TIMESTAMP,
    ultimo_login        TIMESTAMP,
    intentos_fallidos   INT             NOT NULL DEFAULT 0,
    bloqueado           BOOLEAN         NOT NULL DEFAULT FALSE,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cred_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios)
);

-- Una credencial por usuario: sin esto, dos filas para el mismo id_usuarios
-- hacen ambiguo contra cual se valida el login.
CREATE UNIQUE INDEX ux_credenciales_usuario ON core.credenciales (id_usuarios);

CREATE TABLE core.sesiones (
    id_sesiones         SERIAL          PRIMARY KEY,
    id_usuarios         INT             NOT NULL,
    token               VARCHAR(500)    NOT NULL UNIQUE,
    dispositivo         VARCHAR(200),
    ip                  VARCHAR(50),
    activa              BOOLEAN         NOT NULL DEFAULT TRUE,
    expira_en           TIMESTAMP       NOT NULL,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ses_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios)
);

-- Indices sobre las FK. PostgreSQL no los crea solo, y sin ellos cada join y
-- cada borrado en cascada hace recorrido secuencial.
CREATE INDEX ix_usuarios_rol         ON core.usuarios (id_roles_usuarios);
CREATE INDEX ix_usuarios_genero      ON core.usuarios (id_genero);
CREATE INDEX ix_usuarios_correo      ON core.usuarios (correo);
CREATE INDEX ix_docid_usuario        ON core.documentos_identidad (id_usuarios);
CREATE INDEX ix_docid_tipo           ON core.documentos_identidad (id_tipo_documento);
CREATE INDEX ix_sesiones_usuario     ON core.sesiones (id_usuarios);
CREATE INDEX ix_sesiones_expira      ON core.sesiones (expira_en) WHERE activa;


-- =====================================================================
-- Esquema EMPLEO
-- =====================================================================
CREATE SCHEMA IF NOT EXISTS empleo;
-- ============================================================
-- MÓDULO EMPLEO
-- ============================================================

CREATE TABLE empleo.especialidades (
    id_especialidades   SERIAL          PRIMARY KEY,
    nombre              VARCHAR(80)     NOT NULL UNIQUE,
    descripcion         VARCHAR(200),
    icono               VARCHAR(50),
    activa              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE empleo.tipo_inmueble (
    id_tipo_inmueble    SERIAL          PRIMARY KEY,
    nombre              VARCHAR(80)     NOT NULL UNIQUE,    -- casa | apartamento | oficina_local | finca_villa
    descripcion         VARCHAR(200)    NOT NULL,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE empleo.tamano_inmueble (
    id_tamano_inmueble  SERIAL          PRIMARY KEY,
    nombre              VARCHAR(80)     NOT NULL UNIQUE,    -- pequeno | mediano | grande | lujoso
    descripcion         VARCHAR(200)    NOT NULL,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE empleo.dias_trabajados (
    id_dias_trabajados  SERIAL          PRIMARY KEY,
    id_dia_semana       INT             NOT NULL,           -- FK → catalogo.dias_semana
    horas_trabajadas    VARCHAR(20),
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_dias_trab_dia FOREIGN KEY (id_dia_semana) REFERENCES catalogo.dias_semana(id_dia_semana)
);

CREATE TABLE empleo.perfiles_empleado (
    id_perfiles_empleado    SERIAL          PRIMARY KEY,
    id_usuarios             INT             NOT NULL UNIQUE,
    bio                     TEXT,
    id_nivel_experiencia    INT             NOT NULL,        -- FK → catalogo.niveles_experiencia
    anios_experiencia       INT,
    tarifa_hora             DECIMAL(10,2),
    tarifa_negociable       BOOLEAN         NOT NULL DEFAULT FALSE,
    id_modalidad_trabajo    INT             NOT NULL,        -- FK → catalogo.modalidades_trabajo
    id_turno_preferido      INT             NOT NULL,        -- FK → catalogo.turnos
    barrio_zona             VARCHAR(100),
    hv_visible              BOOLEAN         NOT NULL DEFAULT TRUE,
    aparecer_busquedas      BOOLEAN         NOT NULL DEFAULT TRUE,
    rating_promedio         DECIMAL(3,2)    NOT NULL DEFAULT 0,
    total_resenas           INT             NOT NULL DEFAULT 0,
    total_trabajos          INT             NOT NULL DEFAULT 0,
    verificado              BOOLEAN         NOT NULL DEFAULT FALSE,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_perfil_usuarios  FOREIGN KEY (id_usuarios)          REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_perfil_nivel     FOREIGN KEY (id_nivel_experiencia)  REFERENCES catalogo.niveles_experiencia(id_nivel_experiencia),
    CONSTRAINT fk_perfil_modalidad FOREIGN KEY (id_modalidad_trabajo)  REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo),
    CONSTRAINT fk_perfil_turno     FOREIGN KEY (id_turno_preferido)    REFERENCES catalogo.turnos(id_turno)
);

CREATE TABLE empleo.TR_perfil_especialidades (
    id_TR_perfil_especialidades SERIAL      PRIMARY KEY,
    id_perfiles_empleado        INT         NOT NULL,
    id_especialidades           INT         NOT NULL,
    activo                      BOOLEAN     NOT NULL DEFAULT TRUE,
    creado_en                   TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en              TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_perfiles_empleado, id_especialidades),
    CONSTRAINT fk_perfil_esp_perfil FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado),
    CONSTRAINT fk_perfil_esp_esp    FOREIGN KEY (id_especialidades)     REFERENCES empleo.especialidades(id_especialidades)
);

CREATE TABLE empleo.disponibilidad_empleado (
    id_disponibilidad_empleado  SERIAL      PRIMARY KEY,
    id_perfiles_empleado        INT         NOT NULL,
    id_dia_semana               INT         NOT NULL,        -- FK → catalogo.dias_semana
    id_turno                    INT         NOT NULL,        -- FK → catalogo.turnos
    hora_inicio                 VARCHAR(8),
    hora_fin                    VARCHAR(8),
    activo                      BOOLEAN     NOT NULL DEFAULT TRUE,
    creado_en                   TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en              TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_perfiles_empleado, id_dia_semana, id_turno),
    CONSTRAINT fk_disp_perfil FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado),
    CONSTRAINT fk_disp_dia    FOREIGN KEY (id_dia_semana)        REFERENCES catalogo.dias_semana(id_dia_semana),
    CONSTRAINT fk_disp_turno  FOREIGN KEY (id_turno)             REFERENCES catalogo.turnos(id_turno)
);

CREATE TABLE empleo.certificaciones (
    id_certificaciones  SERIAL          PRIMARY KEY,
    id_perfiles_empleado INT            NOT NULL,
    nombre              VARCHAR(150)    NOT NULL,
    entidad_emisora     VARCHAR(150),
    anio_emision        INT,
    url_documento       VARCHAR(300),
    id_estado           INT             NOT NULL,            -- FK → catalogo.estados (contexto='certificacion')
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cert_perfil  FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado),
    CONSTRAINT fk_cert_estado  FOREIGN KEY (id_estado)            REFERENCES catalogo.estados(id_estado)
);
 
CREATE TABLE empleo.documentos_usuario (
    id_documentos_usuario   SERIAL      PRIMARY KEY,
    id_usuarios             INT         NOT NULL,
    id_tipo                 INT         NOT NULL,            -- FK → catalogo.tipos (contexto='documento_usuario')
    url_archivo             VARCHAR(300) NOT NULL,
    id_estado               INT         NOT NULL,            -- FK → catalogo.estados (contexto='documento')
    notas                   TEXT,
    activo                  BOOLEAN     NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    verificado_en           TIMESTAMP,
    CONSTRAINT fk_docu_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_docu_tipo     FOREIGN KEY (id_tipo)     REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT fk_docu_estado   FOREIGN KEY (id_estado)   REFERENCES catalogo.estados(id_estado)
);
 
CREATE TABLE empleo.ofertas (
    id_ofertas              SERIAL          PRIMARY KEY,
    id_empleador            INT             NOT NULL,
    id_dias_trabajados      INT,
    titulo                  VARCHAR(150)    NOT NULL,
    descripcion             TEXT,
    id_tipo_inmueble        INT             NOT NULL,
    id_tamano_inmueble      INT             NOT NULL,
    num_habitaciones        INT,
    num_banos               INT,
    barrio                  VARCHAR(100),
    direccion               VARCHAR(200)    NOT NULL,
    ciudad                  VARCHAR(80)     NOT NULL,
    tarifa_hora             DECIMAL(10,2)   NOT NULL,
    tarifa_jornada          DECIMAL(10,2),
    horario_descripcion     VARCHAR(200),
    id_modalidad_trabajo    INT             NOT NULL,        -- FK → catalogo.modalidades_trabajo
    insumos_cliente         BOOLEAN         NOT NULL DEFAULT TRUE,
    vigilancia              BOOLEAN         NOT NULL DEFAULT FALSE,
    id_tipo_mascota         INT             NOT NULL,        -- FK → catalogo.tipos (contexto='mascota')
    condiciones_extra       TEXT,
    id_estado               INT             NOT NULL,        -- FK → catalogo.estados (contexto='oferta')
    destacada               BOOLEAN         NOT NULL DEFAULT FALSE,
    nueva                   BOOLEAN         NOT NULL DEFAULT TRUE,
    vistas                  INT             NOT NULL DEFAULT 0,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expira_en               TIMESTAMP       NOT NULL,
    CONSTRAINT fk_ofertas_empleador  FOREIGN KEY (id_empleador)       REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_ofertas_tipo_inm   FOREIGN KEY (id_tipo_inmueble)   REFERENCES empleo.tipo_inmueble(id_tipo_inmueble),
    CONSTRAINT fk_ofertas_tamano     FOREIGN KEY (id_tamano_inmueble) REFERENCES empleo.tamano_inmueble(id_tamano_inmueble),
    CONSTRAINT fk_ofertas_dias       FOREIGN KEY (id_dias_trabajados) REFERENCES empleo.dias_trabajados(id_dias_trabajados),
    CONSTRAINT fk_ofertas_modalidad  FOREIGN KEY (id_modalidad_trabajo) REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo),
    CONSTRAINT fk_ofertas_mascota    FOREIGN KEY (id_tipo_mascota)    REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT fk_ofertas_estado     FOREIGN KEY (id_estado)          REFERENCES catalogo.estados(id_estado)
);
 
CREATE TABLE empleo.TR_oferta_servicios (
    id_TR_oferta_servicios  SERIAL          PRIMARY KEY,
    id_ofertas              INT             NOT NULL,
    id_especialidades       INT             NOT NULL,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_ofertas, id_especialidades),
    CONSTRAINT fk_oferta_srv_oferta FOREIGN KEY (id_ofertas)        REFERENCES empleo.ofertas(id_ofertas),
    CONSTRAINT fk_oferta_srv_esp    FOREIGN KEY (id_especialidades) REFERENCES empleo.especialidades(id_especialidades)
);
 
CREATE TABLE empleo.oferta_fotos (
    id_oferta_fotos     SERIAL          PRIMARY KEY,
    id_ofertas          INT             NOT NULL,
    url_foto            VARCHAR(300)    NOT NULL,
    orden               INT             NOT NULL DEFAULT 0,
    es_principal        BOOLEAN         NOT NULL DEFAULT FALSE,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_oferta_fotos_oferta FOREIGN KEY (id_ofertas) REFERENCES empleo.ofertas(id_ofertas)
);
 
CREATE TABLE empleo.hojas_vida (
    id_hojas_vida       SERIAL          PRIMARY KEY,
    id_usuarios         INT             NOT NULL,
    nombre              VARCHAR(150)    NOT NULL,
    resumen             TEXT,
    es_predeterminada   BOOLEAN         NOT NULL DEFAULT FALSE,
    url_pdf             VARCHAR(300),
    es_publica          BOOLEAN         NOT NULL DEFAULT FALSE,
    progreso_pct        INT             NOT NULL DEFAULT 0,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_hv_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios)
);

CREATE TABLE empleo.hv_experiencias (
    id_hv_experiencias  SERIAL          PRIMARY KEY,
    id_hojas_vida       INT             NOT NULL,
    id_tipo             INT             NOT NULL,            -- FK → catalogo.tipos (contexto='experiencia_hv')
    descripcion         TEXT,
    empresa             VARCHAR(150),
    cargo               VARCHAR(100),
    fecha_inicio        DATE            NOT NULL,
    fecha_fin           DATE,
    activo              BOOLEAN         NOT NULL DEFAULT FALSE, -- true = trabajo actual
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_hv_exp_hv   FOREIGN KEY (id_hojas_vida) REFERENCES empleo.hojas_vida(id_hojas_vida),
    CONSTRAINT fk_hv_exp_tipo FOREIGN KEY (id_tipo)       REFERENCES catalogo.tipos(id_tipo)
);

CREATE TABLE empleo.postulaciones (
    id_postulaciones        SERIAL          PRIMARY KEY,
    id_ofertas              INT             NOT NULL,
    id_empleado             INT             NOT NULL,
    id_hojas_vida           INT             NOT NULL,
    id_estado               INT             NOT NULL,        -- FK → catalogo.estados (contexto='postulacion')
    disponible_desde        DATE            NOT NULL,
    id_modalidad_disp       INT             NOT NULL,        -- FK → catalogo.modalidades_trabajo
    id_turno_postulacion    INT             NOT NULL,        -- FK → catalogo.turnos
    nota_disponibilidad     TEXT,
    id_forma_cobro          INT             NOT NULL,        -- FK → catalogo.tipos (contexto='forma_cobro')
    tarifa_min              DECIMAL(10,2),
    tarifa_max              DECIMAL(10,2),
    mensaje_empleador       TEXT,
    acepta_terminos         BOOLEAN         NOT NULL DEFAULT FALSE,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    postulado_en            TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    respondido_en           TIMESTAMP,
    nota_rechazo            TEXT,
    origen_postulacion      BOOLEAN,                         -- true=empleador | false=empleado
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_post_oferta       FOREIGN KEY (id_ofertas)          REFERENCES empleo.ofertas(id_ofertas),
    CONSTRAINT fk_post_empleado     FOREIGN KEY (id_empleado)         REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_post_hv           FOREIGN KEY (id_hojas_vida)       REFERENCES empleo.hojas_vida(id_hojas_vida),
    CONSTRAINT fk_post_forma_cobro  FOREIGN KEY (id_forma_cobro)      REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT fk_post_estado       FOREIGN KEY (id_estado)           REFERENCES catalogo.estados(id_estado),
    CONSTRAINT fk_post_modalidad    FOREIGN KEY (id_modalidad_disp)   REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo),
    CONSTRAINT fk_post_turno        FOREIGN KEY (id_turno_postulacion) REFERENCES catalogo.turnos(id_turno)
);
 
CREATE TABLE empleo.TR_postulacion_dias (
    id_TR_postulacion_dias  SERIAL          PRIMARY KEY,
    id_postulaciones        INT             NOT NULL,
    id_dia_semana           INT             NOT NULL,        -- FK → catalogo.dias_semana
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_postulaciones, id_dia_semana),
    CONSTRAINT fk_post_dias_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones),
    CONSTRAINT fk_post_dias_dia  FOREIGN KEY (id_dia_semana)    REFERENCES catalogo.dias_semana(id_dia_semana)
);
 
CREATE TABLE empleo.postulacion_chips (
    id_postulacion_chips    SERIAL          PRIMARY KEY,
    id_postulaciones        INT             NOT NULL,
    texto                   VARCHAR(100)    NOT NULL,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_chips_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones)
);
 
CREATE TABLE empleo.resenas (
    id_resenas          SERIAL          PRIMARY KEY,
    id_postulaciones    INT             NOT NULL,
    id_reviewer         INT             NOT NULL,
    id_reviewed         INT             NOT NULL,
    calificacion        DECIMAL(2,1)    NOT NULL CHECK (calificacion BETWEEN 1.0 AND 5.0),
    comentario          TEXT,
    id_tipo             INT             NOT NULL,            -- FK → catalogo.tipos (contexto='resena')
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_resenas_post     FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones),
    CONSTRAINT fk_resenas_reviewer FOREIGN KEY (id_reviewer)      REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_resenas_reviewed FOREIGN KEY (id_reviewed)      REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_resenas_tipo     FOREIGN KEY (id_tipo)          REFERENCES catalogo.tipos(id_tipo)
);
 
CREATE TABLE empleo.contrataciones (
    id_contrataciones       SERIAL          PRIMARY KEY,
    id_empleador            INT             NOT NULL,
    id_empleado             INT             NOT NULL,
    id_ofertas              INT             NOT NULL,
    id_postulaciones        INT             NOT NULL,
    id_estado               INT             NOT NULL,        -- FK → catalogo.estados (contexto='contratacion')
    direccion_servicio      VARCHAR(200)    NOT NULL,
    fecha_inicio            DATE            NOT NULL,
    hora_inicio             VARCHAR(8)          NOT NULL,
    duracion_horas          DECIMAL(4,1),
    id_modalidad            INT             NOT NULL,        -- FK → catalogo.modalidades_trabajo
    tarifa_acordada         DECIMAL(10,2)   NOT NULL,
    total_estimado          DECIMAL(12,2),
    descripcion_trabajo     TEXT,
    nota_adicional          TEXT,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    finalizado_en           TIMESTAMP,
    CONSTRAINT fk_cont_empleador FOREIGN KEY (id_empleador)   REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_cont_empleado  FOREIGN KEY (id_empleado)    REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_cont_oferta    FOREIGN KEY (id_ofertas)     REFERENCES empleo.ofertas(id_ofertas),
    CONSTRAINT fk_cont_post      FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones),
    CONSTRAINT fk_cont_estado    FOREIGN KEY (id_estado)      REFERENCES catalogo.estados(id_estado),
    CONSTRAINT fk_cont_modalidad FOREIGN KEY (id_modalidad)   REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo)
);
 
CREATE TABLE empleo.TR_contratacion_especialidades (
    id_TR_contratacion_especialidades SERIAL  PRIMARY KEY,
    id_contrataciones   INT             NOT NULL,
    id_especialidades   INT             NOT NULL,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_contrataciones, id_especialidades),
    CONSTRAINT fk_cont_esp_cont FOREIGN KEY (id_contrataciones) REFERENCES empleo.contrataciones(id_contrataciones),
    CONSTRAINT fk_cont_esp_esp  FOREIGN KEY (id_especialidades) REFERENCES empleo.especialidades(id_especialidades)
);
 
CREATE TABLE empleo.horarios_agendados (
    id_horarios_agendados   SERIAL          PRIMARY KEY,
    id_contrataciones       INT             NOT NULL,
    id_dia_semana           INT             NOT NULL,        -- FK → catalogo.dias_semana
    id_turno                INT             NOT NULL,        -- FK → catalogo.turnos
    hora_inicio             VARCHAR(8)          NOT NULL,
    hora_fin                VARCHAR(8)          NOT NULL,
    nota                    TEXT,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_horarios_cont  FOREIGN KEY (id_contrataciones) REFERENCES empleo.contrataciones(id_contrataciones),
    CONSTRAINT fk_horarios_dia   FOREIGN KEY (id_dia_semana)     REFERENCES catalogo.dias_semana(id_dia_semana),
    CONSTRAINT fk_horarios_turno FOREIGN KEY (id_turno)          REFERENCES catalogo.turnos(id_turno)
);


-- =====================================================================
-- Esquema SOPORTE
-- =====================================================================
-- ============================================================
-- MÓDULO SOPORTE
-- ============================================================

CREATE SCHEMA IF NOT EXISTS soporte;

CREATE TABLE soporte.reportes (
    id_reportes         SERIAL          PRIMARY KEY,
    id_usuarios         INT             NOT NULL,
    id_tipo             INT             NOT NULL,            -- FK → catalogo.tipos (contexto='reporte')
    descripcion         TEXT            NOT NULL,
    archivo_url         VARCHAR(300),
    id_estado           INT             NOT NULL,            -- FK → catalogo.estados (contexto='reporte')
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT NOW(),
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_rep_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_rep_tipo     FOREIGN KEY (id_tipo)     REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT fk_rep_estado   FOREIGN KEY (id_estado)   REFERENCES catalogo.estados(id_estado)
);

CREATE TABLE soporte.reporte_mensajes (
    id_reporte_mensajes SERIAL          PRIMARY KEY,
    id_reportes         INT             NOT NULL,
    id_remitente        INT             NOT NULL,
    mensaje             TEXT            NOT NULL,
    archivo_url         VARCHAR(300),
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT NOW(),
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_rm_reportes  FOREIGN KEY (id_reportes)  REFERENCES soporte.reportes(id_reportes),
    CONSTRAINT fk_rm_remitente FOREIGN KEY (id_remitente) REFERENCES core.usuarios(id_usuarios)
);


-- =====================================================================
-- Esquema SUSCRIPCIONES
-- =====================================================================
CREATE SCHEMA IF NOT EXISTS suscripciones;

CREATE TABLE suscripciones.planes (
    id_planes           SERIAL          PRIMARY KEY,
    nombre              VARCHAR(50)     NOT NULL UNIQUE,
    precio_mensual      DECIMAL(10,2)   NOT NULL,
    precio_anual        DECIMAL(10,2),
    descripcion         TEXT,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT NOW(),
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT NOW()
);

CREATE TABLE suscripciones.plan_features (
    id_plan_features    SERIAL          PRIMARY KEY,
    id_planes           INT             NOT NULL,
    feature             VARCHAR(150)    NOT NULL,
    incluida            BOOLEAN         NOT NULL DEFAULT TRUE,
    activo              BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en           TIMESTAMP       NOT NULL DEFAULT NOW(),
    actualizado_en      TIMESTAMP       NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_pf_planes FOREIGN KEY (id_planes) REFERENCES suscripciones.planes(id_planes)
);

CREATE TABLE suscripciones.usuarios_suscripciones (
    id_usuarios_suscripciones   SERIAL      PRIMARY KEY,
    id_usuarios                 INT         NOT NULL,
    id_planes                   INT         NOT NULL,
    id_modalidad_suscripcion    INT         NOT NULL,        -- FK → catalogo.modalidades_suscripcion
    id_estado                   INT         NOT NULL,        -- FK → catalogo.estados (contexto='suscripcion')
    inicio_en                   TIMESTAMP   NOT NULL,
    fin_en                      TIMESTAMP,
    auto_renovar                BOOLEAN     NOT NULL DEFAULT TRUE,
    activo                      BOOLEAN     NOT NULL DEFAULT TRUE,
    creado_en                   TIMESTAMP   NOT NULL DEFAULT NOW(),
    actualizado_en              TIMESTAMP   NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_us_usuarios  FOREIGN KEY (id_usuarios)             REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_us_planes    FOREIGN KEY (id_planes)               REFERENCES suscripciones.planes(id_planes),
    CONSTRAINT fk_us_modalidad FOREIGN KEY (id_modalidad_suscripcion) REFERENCES catalogo.modalidades_suscripcion(id_modalidad_suscripcion),
    CONSTRAINT fk_us_estado    FOREIGN KEY (id_estado)               REFERENCES catalogo.estados(id_estado)
);


-- =====================================================================
-- Esquema TIENDA
-- =====================================================================
-- Esquema tienda: catalogo de productos, carrito, pedidos, pagos y saldo.
--
-- Este archivo contenia una copia del esquema de core (roles_usuarios,
-- usuarios, credenciales, sesiones...), de modo que ninguna de las 13 tablas
-- que los modelos de Tienda_APi esperan llegaba a existir. El script de
-- inserts, que si apunta a las tablas correctas, fallaba entero.
--
-- Las definiciones de abajo se derivan de los structs de Tienda_APi/models/,
-- respetando el nombre de columna de cada tag orm y la nulabilidad declarada.
--
-- ORDEN DE EJECUCION: depende de los esquemas catalogo y core, que deben
-- crearse antes.

CREATE SCHEMA IF NOT EXISTS tienda;

CREATE TABLE tienda.categorias_tienda (
    id_categorias_tienda    SERIAL          PRIMARY KEY,
    nombre                  VARCHAR(100)    NOT NULL,
    icono                   VARCHAR(50),
    activa                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tienda.productos (
    id_productos            SERIAL          PRIMARY KEY,
    id_categorias_tienda    INT             NOT NULL,
    nombre                  VARCHAR(150)    NOT NULL,
    descripcion             TEXT,
    id_tipo                 INT             NOT NULL,   -- FK → catalogo.tipos (contexto='producto_tienda')
    precio                  DECIMAL(12,2)   NOT NULL,
    precio_original         DECIMAL(12,2),
    descuento_pct           INT             NOT NULL DEFAULT 0,
    stock                   INT             NOT NULL DEFAULT 0,
    imagen_url              VARCHAR(300),
    es_nuevo                BOOLEAN         NOT NULL DEFAULT FALSE,
    destacado               BOOLEAN         NOT NULL DEFAULT FALSE,
    envio_gratis            BOOLEAN         NOT NULL DEFAULT FALSE,
    rating_promedio         DECIMAL(3,2)    NOT NULL DEFAULT 0,
    total_resenas           INT             NOT NULL DEFAULT 0,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_productos_categoria FOREIGN KEY (id_categorias_tienda) REFERENCES tienda.categorias_tienda(id_categorias_tienda),
    CONSTRAINT fk_productos_tipo      FOREIGN KEY (id_tipo)              REFERENCES catalogo.tipos(id_tipo),
    -- El backend no valida nada; estas restricciones son la unica defensa
    -- contra un precio negativo o un stock negativo.
    CONSTRAINT ck_productos_precio    CHECK (precio >= 0),
    CONSTRAINT ck_productos_stock     CHECK (stock >= 0),
    CONSTRAINT ck_productos_descuento CHECK (descuento_pct BETWEEN 0 AND 100)
);

CREATE TABLE tienda.cupones (
    id_cupones              SERIAL          PRIMARY KEY,
    codigo                  VARCHAR(50)     NOT NULL UNIQUE,
    descuento_pct           INT,
    descuento_fijo          DECIMAL(12,2),
    usos_maximos            INT,
    usos_actuales           INT             NOT NULL DEFAULT 0,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    expira_en               TIMESTAMP,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_cupones_pct   CHECK (descuento_pct IS NULL OR descuento_pct BETWEEN 0 AND 100),
    CONSTRAINT ck_cupones_fijo  CHECK (descuento_fijo IS NULL OR descuento_fijo >= 0),
    CONSTRAINT ck_cupones_usos  CHECK (usos_maximos IS NULL OR usos_actuales <= usos_maximos)
);

CREATE TABLE tienda.carritos (
    id_carritos             SERIAL          PRIMARY KEY,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    id_estado               INT             NOT NULL,   -- FK → catalogo.estados (contexto='carrito')
    id_cupones              INT,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_carritos_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_carritos_estado   FOREIGN KEY (id_estado)   REFERENCES catalogo.estados(id_estado),
    CONSTRAINT fk_carritos_cupon    FOREIGN KEY (id_cupones)  REFERENCES tienda.cupones(id_cupones)
);

CREATE TABLE tienda.tr_carrito_items (
    id_tr_carrito_items     SERIAL          PRIMARY KEY,
    id_carritos             INT             NOT NULL,
    id_productos            INT             NOT NULL,
    cantidad                INT             NOT NULL,
    precio_unitario         DECIMAL(12,2)   NOT NULL,
    seleccionado            BOOLEAN         NOT NULL DEFAULT TRUE,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_carritos, id_productos),
    CONSTRAINT fk_carrito_items_carrito  FOREIGN KEY (id_carritos)  REFERENCES tienda.carritos(id_carritos),
    CONSTRAINT fk_carrito_items_producto FOREIGN KEY (id_productos) REFERENCES tienda.productos(id_productos),
    CONSTRAINT ck_carrito_items_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_carrito_items_precio   CHECK (precio_unitario >= 0)
);

-- OJO con el nombre: la entidad se llama Facturacion pero su PK es id_pedidos
-- y las demas tablas la referencian como "pedidos". Son la misma cosa con tres
-- nombres; se conserva asi porque los modelos Go dependen de estos nombres.
CREATE TABLE tienda.facturacion (
    id_pedidos              SERIAL          PRIMARY KEY,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    id_carritos             INT             NOT NULL,
    id_estado               INT             NOT NULL,   -- FK → catalogo.estados (contexto='pedido')
    subtotal                DECIMAL(12,2)   NOT NULL DEFAULT 0,
    descuento_total         DECIMAL(12,2)   NOT NULL DEFAULT 0,
    cupon_descuento         DECIMAL(12,2)   NOT NULL DEFAULT 0,
    envio                   DECIMAL(12,2)   NOT NULL DEFAULT 0,
    total                   DECIMAL(12,2)   NOT NULL DEFAULT 0,
    factura_nombre          VARCHAR(150),
    factura_doc             VARCHAR(30),
    factura_correo          VARCHAR(150),
    factura_telefono        VARCHAR(20),
    factura_direccion       VARCHAR(200),
    factura_ciudad          VARCHAR(80),
    factura_dpto            VARCHAR(80),
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_facturacion_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_facturacion_carrito  FOREIGN KEY (id_carritos) REFERENCES tienda.carritos(id_carritos),
    CONSTRAINT fk_facturacion_estado   FOREIGN KEY (id_estado)   REFERENCES catalogo.estados(id_estado),
    -- El servidor no calcula estos importes: los recibe del cliente. Estas
    -- comprobaciones evitan al menos los valores imposibles.
    CONSTRAINT ck_facturacion_montos   CHECK (subtotal >= 0 AND total >= 0 AND envio >= 0)
);

CREATE TABLE tienda.pedido_items (
    id_pedido_items         SERIAL          PRIMARY KEY,
    id_pedidos              INT             NOT NULL,
    id_productos            INT             NOT NULL,
    cantidad                INT             NOT NULL,
    precio_unitario         DECIMAL(12,2)   NOT NULL,
    subtotal                DECIMAL(12,2)   NOT NULL,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pedido_items_pedido   FOREIGN KEY (id_pedidos)   REFERENCES tienda.facturacion(id_pedidos),
    CONSTRAINT fk_pedido_items_producto FOREIGN KEY (id_productos) REFERENCES tienda.productos(id_productos),
    CONSTRAINT ck_pedido_items_cantidad CHECK (cantidad > 0)
);

CREATE TABLE tienda.metodo_pago (
    id_metodo_pago          SERIAL          PRIMARY KEY,
    nombre                  VARCHAR(50)     NOT NULL,   -- tarjeta | pse | nequi | daviplata | saldo_jobsy
    descripcion             VARCHAR(200)    NOT NULL,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tienda.metodos_pago_guardados (
    id_metodos_pago_guardados SERIAL        PRIMARY KEY,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    id_metodo_pago          INT             NOT NULL,
    alias                   VARCHAR(80),
    numero_cuenta           VARCHAR(50)     NOT NULL,
    id_tipo_cuenta          INT             NOT NULL,   -- FK → catalogo.tipos (contexto='tipo_cuenta')
    es_principal            BOOLEAN         NOT NULL DEFAULT FALSE,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_mpg_usuarios FOREIGN KEY (id_usuarios)     REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_mpg_metodo   FOREIGN KEY (id_metodo_pago)  REFERENCES tienda.metodo_pago(id_metodo_pago),
    CONSTRAINT fk_mpg_tipo_cta FOREIGN KEY (id_tipo_cuenta)  REFERENCES catalogo.tipos(id_tipo)
);

-- Un solo metodo principal por usuario.
CREATE UNIQUE INDEX ux_mpg_principal ON tienda.metodos_pago_guardados (id_usuarios) WHERE es_principal AND activo;

CREATE TABLE tienda.pagos (
    id_pagos                SERIAL          PRIMARY KEY,
    id_pedidos              INT,
    -- Puente hacia empleo.contrataciones. Se deja como entero suelto y
    -- NULLABLE a proposito: un pago es de un pedido de tienda O de una
    -- contratacion, nunca de ambos, y el modelo Go los declara a los dos como
    -- obligatorios, lo que haria imposible registrar cualquiera de los dos
    -- casos. Es un problema de diseno del modelo, no del DDL.
    id_contrataciones       INT,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    id_metodo_pago          INT             NOT NULL,
    id_tipo_pago            INT             NOT NULL,   -- FK → catalogo.tipos (contexto='tipo_pago')
    id_estado               INT             NOT NULL,   -- FK → catalogo.estados (contexto='pago')
    -- Nullable, aunque el modelo Go lo declare obligatorio: un pago con
    -- tarjeta no tiene tipo de cuenta bancaria, y los propios inserts de
    -- semilla omiten esta columna. Con NOT NULL, el seed no entra.
    id_tipo_cuenta          INT,            -- FK → catalogo.tipos (contexto='cuenta_bancaria')
    monto                   DECIMAL(12,2)   NOT NULL,
    referencia_ext          VARCHAR(100),
    banco                   VARCHAR(100),
    titular_tarjeta         VARCHAR(150),
    ultimos4                VARCHAR(4),
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagos_pedido   FOREIGN KEY (id_pedidos)     REFERENCES tienda.facturacion(id_pedidos),
    CONSTRAINT fk_pagos_usuarios FOREIGN KEY (id_usuarios)    REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_pagos_metodo   FOREIGN KEY (id_metodo_pago) REFERENCES tienda.metodo_pago(id_metodo_pago),
    CONSTRAINT fk_pagos_tipo     FOREIGN KEY (id_tipo_pago)   REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT fk_pagos_estado   FOREIGN KEY (id_estado)      REFERENCES catalogo.estados(id_estado),
    CONSTRAINT fk_pagos_tipo_cta FOREIGN KEY (id_tipo_cuenta) REFERENCES catalogo.tipos(id_tipo),
    CONSTRAINT ck_pagos_monto    CHECK (monto >= 0),
    -- Un pago cuelga de un pedido o de una contratacion, no de ninguno ni de
    -- los dos.
    CONSTRAINT ck_pagos_origen   CHECK ((id_pedidos IS NULL) <> (id_contrataciones IS NULL))
);

CREATE TABLE tienda.tipo_transaccion (
    id_tipo_transaccion     SERIAL          PRIMARY KEY,
    nombre                  VARCHAR(50)     NOT NULL,   -- ingreso | egreso | reembolso
    descripcion             VARCHAR(200)    NOT NULL,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tienda.transacciones (
    id_transacciones        SERIAL          PRIMARY KEY,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    id_pagos                INT             NOT NULL,
    id_tipo_transaccion     INT             NOT NULL,
    monto                   DECIMAL(12,2)   NOT NULL,
    descripcion             TEXT,
    referencia              VARCHAR(100),
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_trans_usuarios FOREIGN KEY (id_usuarios)          REFERENCES core.usuarios(id_usuarios),
    CONSTRAINT fk_trans_pagos    FOREIGN KEY (id_pagos)             REFERENCES tienda.pagos(id_pagos),
    CONSTRAINT fk_trans_tipo     FOREIGN KEY (id_tipo_transaccion)  REFERENCES tienda.tipo_transaccion(id_tipo_transaccion)
);

CREATE TABLE tienda.saldo_jobsy (
    id_saldo_jobsy          SERIAL          PRIMARY KEY,
    id_usuarios             INT             NOT NULL,   -- FK → core.usuarios
    saldo_disponible        DECIMAL(12,2)   NOT NULL DEFAULT 0,
    total_ganado            DECIMAL(12,2)   NOT NULL DEFAULT 0,
    total_retirado          DECIMAL(12,2)   NOT NULL DEFAULT 0,
    proximo_pago            DATE,
    activo                  BOOLEAN         NOT NULL DEFAULT TRUE,
    creado_en               TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_saldo_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios),
    -- El endpoint PUT /v1/saldo_jobsy/:id permite fijar cualquier saldo sin
    -- autenticacion. Mientras eso siga asi, esto al menos impide un saldo
    -- negativo.
    CONSTRAINT ck_saldo_no_negativo CHECK (saldo_disponible >= 0 AND total_ganado >= 0 AND total_retirado >= 0)
);

-- Un unico monedero por usuario.
CREATE UNIQUE INDEX ux_saldo_usuario ON tienda.saldo_jobsy (id_usuarios);

-- Indices sobre las claves foraneas y las columnas por las que se filtra.
CREATE INDEX ix_productos_categoria   ON tienda.productos (id_categorias_tienda);
CREATE INDEX ix_productos_activo      ON tienda.productos (activo) WHERE activo;
CREATE INDEX ix_carritos_usuario      ON tienda.carritos (id_usuarios);
CREATE INDEX ix_carrito_items_carrito ON tienda.tr_carrito_items (id_carritos);
CREATE INDEX ix_facturacion_usuario   ON tienda.facturacion (id_usuarios);
CREATE INDEX ix_facturacion_estado    ON tienda.facturacion (id_estado);
CREATE INDEX ix_pedido_items_pedido   ON tienda.pedido_items (id_pedidos);
CREATE INDEX ix_pagos_pedido          ON tienda.pagos (id_pedidos);
CREATE INDEX ix_pagos_usuario         ON tienda.pagos (id_usuarios);
CREATE INDEX ix_pagos_contratacion    ON tienda.pagos (id_contrataciones);
CREATE INDEX ix_transacciones_usuario ON tienda.transacciones (id_usuarios);
CREATE INDEX ix_mpg_usuario           ON tienda.metodos_pago_guardados (id_usuarios);
