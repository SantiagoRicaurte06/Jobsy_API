--
-- PostgreSQL database dump
--

\restrict venmY9Ub2Rqj2gnPfa3Z1VEZgZxLVUhhQgfmoU1jisINDyAooixTml9LmDgwSnK

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: catalogo; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA catalogo;


--
-- Name: core; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA core;


--
-- Name: empleo; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA empleo;


--
-- Name: soporte; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA soporte;


--
-- Name: suscripciones; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA suscripciones;


--
-- Name: tienda; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA tienda;


--
-- Name: usuarios; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA usuarios;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dias_semana; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.dias_semana (
    id_dia_semana integer NOT NULL,
    nombre character varying(10) NOT NULL,
    nombre_completo character varying(20),
    orden integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: dias_semana_id_dia_semana_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.dias_semana_id_dia_semana_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dias_semana_id_dia_semana_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.dias_semana_id_dia_semana_seq OWNED BY catalogo.dias_semana.id_dia_semana;


--
-- Name: estados; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.estados (
    id_estado integer NOT NULL,
    contexto character varying(40) NOT NULL,
    nombre character varying(30) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: estados_id_estado_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.estados_id_estado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: estados_id_estado_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.estados_id_estado_seq OWNED BY catalogo.estados.id_estado;


--
-- Name: generos; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.generos (
    id_genero integer NOT NULL,
    nombre character varying(30) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: generos_id_genero_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.generos_id_genero_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: generos_id_genero_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.generos_id_genero_seq OWNED BY catalogo.generos.id_genero;


--
-- Name: modalidades_suscripcion; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.modalidades_suscripcion (
    id_modalidad_suscripcion integer NOT NULL,
    nombre character varying(20) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: modalidades_suscripcion_id_modalidad_suscripcion_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.modalidades_suscripcion_id_modalidad_suscripcion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: modalidades_suscripcion_id_modalidad_suscripcion_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.modalidades_suscripcion_id_modalidad_suscripcion_seq OWNED BY catalogo.modalidades_suscripcion.id_modalidad_suscripcion;


--
-- Name: modalidades_trabajo; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.modalidades_trabajo (
    id_modalidad_trabajo integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: modalidades_trabajo_id_modalidad_trabajo_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.modalidades_trabajo_id_modalidad_trabajo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: modalidades_trabajo_id_modalidad_trabajo_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.modalidades_trabajo_id_modalidad_trabajo_seq OWNED BY catalogo.modalidades_trabajo.id_modalidad_trabajo;


--
-- Name: niveles_experiencia; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.niveles_experiencia (
    id_nivel_experiencia integer NOT NULL,
    nombre character varying(40) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: niveles_experiencia_id_nivel_experiencia_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.niveles_experiencia_id_nivel_experiencia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: niveles_experiencia_id_nivel_experiencia_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.niveles_experiencia_id_nivel_experiencia_seq OWNED BY catalogo.niveles_experiencia.id_nivel_experiencia;


--
-- Name: tipos; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.tipos (
    id_tipo integer NOT NULL,
    contexto character varying(40) NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tipos_id_tipo_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.tipos_id_tipo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tipos_id_tipo_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.tipos_id_tipo_seq OWNED BY catalogo.tipos.id_tipo;


--
-- Name: turnos; Type: TABLE; Schema: catalogo; Owner: -
--

CREATE TABLE catalogo.turnos (
    id_turno integer NOT NULL,
    nombre character varying(30) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: turnos_id_turno_seq; Type: SEQUENCE; Schema: catalogo; Owner: -
--

CREATE SEQUENCE catalogo.turnos_id_turno_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: turnos_id_turno_seq; Type: SEQUENCE OWNED BY; Schema: catalogo; Owner: -
--

ALTER SEQUENCE catalogo.turnos_id_turno_seq OWNED BY catalogo.turnos.id_turno;


--
-- Name: credenciales; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.credenciales (
    id_credenciales integer NOT NULL,
    id_usuarios integer NOT NULL,
    password_hash character varying(255) NOT NULL,
    salt character varying(100),
    doble_factor boolean DEFAULT false NOT NULL,
    token_reset character varying(200),
    token_expira_en timestamp without time zone,
    ultimo_login timestamp without time zone,
    intentos_fallidos integer DEFAULT 0 NOT NULL,
    bloqueado boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: credenciales_id_credenciales_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.credenciales_id_credenciales_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: credenciales_id_credenciales_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.credenciales_id_credenciales_seq OWNED BY core.credenciales.id_credenciales;


--
-- Name: documentos_identidad; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.documentos_identidad (
    id_documentos_identidad integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_tipo_documento integer NOT NULL,
    numero_documento character varying(30) NOT NULL,
    fecha_expedicion date,
    lugar_expedicion character varying(100),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: documentos_identidad_id_documentos_identidad_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.documentos_identidad_id_documentos_identidad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documentos_identidad_id_documentos_identidad_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.documentos_identidad_id_documentos_identidad_seq OWNED BY core.documentos_identidad.id_documentos_identidad;


--
-- Name: roles_usuarios; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.roles_usuarios (
    id_roles_usuarios integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: roles_usuarios_id_roles_usuarios_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.roles_usuarios_id_roles_usuarios_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: roles_usuarios_id_roles_usuarios_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.roles_usuarios_id_roles_usuarios_seq OWNED BY core.roles_usuarios.id_roles_usuarios;


--
-- Name: sesiones; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.sesiones (
    id_sesiones integer NOT NULL,
    id_usuarios integer NOT NULL,
    token character varying(500) NOT NULL,
    dispositivo character varying(200),
    ip character varying(50),
    activa boolean DEFAULT true NOT NULL,
    expira_en timestamp without time zone NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: sesiones_id_sesiones_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.sesiones_id_sesiones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sesiones_id_sesiones_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.sesiones_id_sesiones_seq OWNED BY core.sesiones.id_sesiones;


--
-- Name: tipo_documento; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.tipo_documento (
    id_tipo_documento integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tipo_documento_id_tipo_documento_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.tipo_documento_id_tipo_documento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tipo_documento_id_tipo_documento_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.tipo_documento_id_tipo_documento_seq OWNED BY core.tipo_documento.id_tipo_documento;


--
-- Name: usuarios; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.usuarios (
    id_usuarios integer NOT NULL,
    nombre character varying(80) NOT NULL,
    apellido character varying(80) NOT NULL,
    correo character varying(150) NOT NULL,
    telefono character varying(20) NOT NULL,
    ciudad character varying(80) NOT NULL,
    fecha_nacimiento date NOT NULL,
    id_genero integer NOT NULL,
    nacionalidad character varying(60) NOT NULL,
    foto_url character varying(300) NOT NULL,
    id_roles_usuarios integer NOT NULL,
    disponible boolean DEFAULT true NOT NULL,
    perfil_publico boolean DEFAULT true NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: usuarios_id_usuarios_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.usuarios_id_usuarios_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: usuarios_id_usuarios_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.usuarios_id_usuarios_seq OWNED BY core.usuarios.id_usuarios;


--
-- Name: certificaciones; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.certificaciones (
    id_certificaciones integer NOT NULL,
    id_perfiles_empleado integer NOT NULL,
    nombre character varying(150) NOT NULL,
    entidad_emisora character varying(150),
    anio_emision integer,
    url_documento character varying(300),
    id_estado integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: certificaciones_id_certificaciones_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.certificaciones_id_certificaciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: certificaciones_id_certificaciones_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.certificaciones_id_certificaciones_seq OWNED BY empleo.certificaciones.id_certificaciones;


--
-- Name: contrataciones; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.contrataciones (
    id_contrataciones integer NOT NULL,
    id_empleador integer NOT NULL,
    id_empleado integer NOT NULL,
    id_ofertas integer NOT NULL,
    id_postulaciones integer NOT NULL,
    id_estado integer NOT NULL,
    direccion_servicio character varying(200) NOT NULL,
    fecha_inicio date NOT NULL,
    hora_inicio character varying(8) NOT NULL,
    duracion_horas numeric(4,1),
    id_modalidad integer NOT NULL,
    tarifa_acordada numeric(10,2) NOT NULL,
    total_estimado numeric(12,2),
    descripcion_trabajo text,
    nota_adicional text,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    finalizado_en timestamp without time zone
);


--
-- Name: contrataciones_id_contrataciones_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.contrataciones_id_contrataciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contrataciones_id_contrataciones_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.contrataciones_id_contrataciones_seq OWNED BY empleo.contrataciones.id_contrataciones;


--
-- Name: dias_trabajados; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.dias_trabajados (
    id_dias_trabajados integer NOT NULL,
    id_dia_semana integer NOT NULL,
    horas_trabajadas character varying(20),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: dias_trabajados_id_dias_trabajados_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.dias_trabajados_id_dias_trabajados_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: dias_trabajados_id_dias_trabajados_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.dias_trabajados_id_dias_trabajados_seq OWNED BY empleo.dias_trabajados.id_dias_trabajados;


--
-- Name: disponibilidad_empleado; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.disponibilidad_empleado (
    id_disponibilidad_empleado integer NOT NULL,
    id_perfiles_empleado integer NOT NULL,
    id_dia_semana integer NOT NULL,
    id_turno integer NOT NULL,
    hora_inicio character varying(8),
    hora_fin character varying(8),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: disponibilidad_empleado_id_disponibilidad_empleado_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.disponibilidad_empleado_id_disponibilidad_empleado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: disponibilidad_empleado_id_disponibilidad_empleado_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.disponibilidad_empleado_id_disponibilidad_empleado_seq OWNED BY empleo.disponibilidad_empleado.id_disponibilidad_empleado;


--
-- Name: documentos_usuario; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.documentos_usuario (
    id_documentos_usuario integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_tipo integer NOT NULL,
    url_archivo character varying(300) NOT NULL,
    id_estado integer NOT NULL,
    notas text,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    verificado_en timestamp without time zone
);


--
-- Name: documentos_usuario_id_documentos_usuario_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.documentos_usuario_id_documentos_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documentos_usuario_id_documentos_usuario_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.documentos_usuario_id_documentos_usuario_seq OWNED BY empleo.documentos_usuario.id_documentos_usuario;


--
-- Name: especialidades; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.especialidades (
    id_especialidades integer NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion character varying(200),
    icono character varying(50),
    activa boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: especialidades_id_especialidades_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.especialidades_id_especialidades_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: especialidades_id_especialidades_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.especialidades_id_especialidades_seq OWNED BY empleo.especialidades.id_especialidades;


--
-- Name: hojas_vida; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.hojas_vida (
    id_hojas_vida integer NOT NULL,
    id_usuarios integer NOT NULL,
    nombre character varying(150) NOT NULL,
    resumen text,
    es_predeterminada boolean DEFAULT false NOT NULL,
    url_pdf character varying(300),
    es_publica boolean DEFAULT false NOT NULL,
    progreso_pct integer DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    educacion text,
    habilidades text
);


--
-- Name: hojas_vida_id_hojas_vida_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.hojas_vida_id_hojas_vida_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hojas_vida_id_hojas_vida_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.hojas_vida_id_hojas_vida_seq OWNED BY empleo.hojas_vida.id_hojas_vida;


--
-- Name: horarios_agendados; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.horarios_agendados (
    id_horarios_agendados integer NOT NULL,
    id_contrataciones integer NOT NULL,
    id_dia_semana integer NOT NULL,
    id_turno integer NOT NULL,
    hora_inicio character varying(8) NOT NULL,
    hora_fin character varying(8) NOT NULL,
    nota text,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: horarios_agendados_id_horarios_agendados_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.horarios_agendados_id_horarios_agendados_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: horarios_agendados_id_horarios_agendados_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.horarios_agendados_id_horarios_agendados_seq OWNED BY empleo.horarios_agendados.id_horarios_agendados;


--
-- Name: hv_experiencias; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.hv_experiencias (
    id_hv_experiencias integer NOT NULL,
    id_hojas_vida integer NOT NULL,
    id_tipo integer NOT NULL,
    descripcion text,
    empresa character varying(150),
    cargo character varying(100),
    fecha_inicio date NOT NULL,
    fecha_fin date,
    activo boolean DEFAULT false NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: hv_experiencias_id_hv_experiencias_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.hv_experiencias_id_hv_experiencias_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hv_experiencias_id_hv_experiencias_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.hv_experiencias_id_hv_experiencias_seq OWNED BY empleo.hv_experiencias.id_hv_experiencias;


--
-- Name: oferta_fotos; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.oferta_fotos (
    id_oferta_fotos integer NOT NULL,
    id_ofertas integer NOT NULL,
    url_foto character varying(300) NOT NULL,
    orden integer DEFAULT 0 NOT NULL,
    es_principal boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: oferta_fotos_id_oferta_fotos_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.oferta_fotos_id_oferta_fotos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: oferta_fotos_id_oferta_fotos_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.oferta_fotos_id_oferta_fotos_seq OWNED BY empleo.oferta_fotos.id_oferta_fotos;


--
-- Name: ofertas; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.ofertas (
    id_ofertas integer NOT NULL,
    id_empleador integer NOT NULL,
    id_dias_trabajados integer,
    titulo character varying(150) NOT NULL,
    descripcion text,
    id_tipo_inmueble integer NOT NULL,
    id_tamano_inmueble integer NOT NULL,
    num_habitaciones integer,
    num_banos integer,
    barrio character varying(100),
    direccion character varying(200) NOT NULL,
    ciudad character varying(80) NOT NULL,
    tarifa_hora numeric(10,2) NOT NULL,
    tarifa_jornada numeric(10,2),
    horario_descripcion character varying(200),
    id_modalidad_trabajo integer NOT NULL,
    insumos_cliente boolean DEFAULT true NOT NULL,
    vigilancia boolean DEFAULT false NOT NULL,
    id_tipo_mascota integer NOT NULL,
    condiciones_extra text,
    id_estado integer NOT NULL,
    destacada boolean DEFAULT false NOT NULL,
    nueva boolean DEFAULT true NOT NULL,
    vistas integer DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expira_en timestamp without time zone NOT NULL
);


--
-- Name: ofertas_id_ofertas_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.ofertas_id_ofertas_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ofertas_id_ofertas_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.ofertas_id_ofertas_seq OWNED BY empleo.ofertas.id_ofertas;


--
-- Name: perfiles_empleado; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.perfiles_empleado (
    id_perfiles_empleado integer NOT NULL,
    id_usuarios integer NOT NULL,
    bio text,
    id_nivel_experiencia integer NOT NULL,
    anios_experiencia integer,
    tarifa_hora numeric(10,2),
    tarifa_negociable boolean DEFAULT false NOT NULL,
    id_modalidad_trabajo integer NOT NULL,
    id_turno_preferido integer NOT NULL,
    distancia_max_km integer,
    barrio_zona character varying(100),
    hv_visible boolean DEFAULT true NOT NULL,
    aparecer_busquedas boolean DEFAULT true NOT NULL,
    rating_promedio numeric(3,2) DEFAULT 0 NOT NULL,
    total_resenas integer DEFAULT 0 NOT NULL,
    total_trabajos integer DEFAULT 0 NOT NULL,
    verificado boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: perfiles_empleado_id_perfiles_empleado_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.perfiles_empleado_id_perfiles_empleado_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: perfiles_empleado_id_perfiles_empleado_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.perfiles_empleado_id_perfiles_empleado_seq OWNED BY empleo.perfiles_empleado.id_perfiles_empleado;


--
-- Name: postulacion_chips; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.postulacion_chips (
    id_postulacion_chips integer NOT NULL,
    id_postulaciones integer NOT NULL,
    texto character varying(100) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: postulacion_chips_id_postulacion_chips_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.postulacion_chips_id_postulacion_chips_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: postulacion_chips_id_postulacion_chips_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.postulacion_chips_id_postulacion_chips_seq OWNED BY empleo.postulacion_chips.id_postulacion_chips;


--
-- Name: postulaciones; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.postulaciones (
    id_postulaciones integer NOT NULL,
    id_ofertas integer NOT NULL,
    id_empleado integer NOT NULL,
    id_hojas_vida integer NOT NULL,
    id_estado integer NOT NULL,
    disponible_desde date NOT NULL,
    id_modalidad_disp integer NOT NULL,
    id_turno_postulacion integer NOT NULL,
    nota_disponibilidad text,
    id_forma_cobro integer NOT NULL,
    tarifa_min numeric(10,2),
    tarifa_max numeric(10,2),
    mensaje_empleador text,
    acepta_terminos boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    postulado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    respondido_en timestamp without time zone,
    nota_rechazo text,
    origen_postulacion boolean,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: postulaciones_id_postulaciones_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.postulaciones_id_postulaciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: postulaciones_id_postulaciones_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.postulaciones_id_postulaciones_seq OWNED BY empleo.postulaciones.id_postulaciones;


--
-- Name: resenas; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.resenas (
    id_resenas integer NOT NULL,
    id_postulaciones integer NOT NULL,
    id_reviewer integer NOT NULL,
    id_reviewed integer NOT NULL,
    calificacion numeric(2,1) NOT NULL,
    comentario text,
    id_tipo integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT resenas_calificacion_check CHECK (((calificacion >= 1.0) AND (calificacion <= 5.0)))
);


--
-- Name: resenas_id_resenas_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.resenas_id_resenas_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: resenas_id_resenas_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.resenas_id_resenas_seq OWNED BY empleo.resenas.id_resenas;


--
-- Name: tamano_inmueble; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tamano_inmueble (
    id_tamano_inmueble integer NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion character varying(200) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tamano_inmueble_id_tamano_inmueble_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tamano_inmueble_id_tamano_inmueble_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tamano_inmueble_id_tamano_inmueble_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tamano_inmueble_id_tamano_inmueble_seq OWNED BY empleo.tamano_inmueble.id_tamano_inmueble;


--
-- Name: tipo_inmueble; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tipo_inmueble (
    id_tipo_inmueble integer NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion character varying(200) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tipo_inmueble_id_tipo_inmueble_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tipo_inmueble_id_tipo_inmueble_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tipo_inmueble_id_tipo_inmueble_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tipo_inmueble_id_tipo_inmueble_seq OWNED BY empleo.tipo_inmueble.id_tipo_inmueble;


--
-- Name: tr_contratacion_especialidades; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tr_contratacion_especialidades (
    id_tr_contratacion_especialidades integer NOT NULL,
    id_contrataciones integer NOT NULL,
    id_especialidades integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tr_contratacion_especialidade_id_tr_contratacion_especialid_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tr_contratacion_especialidade_id_tr_contratacion_especialid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tr_contratacion_especialidade_id_tr_contratacion_especialid_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tr_contratacion_especialidade_id_tr_contratacion_especialid_seq OWNED BY empleo.tr_contratacion_especialidades.id_tr_contratacion_especialidades;


--
-- Name: tr_oferta_servicios; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tr_oferta_servicios (
    id_tr_oferta_servicios integer NOT NULL,
    id_ofertas integer NOT NULL,
    id_especialidades integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tr_oferta_servicios_id_tr_oferta_servicios_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tr_oferta_servicios_id_tr_oferta_servicios_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tr_oferta_servicios_id_tr_oferta_servicios_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tr_oferta_servicios_id_tr_oferta_servicios_seq OWNED BY empleo.tr_oferta_servicios.id_tr_oferta_servicios;


--
-- Name: tr_perfil_especialidades; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tr_perfil_especialidades (
    id_tr_perfil_especialidades integer NOT NULL,
    id_perfiles_empleado integer NOT NULL,
    id_especialidades integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tr_perfil_especialidades_id_tr_perfil_especialidades_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tr_perfil_especialidades_id_tr_perfil_especialidades_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tr_perfil_especialidades_id_tr_perfil_especialidades_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tr_perfil_especialidades_id_tr_perfil_especialidades_seq OWNED BY empleo.tr_perfil_especialidades.id_tr_perfil_especialidades;


--
-- Name: tr_postulacion_dias; Type: TABLE; Schema: empleo; Owner: -
--

CREATE TABLE empleo.tr_postulacion_dias (
    id_tr_postulacion_dias integer NOT NULL,
    id_postulaciones integer NOT NULL,
    id_dia_semana integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tr_postulacion_dias_id_tr_postulacion_dias_seq; Type: SEQUENCE; Schema: empleo; Owner: -
--

CREATE SEQUENCE empleo.tr_postulacion_dias_id_tr_postulacion_dias_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tr_postulacion_dias_id_tr_postulacion_dias_seq; Type: SEQUENCE OWNED BY; Schema: empleo; Owner: -
--

ALTER SEQUENCE empleo.tr_postulacion_dias_id_tr_postulacion_dias_seq OWNED BY empleo.tr_postulacion_dias.id_tr_postulacion_dias;


--
-- Name: reporte_mensajes; Type: TABLE; Schema: soporte; Owner: -
--

CREATE TABLE soporte.reporte_mensajes (
    id_reporte_mensajes integer NOT NULL,
    id_reportes integer NOT NULL,
    id_remitente integer NOT NULL,
    mensaje text NOT NULL,
    archivo_url character varying(300),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: reporte_mensajes_id_reporte_mensajes_seq; Type: SEQUENCE; Schema: soporte; Owner: -
--

CREATE SEQUENCE soporte.reporte_mensajes_id_reporte_mensajes_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reporte_mensajes_id_reporte_mensajes_seq; Type: SEQUENCE OWNED BY; Schema: soporte; Owner: -
--

ALTER SEQUENCE soporte.reporte_mensajes_id_reporte_mensajes_seq OWNED BY soporte.reporte_mensajes.id_reporte_mensajes;


--
-- Name: reportes; Type: TABLE; Schema: soporte; Owner: -
--

CREATE TABLE soporte.reportes (
    id_reportes integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_tipo integer NOT NULL,
    descripcion text NOT NULL,
    archivo_url character varying(300),
    id_estado integer NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: reportes_id_reportes_seq; Type: SEQUENCE; Schema: soporte; Owner: -
--

CREATE SEQUENCE soporte.reportes_id_reportes_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reportes_id_reportes_seq; Type: SEQUENCE OWNED BY; Schema: soporte; Owner: -
--

ALTER SEQUENCE soporte.reportes_id_reportes_seq OWNED BY soporte.reportes.id_reportes;


--
-- Name: plan_features; Type: TABLE; Schema: suscripciones; Owner: -
--

CREATE TABLE suscripciones.plan_features (
    id_plan_features integer NOT NULL,
    id_planes integer NOT NULL,
    feature character varying(150) NOT NULL,
    incluida boolean DEFAULT true NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: plan_features_id_plan_features_seq; Type: SEQUENCE; Schema: suscripciones; Owner: -
--

CREATE SEQUENCE suscripciones.plan_features_id_plan_features_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: plan_features_id_plan_features_seq; Type: SEQUENCE OWNED BY; Schema: suscripciones; Owner: -
--

ALTER SEQUENCE suscripciones.plan_features_id_plan_features_seq OWNED BY suscripciones.plan_features.id_plan_features;


--
-- Name: planes; Type: TABLE; Schema: suscripciones; Owner: -
--

CREATE TABLE suscripciones.planes (
    id_planes integer NOT NULL,
    nombre character varying(50) NOT NULL,
    precio_mensual numeric(10,2) NOT NULL,
    precio_anual numeric(10,2),
    descripcion text,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: planes_id_planes_seq; Type: SEQUENCE; Schema: suscripciones; Owner: -
--

CREATE SEQUENCE suscripciones.planes_id_planes_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: planes_id_planes_seq; Type: SEQUENCE OWNED BY; Schema: suscripciones; Owner: -
--

ALTER SEQUENCE suscripciones.planes_id_planes_seq OWNED BY suscripciones.planes.id_planes;


--
-- Name: usuarios_suscripciones; Type: TABLE; Schema: suscripciones; Owner: -
--

CREATE TABLE suscripciones.usuarios_suscripciones (
    id_usuarios_suscripciones integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_planes integer NOT NULL,
    id_modalidad_suscripcion integer NOT NULL,
    id_estado integer NOT NULL,
    inicio_en timestamp without time zone NOT NULL,
    fin_en timestamp without time zone,
    auto_renovar boolean DEFAULT true NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: usuarios_suscripciones_id_usuarios_suscripciones_seq; Type: SEQUENCE; Schema: suscripciones; Owner: -
--

CREATE SEQUENCE suscripciones.usuarios_suscripciones_id_usuarios_suscripciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: usuarios_suscripciones_id_usuarios_suscripciones_seq; Type: SEQUENCE OWNED BY; Schema: suscripciones; Owner: -
--

ALTER SEQUENCE suscripciones.usuarios_suscripciones_id_usuarios_suscripciones_seq OWNED BY suscripciones.usuarios_suscripciones.id_usuarios_suscripciones;


--
-- Name: carritos; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.carritos (
    id_carritos integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_estado integer NOT NULL,
    id_cupones integer,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: carritos_id_carritos_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.carritos_id_carritos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: carritos_id_carritos_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.carritos_id_carritos_seq OWNED BY tienda.carritos.id_carritos;


--
-- Name: categorias_tienda; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.categorias_tienda (
    id_categorias_tienda integer NOT NULL,
    nombre character varying(100) NOT NULL,
    icono character varying(50),
    activa boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: categorias_tienda_id_categorias_tienda_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.categorias_tienda_id_categorias_tienda_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: categorias_tienda_id_categorias_tienda_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.categorias_tienda_id_categorias_tienda_seq OWNED BY tienda.categorias_tienda.id_categorias_tienda;


--
-- Name: cupones; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.cupones (
    id_cupones integer NOT NULL,
    codigo character varying(50) NOT NULL,
    descuento_pct integer,
    descuento_fijo numeric(12,2),
    usos_maximos integer,
    usos_actuales integer DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    expira_en timestamp without time zone,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_cupones_fijo CHECK (((descuento_fijo IS NULL) OR (descuento_fijo >= (0)::numeric))),
    CONSTRAINT ck_cupones_pct CHECK (((descuento_pct IS NULL) OR ((descuento_pct >= 0) AND (descuento_pct <= 100)))),
    CONSTRAINT ck_cupones_usos CHECK (((usos_maximos IS NULL) OR (usos_actuales <= usos_maximos)))
);


--
-- Name: cupones_id_cupones_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.cupones_id_cupones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cupones_id_cupones_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.cupones_id_cupones_seq OWNED BY tienda.cupones.id_cupones;


--
-- Name: facturacion; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.facturacion (
    id_pedidos integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_carritos integer NOT NULL,
    id_estado integer NOT NULL,
    subtotal numeric(12,2) DEFAULT 0 NOT NULL,
    descuento_total numeric(12,2) DEFAULT 0 NOT NULL,
    cupon_descuento numeric(12,2) DEFAULT 0 NOT NULL,
    envio numeric(12,2) DEFAULT 0 NOT NULL,
    total numeric(12,2) DEFAULT 0 NOT NULL,
    factura_nombre character varying(150),
    factura_doc character varying(30),
    factura_correo character varying(150),
    factura_telefono character varying(20),
    factura_direccion character varying(200),
    factura_ciudad character varying(80),
    factura_dpto character varying(80),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    factura_barrio character varying(100),
    factura_detalle character varying(150),
    factura_notas character varying(300),
    CONSTRAINT ck_facturacion_montos CHECK (((subtotal >= (0)::numeric) AND (total >= (0)::numeric) AND (envio >= (0)::numeric)))
);


--
-- Name: facturacion_id_pedidos_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.facturacion_id_pedidos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: facturacion_id_pedidos_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.facturacion_id_pedidos_seq OWNED BY tienda.facturacion.id_pedidos;


--
-- Name: metodo_pago; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.metodo_pago (
    id_metodo_pago integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.metodo_pago_id_metodo_pago_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.metodo_pago_id_metodo_pago_seq OWNED BY tienda.metodo_pago.id_metodo_pago;


--
-- Name: metodos_pago_guardados; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.metodos_pago_guardados (
    id_metodos_pago_guardados integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_metodo_pago integer NOT NULL,
    alias character varying(80),
    numero_cuenta character varying(50) NOT NULL,
    id_tipo_cuenta integer NOT NULL,
    es_principal boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: metodos_pago_guardados_id_metodos_pago_guardados_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.metodos_pago_guardados_id_metodos_pago_guardados_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: metodos_pago_guardados_id_metodos_pago_guardados_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.metodos_pago_guardados_id_metodos_pago_guardados_seq OWNED BY tienda.metodos_pago_guardados.id_metodos_pago_guardados;


--
-- Name: pagos; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.pagos (
    id_pagos integer NOT NULL,
    id_pedidos integer,
    id_contrataciones integer,
    id_usuarios integer NOT NULL,
    id_metodo_pago integer NOT NULL,
    id_tipo_pago integer NOT NULL,
    id_estado integer NOT NULL,
    id_tipo_cuenta integer,
    monto numeric(12,2) NOT NULL,
    referencia_ext character varying(100),
    banco character varying(100),
    titular_tarjeta character varying(150),
    ultimos4 character varying(4),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_pagos_monto CHECK ((monto >= (0)::numeric)),
    CONSTRAINT ck_pagos_origen CHECK (((id_pedidos IS NULL) <> (id_contrataciones IS NULL)))
);


--
-- Name: pagos_id_pagos_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.pagos_id_pagos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pagos_id_pagos_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.pagos_id_pagos_seq OWNED BY tienda.pagos.id_pagos;


--
-- Name: pedido_items; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.pedido_items (
    id_pedido_items integer NOT NULL,
    id_pedidos integer NOT NULL,
    id_productos integer NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(12,2) NOT NULL,
    subtotal numeric(12,2) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_pedido_items_cantidad CHECK ((cantidad > 0))
);


--
-- Name: pedido_items_id_pedido_items_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.pedido_items_id_pedido_items_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pedido_items_id_pedido_items_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.pedido_items_id_pedido_items_seq OWNED BY tienda.pedido_items.id_pedido_items;


--
-- Name: productos; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.productos (
    id_productos integer NOT NULL,
    id_categorias_tienda integer NOT NULL,
    nombre character varying(150) NOT NULL,
    descripcion text,
    id_tipo integer NOT NULL,
    precio numeric(12,2) NOT NULL,
    precio_original numeric(12,2),
    descuento_pct integer DEFAULT 0 NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    imagen_url character varying(300),
    es_nuevo boolean DEFAULT false NOT NULL,
    destacado boolean DEFAULT false NOT NULL,
    envio_gratis boolean DEFAULT false NOT NULL,
    rating_promedio numeric(3,2) DEFAULT 0 NOT NULL,
    total_resenas integer DEFAULT 0 NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_productos_descuento CHECK (((descuento_pct >= 0) AND (descuento_pct <= 100))),
    CONSTRAINT ck_productos_precio CHECK ((precio >= (0)::numeric)),
    CONSTRAINT ck_productos_stock CHECK ((stock >= 0))
);


--
-- Name: productos_id_productos_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.productos_id_productos_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: productos_id_productos_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.productos_id_productos_seq OWNED BY tienda.productos.id_productos;


--
-- Name: saldo_jobsy; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.saldo_jobsy (
    id_saldo_jobsy integer NOT NULL,
    id_usuarios integer NOT NULL,
    saldo_disponible numeric(12,2) DEFAULT 0 NOT NULL,
    total_ganado numeric(12,2) DEFAULT 0 NOT NULL,
    total_retirado numeric(12,2) DEFAULT 0 NOT NULL,
    proximo_pago date,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_saldo_no_negativo CHECK (((saldo_disponible >= (0)::numeric) AND (total_ganado >= (0)::numeric) AND (total_retirado >= (0)::numeric)))
);


--
-- Name: saldo_jobsy_id_saldo_jobsy_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.saldo_jobsy_id_saldo_jobsy_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: saldo_jobsy_id_saldo_jobsy_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.saldo_jobsy_id_saldo_jobsy_seq OWNED BY tienda.saldo_jobsy.id_saldo_jobsy;


--
-- Name: tipo_transaccion; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.tipo_transaccion (
    id_tipo_transaccion integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion character varying(200) NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tipo_transaccion_id_tipo_transaccion_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.tipo_transaccion_id_tipo_transaccion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tipo_transaccion_id_tipo_transaccion_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.tipo_transaccion_id_tipo_transaccion_seq OWNED BY tienda.tipo_transaccion.id_tipo_transaccion;


--
-- Name: tr_carrito_items; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.tr_carrito_items (
    id_tr_carrito_items integer NOT NULL,
    id_carritos integer NOT NULL,
    id_productos integer NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(12,2) NOT NULL,
    seleccionado boolean DEFAULT true NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_carrito_items_cantidad CHECK ((cantidad > 0)),
    CONSTRAINT ck_carrito_items_precio CHECK ((precio_unitario >= (0)::numeric))
);


--
-- Name: tr_carrito_items_id_tr_carrito_items_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.tr_carrito_items_id_tr_carrito_items_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tr_carrito_items_id_tr_carrito_items_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.tr_carrito_items_id_tr_carrito_items_seq OWNED BY tienda.tr_carrito_items.id_tr_carrito_items;


--
-- Name: transacciones; Type: TABLE; Schema: tienda; Owner: -
--

CREATE TABLE tienda.transacciones (
    id_transacciones integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_pagos integer NOT NULL,
    id_tipo_transaccion integer NOT NULL,
    monto numeric(12,2) NOT NULL,
    descripcion text,
    referencia character varying(100),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    actualizado_en timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: transacciones_id_transacciones_seq; Type: SEQUENCE; Schema: tienda; Owner: -
--

CREATE SEQUENCE tienda.transacciones_id_transacciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: transacciones_id_transacciones_seq; Type: SEQUENCE OWNED BY; Schema: tienda; Owner: -
--

ALTER SEQUENCE tienda.transacciones_id_transacciones_seq OWNED BY tienda.transacciones.id_transacciones;


--
-- Name: configuraciones; Type: TABLE; Schema: usuarios; Owner: -
--

CREATE TABLE usuarios.configuraciones (
    id_configuraciones integer NOT NULL,
    id_usuarios integer NOT NULL,
    perfil_publico boolean DEFAULT false NOT NULL,
    mostrar_correo boolean DEFAULT false NOT NULL,
    mostrar_telefono boolean DEFAULT false NOT NULL,
    hv_visible boolean DEFAULT false NOT NULL,
    aparecer_busquedas boolean DEFAULT false NOT NULL,
    mostrar_ubicacion boolean DEFAULT false NOT NULL,
    doble_factor boolean DEFAULT false NOT NULL,
    notif_correo boolean DEFAULT false NOT NULL,
    notif_plataforma boolean DEFAULT false NOT NULL,
    notif_nuevas_ofertas boolean DEFAULT false NOT NULL,
    notif_actualizaciones boolean DEFAULT false NOT NULL,
    notif_mensajes boolean DEFAULT false NOT NULL,
    notif_postulaciones boolean DEFAULT false NOT NULL,
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: configuraciones_id_configuraciones_seq; Type: SEQUENCE; Schema: usuarios; Owner: -
--

CREATE SEQUENCE usuarios.configuraciones_id_configuraciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: configuraciones_id_configuraciones_seq; Type: SEQUENCE OWNED BY; Schema: usuarios; Owner: -
--

ALTER SEQUENCE usuarios.configuraciones_id_configuraciones_seq OWNED BY usuarios.configuraciones.id_configuraciones;


--
-- Name: notificaciones; Type: TABLE; Schema: usuarios; Owner: -
--

CREATE TABLE usuarios.notificaciones (
    id_notificaciones integer NOT NULL,
    id_usuarios integer NOT NULL,
    id_tipo integer NOT NULL,
    titulo character varying(255) NOT NULL,
    cuerpo text,
    leida boolean DEFAULT false NOT NULL,
    url_destino character varying(300),
    activo boolean DEFAULT true NOT NULL,
    creado_en timestamp without time zone DEFAULT now() NOT NULL,
    actualizado_en timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: notificaciones_id_notificaciones_seq; Type: SEQUENCE; Schema: usuarios; Owner: -
--

CREATE SEQUENCE usuarios.notificaciones_id_notificaciones_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notificaciones_id_notificaciones_seq; Type: SEQUENCE OWNED BY; Schema: usuarios; Owner: -
--

ALTER SEQUENCE usuarios.notificaciones_id_notificaciones_seq OWNED BY usuarios.notificaciones.id_notificaciones;


--
-- Name: dias_semana id_dia_semana; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.dias_semana ALTER COLUMN id_dia_semana SET DEFAULT nextval('catalogo.dias_semana_id_dia_semana_seq'::regclass);


--
-- Name: estados id_estado; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.estados ALTER COLUMN id_estado SET DEFAULT nextval('catalogo.estados_id_estado_seq'::regclass);


--
-- Name: generos id_genero; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.generos ALTER COLUMN id_genero SET DEFAULT nextval('catalogo.generos_id_genero_seq'::regclass);


--
-- Name: modalidades_suscripcion id_modalidad_suscripcion; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_suscripcion ALTER COLUMN id_modalidad_suscripcion SET DEFAULT nextval('catalogo.modalidades_suscripcion_id_modalidad_suscripcion_seq'::regclass);


--
-- Name: modalidades_trabajo id_modalidad_trabajo; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_trabajo ALTER COLUMN id_modalidad_trabajo SET DEFAULT nextval('catalogo.modalidades_trabajo_id_modalidad_trabajo_seq'::regclass);


--
-- Name: niveles_experiencia id_nivel_experiencia; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.niveles_experiencia ALTER COLUMN id_nivel_experiencia SET DEFAULT nextval('catalogo.niveles_experiencia_id_nivel_experiencia_seq'::regclass);


--
-- Name: tipos id_tipo; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.tipos ALTER COLUMN id_tipo SET DEFAULT nextval('catalogo.tipos_id_tipo_seq'::regclass);


--
-- Name: turnos id_turno; Type: DEFAULT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.turnos ALTER COLUMN id_turno SET DEFAULT nextval('catalogo.turnos_id_turno_seq'::regclass);


--
-- Name: credenciales id_credenciales; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.credenciales ALTER COLUMN id_credenciales SET DEFAULT nextval('core.credenciales_id_credenciales_seq'::regclass);


--
-- Name: documentos_identidad id_documentos_identidad; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad ALTER COLUMN id_documentos_identidad SET DEFAULT nextval('core.documentos_identidad_id_documentos_identidad_seq'::regclass);


--
-- Name: roles_usuarios id_roles_usuarios; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.roles_usuarios ALTER COLUMN id_roles_usuarios SET DEFAULT nextval('core.roles_usuarios_id_roles_usuarios_seq'::regclass);


--
-- Name: sesiones id_sesiones; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sesiones ALTER COLUMN id_sesiones SET DEFAULT nextval('core.sesiones_id_sesiones_seq'::regclass);


--
-- Name: tipo_documento id_tipo_documento; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.tipo_documento ALTER COLUMN id_tipo_documento SET DEFAULT nextval('core.tipo_documento_id_tipo_documento_seq'::regclass);


--
-- Name: usuarios id_usuarios; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.usuarios ALTER COLUMN id_usuarios SET DEFAULT nextval('core.usuarios_id_usuarios_seq'::regclass);


--
-- Name: certificaciones id_certificaciones; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.certificaciones ALTER COLUMN id_certificaciones SET DEFAULT nextval('empleo.certificaciones_id_certificaciones_seq'::regclass);


--
-- Name: contrataciones id_contrataciones; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones ALTER COLUMN id_contrataciones SET DEFAULT nextval('empleo.contrataciones_id_contrataciones_seq'::regclass);


--
-- Name: dias_trabajados id_dias_trabajados; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.dias_trabajados ALTER COLUMN id_dias_trabajados SET DEFAULT nextval('empleo.dias_trabajados_id_dias_trabajados_seq'::regclass);


--
-- Name: disponibilidad_empleado id_disponibilidad_empleado; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado ALTER COLUMN id_disponibilidad_empleado SET DEFAULT nextval('empleo.disponibilidad_empleado_id_disponibilidad_empleado_seq'::regclass);


--
-- Name: documentos_usuario id_documentos_usuario; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.documentos_usuario ALTER COLUMN id_documentos_usuario SET DEFAULT nextval('empleo.documentos_usuario_id_documentos_usuario_seq'::regclass);


--
-- Name: especialidades id_especialidades; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.especialidades ALTER COLUMN id_especialidades SET DEFAULT nextval('empleo.especialidades_id_especialidades_seq'::regclass);


--
-- Name: hojas_vida id_hojas_vida; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hojas_vida ALTER COLUMN id_hojas_vida SET DEFAULT nextval('empleo.hojas_vida_id_hojas_vida_seq'::regclass);


--
-- Name: horarios_agendados id_horarios_agendados; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.horarios_agendados ALTER COLUMN id_horarios_agendados SET DEFAULT nextval('empleo.horarios_agendados_id_horarios_agendados_seq'::regclass);


--
-- Name: hv_experiencias id_hv_experiencias; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hv_experiencias ALTER COLUMN id_hv_experiencias SET DEFAULT nextval('empleo.hv_experiencias_id_hv_experiencias_seq'::regclass);


--
-- Name: oferta_fotos id_oferta_fotos; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.oferta_fotos ALTER COLUMN id_oferta_fotos SET DEFAULT nextval('empleo.oferta_fotos_id_oferta_fotos_seq'::regclass);


--
-- Name: ofertas id_ofertas; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas ALTER COLUMN id_ofertas SET DEFAULT nextval('empleo.ofertas_id_ofertas_seq'::regclass);


--
-- Name: perfiles_empleado id_perfiles_empleado; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado ALTER COLUMN id_perfiles_empleado SET DEFAULT nextval('empleo.perfiles_empleado_id_perfiles_empleado_seq'::regclass);


--
-- Name: postulacion_chips id_postulacion_chips; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulacion_chips ALTER COLUMN id_postulacion_chips SET DEFAULT nextval('empleo.postulacion_chips_id_postulacion_chips_seq'::regclass);


--
-- Name: postulaciones id_postulaciones; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones ALTER COLUMN id_postulaciones SET DEFAULT nextval('empleo.postulaciones_id_postulaciones_seq'::regclass);


--
-- Name: resenas id_resenas; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas ALTER COLUMN id_resenas SET DEFAULT nextval('empleo.resenas_id_resenas_seq'::regclass);


--
-- Name: tamano_inmueble id_tamano_inmueble; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tamano_inmueble ALTER COLUMN id_tamano_inmueble SET DEFAULT nextval('empleo.tamano_inmueble_id_tamano_inmueble_seq'::regclass);


--
-- Name: tipo_inmueble id_tipo_inmueble; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tipo_inmueble ALTER COLUMN id_tipo_inmueble SET DEFAULT nextval('empleo.tipo_inmueble_id_tipo_inmueble_seq'::regclass);


--
-- Name: tr_contratacion_especialidades id_tr_contratacion_especialidades; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_contratacion_especialidades ALTER COLUMN id_tr_contratacion_especialidades SET DEFAULT nextval('empleo.tr_contratacion_especialidade_id_tr_contratacion_especialid_seq'::regclass);


--
-- Name: tr_oferta_servicios id_tr_oferta_servicios; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_oferta_servicios ALTER COLUMN id_tr_oferta_servicios SET DEFAULT nextval('empleo.tr_oferta_servicios_id_tr_oferta_servicios_seq'::regclass);


--
-- Name: tr_perfil_especialidades id_tr_perfil_especialidades; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_perfil_especialidades ALTER COLUMN id_tr_perfil_especialidades SET DEFAULT nextval('empleo.tr_perfil_especialidades_id_tr_perfil_especialidades_seq'::regclass);


--
-- Name: tr_postulacion_dias id_tr_postulacion_dias; Type: DEFAULT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_postulacion_dias ALTER COLUMN id_tr_postulacion_dias SET DEFAULT nextval('empleo.tr_postulacion_dias_id_tr_postulacion_dias_seq'::regclass);


--
-- Name: reporte_mensajes id_reporte_mensajes; Type: DEFAULT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reporte_mensajes ALTER COLUMN id_reporte_mensajes SET DEFAULT nextval('soporte.reporte_mensajes_id_reporte_mensajes_seq'::regclass);


--
-- Name: reportes id_reportes; Type: DEFAULT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reportes ALTER COLUMN id_reportes SET DEFAULT nextval('soporte.reportes_id_reportes_seq'::regclass);


--
-- Name: plan_features id_plan_features; Type: DEFAULT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.plan_features ALTER COLUMN id_plan_features SET DEFAULT nextval('suscripciones.plan_features_id_plan_features_seq'::regclass);


--
-- Name: planes id_planes; Type: DEFAULT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.planes ALTER COLUMN id_planes SET DEFAULT nextval('suscripciones.planes_id_planes_seq'::regclass);


--
-- Name: usuarios_suscripciones id_usuarios_suscripciones; Type: DEFAULT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones ALTER COLUMN id_usuarios_suscripciones SET DEFAULT nextval('suscripciones.usuarios_suscripciones_id_usuarios_suscripciones_seq'::regclass);


--
-- Name: carritos id_carritos; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.carritos ALTER COLUMN id_carritos SET DEFAULT nextval('tienda.carritos_id_carritos_seq'::regclass);


--
-- Name: categorias_tienda id_categorias_tienda; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.categorias_tienda ALTER COLUMN id_categorias_tienda SET DEFAULT nextval('tienda.categorias_tienda_id_categorias_tienda_seq'::regclass);


--
-- Name: cupones id_cupones; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.cupones ALTER COLUMN id_cupones SET DEFAULT nextval('tienda.cupones_id_cupones_seq'::regclass);


--
-- Name: facturacion id_pedidos; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.facturacion ALTER COLUMN id_pedidos SET DEFAULT nextval('tienda.facturacion_id_pedidos_seq'::regclass);


--
-- Name: metodo_pago id_metodo_pago; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodo_pago ALTER COLUMN id_metodo_pago SET DEFAULT nextval('tienda.metodo_pago_id_metodo_pago_seq'::regclass);


--
-- Name: metodos_pago_guardados id_metodos_pago_guardados; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodos_pago_guardados ALTER COLUMN id_metodos_pago_guardados SET DEFAULT nextval('tienda.metodos_pago_guardados_id_metodos_pago_guardados_seq'::regclass);


--
-- Name: pagos id_pagos; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos ALTER COLUMN id_pagos SET DEFAULT nextval('tienda.pagos_id_pagos_seq'::regclass);


--
-- Name: pedido_items id_pedido_items; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pedido_items ALTER COLUMN id_pedido_items SET DEFAULT nextval('tienda.pedido_items_id_pedido_items_seq'::regclass);


--
-- Name: productos id_productos; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.productos ALTER COLUMN id_productos SET DEFAULT nextval('tienda.productos_id_productos_seq'::regclass);


--
-- Name: saldo_jobsy id_saldo_jobsy; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.saldo_jobsy ALTER COLUMN id_saldo_jobsy SET DEFAULT nextval('tienda.saldo_jobsy_id_saldo_jobsy_seq'::regclass);


--
-- Name: tipo_transaccion id_tipo_transaccion; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tipo_transaccion ALTER COLUMN id_tipo_transaccion SET DEFAULT nextval('tienda.tipo_transaccion_id_tipo_transaccion_seq'::regclass);


--
-- Name: tr_carrito_items id_tr_carrito_items; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tr_carrito_items ALTER COLUMN id_tr_carrito_items SET DEFAULT nextval('tienda.tr_carrito_items_id_tr_carrito_items_seq'::regclass);


--
-- Name: transacciones id_transacciones; Type: DEFAULT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.transacciones ALTER COLUMN id_transacciones SET DEFAULT nextval('tienda.transacciones_id_transacciones_seq'::regclass);


--
-- Name: configuraciones id_configuraciones; Type: DEFAULT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.configuraciones ALTER COLUMN id_configuraciones SET DEFAULT nextval('usuarios.configuraciones_id_configuraciones_seq'::regclass);


--
-- Name: notificaciones id_notificaciones; Type: DEFAULT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.notificaciones ALTER COLUMN id_notificaciones SET DEFAULT nextval('usuarios.notificaciones_id_notificaciones_seq'::regclass);


--
-- Data for Name: dias_semana; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.dias_semana (id_dia_semana, nombre, nombre_completo, orden, activo, creado_en, actualizado_en) FROM stdin;
1	lun	Lunes	1	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
2	mar	Martes	2	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
3	mie	Miercoles	3	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
4	jue	Jueves	4	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
5	vie	Viernes	5	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
6	sab	Sabado	6	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
7	dom	Domingo	7	t	2026-11-30 12:46:48.519233	2026-11-30 12:46:48.519233
\.


--
-- Data for Name: estados; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.estados (id_estado, contexto, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	carrito	activo	Carrito en uso	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
2	carrito	pagado	Carrito ya pagado	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
3	certificacion	pendiente	Certificación por validar	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
4	certificacion	validado	Certificación validada	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
5	contratacion	activa	Contratación en curso	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
6	contratacion	completada	Contratación finalizada	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
7	documento	pendiente	Documento por verificar	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
8	documento	verificado	Documento verificado	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
9	oferta	activa	Oferta publicada y vigente	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
10	pago	aprobado	Pago aprobado	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
11	pago	pendiente	Pago pendiente	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
12	pedido	pagado	Pedido pagado	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
13	pedido	pendiente	Pedido pendiente de pago	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
14	postulacion	pendiente	Postulación pendiente	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
15	postulacion	revisando	Postulación en revisión	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
16	reporte	abierto	Reporte abierto	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
17	reporte	en_revision	Reporte en revisión	t	2026-11-30 12:46:48.550598	2026-11-30 12:46:48.550598
\.


--
-- Data for Name: generos; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.generos (id_genero, nombre, activo, creado_en, actualizado_en) FROM stdin;
1	Masculino	t	2026-11-30 12:46:48.501405	2026-11-30 12:46:48.501405
2	Femenino	t	2026-11-30 12:46:48.501405	2026-11-30 12:46:48.501405
3	Otro	t	2026-11-30 12:46:48.501405	2026-11-30 12:46:48.501405
\.


--
-- Data for Name: modalidades_suscripcion; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.modalidades_suscripcion (id_modalidad_suscripcion, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	mensual	Cobro cada mes	t	2026-11-30 12:46:48.523234	2026-11-30 12:46:48.523234
2	anual	Cobro cada ano	t	2026-11-30 12:46:48.523234	2026-11-30 12:46:48.523234
\.


--
-- Data for Name: modalidades_trabajo; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.modalidades_trabajo (id_modalidad_trabajo, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	por_horas	Servicio cobrado por hora trabajada	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
2	tiempo_completo	Jornada laboral completa	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
3	por_jornadas	Jornadas sueltas acordadas con el empleador	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
4	fines_semana	Solo sabados y domingos	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
5	interno	El empleado reside en el lugar de trabajo	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
6	dias_especificos	Dias concretos pactados de antemano	t	2026-11-30 12:46:48.511269	2026-11-30 12:46:48.511269
\.


--
-- Data for Name: niveles_experiencia; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.niveles_experiencia (id_nivel_experiencia, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	sin_experiencia	Sin experiencia previa comprobable	t	2026-11-30 12:46:48.506828	2026-11-30 12:46:48.506828
2	intermedio	Entre uno y tres anos de experiencia	t	2026-11-30 12:46:48.506828	2026-11-30 12:46:48.506828
3	experto	Mas de tres anos de experiencia	t	2026-11-30 12:46:48.506828	2026-11-30 12:46:48.506828
\.


--
-- Data for Name: tipos; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.tipos (id_tipo, contexto, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	producto_tienda	insumos_aseo	Productos de limpieza	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
2	producto_tienda	equipo	Equipos y herramientas	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
3	producto_tienda	proteccion	Elementos de proteccion personal	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
4	producto_tienda	uniforme	Uniformes y ropa de trabajo	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
5	pago	tienda	Pago de un pedido de la tienda	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
6	pago	contratacion	Pago de un servicio contratado	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
7	pago	suscripcion	Pago de una suscripcion	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
8	cuenta_bancaria	ahorros	Cuenta de ahorros	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
9	cuenta_bancaria	corriente	Cuenta corriente	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
10	documento_usuario	foto	Fotografia del documento de identidad	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
11	documento_usuario	antecedentes	Certificado de antecedentes	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
12	documento_usuario	hoja_vida	Hoja de vida en PDF	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
13	mascota	ninguna	Sin mascotas en la vivienda	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
14	mascota	perros	Perros en la vivienda	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
15	mascota	gatos	Gatos en la vivienda	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
16	mascota	varias	Varias especies	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
17	experiencia_hv	hogar_residencial	Experiencia en hogares	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
18	experiencia_hv	oficina_comercial	Experiencia en oficinas o locales	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
19	forma_cobro	efectivo	Cobro en efectivo	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
20	forma_cobro	transferencia	Cobro por transferencia	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
21	forma_cobro	saldo_jobsy	Cobro al saldo de la plataforma	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
22	resena	empleador_a_empleado	Resena escrita por el empleador	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
23	resena	empleado_a_empleador	Resena escrita por el empleado	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
24	reporte	tecnico	Problema tecnico de la plataforma	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
25	reporte	usuario	Reporte sobre otro usuario	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
26	reporte	pago	Problema con un cobro o transferencia	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
27	reporte	sugerencia	Sugerencia de mejora	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
28	notificacion	sistema	Aviso generado por la plataforma	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
29	notificacion	postulacion	Novedad sobre una postulacion	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
30	notificacion	mensaje	Mensaje recibido	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
31	notificacion	pago	Novedad sobre un pago	t	2026-11-30 12:46:48.528809	2026-11-30 12:46:48.528809
\.


--
-- Data for Name: turnos; Type: TABLE DATA; Schema: catalogo; Owner: -
--

COPY catalogo.turnos (id_turno, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	manana	Desde la manana hasta el mediodia	t	2026-11-30 12:46:48.515031	2026-11-30 12:46:48.515031
2	tarde	Desde el mediodia hasta la noche	t	2026-11-30 12:46:48.515031	2026-11-30 12:46:48.515031
3	noche	Horario nocturno	t	2026-11-30 12:46:48.515031	2026-11-30 12:46:48.515031
4	completo	Todo el dia	t	2026-11-30 12:46:48.515031	2026-11-30 12:46:48.515031
5	jornada	Jornada pactada sin franja fija	t	2026-11-30 12:46:48.515031	2026-11-30 12:46:48.515031
\.


--
-- Data for Name: credenciales; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.credenciales (id_credenciales, id_usuarios, password_hash, salt, doble_factor, token_reset, token_expira_en, ultimo_login, intentos_fallidos, bloqueado, activo, creado_en, actualizado_en) FROM stdin;
1	3	$2a$12$LpAIQM9ND0bxLqY0Cqd4r.WKE/o3wWFz5GvOy9151QtQGyg5DZB..	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:06:04.532018	2026-11-30 18:06:04.532018
2	1	$2a$12$ktgpDJt3uufYZpYV1G0Wc.aToxrlx4MiKOUGpvKB.F/g2bAwK3DnO	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:06:05.032008	2026-11-30 18:06:05.032008
3	2	$2a$12$Z2I2AQAqC/rtCqZmf5kSYuZqQ4OVfLMa4cnpQQFtgnI/zEWPR5um6	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:06:05.299445	2026-11-30 18:06:05.299445
4	4	$2a$12$CP/F4tcEr9B2LMCICTP9yeG/HZV7za2jwWuf2pDCL/xHtHGR0Bouy	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:17:41.80422	2026-11-30 18:17:41.80422
5	12	$2a$12$mx9j3oxd.USK76oqh6lSsu6sa/vwVKjY1pzxmU3vlxE3q0.yAsol.	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:00.302734	2026-11-30 18:57:00.302734
6	11	$2a$12$/oIbM6CjvTZjxJwvNWEsWODQ0JFWA0xwOodjyd.fEighFxyAaZyIy	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:00.533449	2026-11-30 18:57:00.533449
7	10	$2a$12$pQ051WhKWA3N.B/AJHE8WuZM8IgbGgrzA2MvI4hQv0vy7NjPG/Pum	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:00.873769	2026-11-30 18:57:00.873769
8	9	$2a$12$lRdxbC.uH6W8yST0cUbRduBV7186xNPSy0/8BIS8oordktuvCAYwK	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:01.17437	2026-11-30 18:57:01.17437
9	8	$2a$12$VozjF2R62Zux37mBLY4DseOiSr.kWqLK5gRp11GIqLCbJ8hbB7F4O	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:01.481536	2026-11-30 18:57:01.481536
10	7	$2a$12$SnXPgAtv0trBgVJIioROv..Fx.zUkBEH2Jok73NbRuGwAAqCGFx2q	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:01.712303	2026-11-30 18:57:01.712303
11	6	$2a$12$1oJdZ9EixAtPqmYbKvVWBuDKAxUuymtdRbwE3TArJSmufZxN5XsHy	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:02.00211	2026-11-30 18:57:02.00211
12	5	$2a$12$RIx65aQ7r6Qw71etLUjoWOzzE8WrN9nUCiS2fFC/1K5.oWCPCMDzS	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:02.274304	2026-11-30 18:57:02.274304
13	16	$2a$12$7lC7Tu8IRsMDjL.XqGy5KeZJFG2CHFg5zO99BevM.gOkny11uTK0G	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:02.491289	2026-11-30 18:57:02.491289
14	15	$2a$12$/irC9HWX4yYYyYQZ2JFZPeZuK2y5zVRprLHO.BrpxvtPtRZOQUb1q	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:02.708024	2026-11-30 18:57:02.708024
15	14	$2a$12$znocMrP2ThVFt6BXnKTn9OqH1AvXuooa.k7o7QGijFcxKfmNV3aDO	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:02.953263	2026-11-30 18:57:02.953263
16	13	$2a$12$cCidHY5.MMk83QLiT6oQ0eYBiiVPUHznzNKrY0LeotNzyUepz2F8.	\N	f	\N	\N	\N	0	f	t	2026-11-30 18:57:03.283984	2026-11-30 18:57:03.283984
\.


--
-- Data for Name: documentos_identidad; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.documentos_identidad (id_documentos_identidad, id_usuarios, id_tipo_documento, numero_documento, fecha_expedicion, lugar_expedicion, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: roles_usuarios; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.roles_usuarios (id_roles_usuarios, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	admin	Administrador de la plataforma	t	2026-11-30 12:46:48.533861	2026-11-30 12:46:48.533861
2	empleado	Persona que ofrece servicios	t	2026-11-30 12:46:48.533861	2026-11-30 12:46:48.533861
3	empleador	Persona que contrata servicios	t	2026-11-30 12:46:48.533861	2026-11-30 12:46:48.533861
\.


--
-- Data for Name: sesiones; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.sesiones (id_sesiones, id_usuarios, token, dispositivo, ip, activa, expira_en, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: tipo_documento; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.tipo_documento (id_tipo_documento, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: usuarios; Type: TABLE DATA; Schema: core; Owner: -
--

COPY core.usuarios (id_usuarios, nombre, apellido, correo, telefono, ciudad, fecha_nacimiento, id_genero, nacionalidad, foto_url, id_roles_usuarios, disponible, perfil_publico, activo, creado_en, actualizado_en) FROM stdin;
2	Carlos	Gómez	carlos@jobsy.co	3004445566	Yopal	1988-09-30	1	Colombiana	https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=300&fit=crop&crop=face	3	t	t	t	2026-11-30 12:46:48.538072	2026-11-30 12:46:48.538072
3	Valentina	Ospina	vale@jobsy.co	3007778899	Yopal	1992-01-25	2	Colombiana	https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 12:46:48.538072	2026-11-30 12:46:48.538072
4	Admin	Jobsy	admin@jobsy.co	3009999999	Yopal	1990-01-01	1	Colombiana	https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=300&h=300&fit=crop&crop=face	1	t	t	t	2026-11-30 13:17:33.352523	2026-11-30 13:17:33.352523
1	Laura	Martínez	laura@jobsy.co	3001112233	Yopal	1995-04-12	2	Colombiana	https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 12:46:48.538072	2026-11-30 18:36:47.982535
5	Andrea	Rincon	andrea.rincon@jobsy.co	3101234567	Yopal	1992-03-15	2	Colombiana	https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
6	Diana	Moreno	diana.moreno@jobsy.co	3112345678	Yopal	1988-07-22	2	Colombiana	https://images.unsplash.com/photo-1517841905240-472988babdf9?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
7	Yesenia	Parra	yesenia.parra@jobsy.co	3123456789	Yopal	1995-11-08	2	Colombiana	https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
8	Camilo	Vargas	camilo.vargas@jobsy.co	3134567890	Yopal	1990-01-30	1	Colombiano	https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
9	Luisa	Chaparro	luisa.chaparro@jobsy.co	3145678901	Yopal	1997-05-12	2	Colombiana	https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
10	Jhon	Bernal	jhon.bernal@jobsy.co	3156789012	Yopal	1985-09-25	1	Colombiano	https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
11	Natalia	Cardenas	natalia.cardenas@jobsy.co	3167890123	Yopal	1993-12-03	2	Colombiana	https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
12	Ferney	Agudelo	ferney.agudelo@jobsy.co	3178901234	Yopal	1987-06-18	1	Colombiano	https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=300&h=300&fit=crop&crop=face	2	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
13	Patricia	Salamanca	patricia.salamanca@jobsy.co	3189012345	Yopal	1978-04-10	2	Colombiana	https://images.unsplash.com/photo-1580489944761-15a19d654956?w=300&h=300&fit=crop&crop=face	3	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
14	Ricardo	Duarte	ricardo.duarte@jobsy.co	3190123456	Yopal	1975-08-20	1	Colombiano	https://images.unsplash.com/photo-1560250097-0b93528c311a?w=300&h=300&fit=crop&crop=face	3	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
15	Margarita	Torres	margarita.torres@jobsy.co	3201234567	Yopal	1980-02-14	2	Colombiana	https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=300&h=300&fit=crop&crop=face	3	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
16	Hernando	Pena	hernando.pena@jobsy.co	3212345678	Yopal	1972-10-05	1	Colombiano	https://images.unsplash.com/photo-1566492031773-4f4e44671857?w=300&h=300&fit=crop&crop=face	3	t	t	t	2026-11-30 13:55:00.114832	2026-11-30 13:55:00.114832
\.


--
-- Data for Name: certificaciones; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.certificaciones (id_certificaciones, id_perfiles_empleado, nombre, entidad_emisora, anio_emision, url_documento, id_estado, activo, creado_en, actualizado_en) FROM stdin;
1	1	Manipulación de alimentos	SENA	2022	\N	4	t	2026-11-30 12:46:48.581711	2026-11-30 12:46:48.581711
2	1	Primeros auxilios básicos	Cruz Roja	2023	\N	3	t	2026-11-30 12:46:48.581711	2026-11-30 12:46:48.581711
3	2	Limpieza y desinfección hogar	SENA	2021	\N	4	t	2026-11-30 12:46:48.581711	2026-11-30 12:46:48.581711
\.


--
-- Data for Name: contrataciones; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.contrataciones (id_contrataciones, id_empleador, id_empleado, id_ofertas, id_postulaciones, id_estado, direccion_servicio, fecha_inicio, hora_inicio, duracion_horas, id_modalidad, tarifa_acordada, total_estimado, descripcion_trabajo, nota_adicional, activo, creado_en, actualizado_en, finalizado_en) FROM stdin;
1	2	1	1	1	5	Cra 76 # 35-12 Apto 401, Laureles, Medellín	2025-05-07	07:30	4.0	1	20000.00	80000.00	\N	\N	t	2026-11-30 12:46:48.775854	2026-11-30 12:46:48.775854	\N
2	2	3	2	2	6	Cl 37 Sur # 43-60, El Trianón, Envigado	2025-04-20	08:00	6.0	3	18000.00	108000.00	\N	\N	t	2026-11-30 12:46:48.775854	2026-11-30 12:46:48.775854	\N
3	2	1	3	3	5	Cra 84 # 65-22, Robledo, Medellín	2025-05-20	07:00	8.0	2	187500.00	1500000.00	\N	\N	t	2026-11-30 12:46:48.775854	2026-11-30 12:46:48.775854	\N
\.


--
-- Data for Name: dias_trabajados; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.dias_trabajados (id_dias_trabajados, id_dia_semana, horas_trabajadas, activo, creado_en, actualizado_en) FROM stdin;
1	1	8	t	2026-11-30 12:46:48.566896	2026-11-30 12:46:48.566896
2	2	6	t	2026-11-30 12:46:48.566896	2026-11-30 12:46:48.566896
3	5	4	t	2026-11-30 12:46:48.566896	2026-11-30 12:46:48.566896
\.


--
-- Data for Name: disponibilidad_empleado; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.disponibilidad_empleado (id_disponibilidad_empleado, id_perfiles_empleado, id_dia_semana, id_turno, hora_inicio, hora_fin, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	1	07:00	12:00	t	2026-11-30 12:46:48.578437	2026-11-30 12:46:48.578437
2	1	3	1	07:00	12:00	t	2026-11-30 12:46:48.578437	2026-11-30 12:46:48.578437
3	2	2	2	13:00	18:00	t	2026-11-30 12:46:48.578437	2026-11-30 12:46:48.578437
\.


--
-- Data for Name: documentos_usuario; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.documentos_usuario (id_documentos_usuario, id_usuarios, id_tipo, url_archivo, id_estado, notas, activo, creado_en, actualizado_en, verificado_en) FROM stdin;
1	1	11	https://cdn.jobsy.co/docs/laura_antec.pdf	8	\N	t	2026-11-30 12:46:48.584344	2026-11-30 12:46:48.584344	\N
2	3	11	https://cdn.jobsy.co/docs/vale_antec.pdf	7	\N	t	2026-11-30 12:46:48.584344	2026-11-30 12:46:48.584344	\N
3	1	10	https://cdn.jobsy.co/docs/laura_foto.jpg	8	\N	t	2026-11-30 12:46:48.584344	2026-11-30 12:46:48.584344	\N
\.


--
-- Data for Name: especialidades; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.especialidades (id_especialidades, nombre, descripcion, icono, activa, creado_en, actualizado_en) FROM stdin;
1	Limpieza general	Aseo y limpieza de espacios del hogar	icon-spray	t	2026-11-30 12:46:48.555444	2026-11-30 12:46:48.555444
2	Cocina y alimentación	Preparación de alimentos y limpieza de cocina	icon-chef	t	2026-11-30 12:46:48.555444	2026-11-30 12:46:48.555444
3	Cuidado de niños	Acompañamiento y cuidado de menores de edad	icon-baby	t	2026-11-30 12:46:48.555444	2026-11-30 12:46:48.555444
4	Mascotas	Paseo y cuidado de mascotas	icon-paw	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
5	Zonas verdes	Cuidado de jardines y zonas verdes	icon-leaf	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
6	Bioseguridad	Desinfección y protocolos de bioseguridad	icon-shield	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
7	Cuidado de adultos	Acompañamiento de adultos mayores	icon-heart	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
8	Planchado	Planchado y organización de ropa	icon-shirt	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
9	Limpieza profunda	Limpieza a fondo de cocina, baños y zonas difíciles	icon-sparkles	t	2026-11-30 12:46:53.659717	2026-11-30 12:46:53.659717
\.


--
-- Data for Name: hojas_vida; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.hojas_vida (id_hojas_vida, id_usuarios, nombre, resumen, es_predeterminada, url_pdf, es_publica, progreso_pct, activo, creado_en, actualizado_en, educacion, habilidades) FROM stdin;
1	1	HV Principal Laura	Empleada con 2 años de experiencia en hogares bogotanos.	t	\N	t	85	t	2026-11-30 12:46:48.58739	2026-11-30 12:46:48.58739	\N	\N
2	3	HV Principal Valentina	Especialista en limpieza profunda y organización.	t	\N	t	90	t	2026-11-30 12:46:48.58739	2026-11-30 12:46:48.58739	\N	\N
3	1	HV Secundaria Laura	Perfil enfocado en cuidado de niños y cocina.	f	\N	f	60	t	2026-11-30 12:46:48.58739	2026-11-30 12:46:48.58739	\N	\N
\.


--
-- Data for Name: horarios_agendados; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.horarios_agendados (id_horarios_agendados, id_contrataciones, id_dia_semana, id_turno, hora_inicio, hora_fin, nota, activo, creado_en, actualizado_en) FROM stdin;
1	1	3	1	07:30	11:30	\N	t	2026-11-30 12:46:48.849059	2026-11-30 12:46:48.849059
2	2	1	4	08:00	14:00	\N	t	2026-11-30 12:46:48.849059	2026-11-30 12:46:48.849059
3	3	1	5	07:00	15:00	\N	t	2026-11-30 12:46:48.849059	2026-11-30 12:46:48.849059
\.


--
-- Data for Name: hv_experiencias; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.hv_experiencias (id_hv_experiencias, id_hojas_vida, id_tipo, descripcion, empresa, cargo, fecha_inicio, fecha_fin, activo, creado_en, actualizado_en) FROM stdin;
1	1	17	Aseo general y cocina en familia de 4 personas.	Familia Rodríguez	Empleada doméstica	2022-01-10	2023-06-30	f	2026-11-30 12:46:48.589541	2026-11-30 12:46:48.589541
2	2	17	Limpieza profunda y plancha semanal.	Familia Ospina	Empleada doméstica	2019-03-01	2022-12-31	f	2026-11-30 12:46:48.589541	2026-11-30 12:46:48.589541
3	1	17	Cuidado de dos niños en edad escolar.	Familia Torres	Niñera	2021-07-15	2022-01-05	f	2026-11-30 12:46:48.589541	2026-11-30 12:46:48.589541
\.


--
-- Data for Name: oferta_fotos; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.oferta_fotos (id_oferta_fotos, id_ofertas, url_foto, orden, es_principal, activo, creado_en, actualizado_en) FROM stdin;
2	1	/fotos/cocina.webp	2	f	t	2026-11-30 12:46:48.601148	2026-11-30 12:46:48.601148
1	1	https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=600&fit=crop	1	t	t	2026-11-30 12:46:48.601148	2026-11-30 12:46:48.601148
5	4	https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
9	8	https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
13	12	https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
15	14	https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
6	5	https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
4	3	https://images.unsplash.com/photo-1587654780291-39c9404d7dd0?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:08:01.262102	2026-11-30 13:08:01.262102
7	6	https://images.unsplash.com/photo-1587654780291-39c9404d7dd0?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
8	7	https://images.unsplash.com/photo-1558904541-efa843a96f01?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
16	15	https://images.unsplash.com/photo-1558904541-efa843a96f01?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
10	9	https://images.unsplash.com/photo-1556910103-1c02745aae4d?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
11	10	https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
12	11	https://images.unsplash.com/photo-1621905251189-08b45d6a269e?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
14	13	https://images.unsplash.com/photo-1489274495757-95c7c837b101?w=800&h=600&fit=crop	1	t	t	2026-11-30 13:56:02.224921	2026-11-30 13:56:02.224921
3	2	https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?w=800&h=600&fit=crop	1	t	t	2026-11-30 12:46:48.601148	2026-11-30 12:46:48.601148
\.


--
-- Data for Name: ofertas; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.ofertas (id_ofertas, id_empleador, id_dias_trabajados, titulo, descripcion, id_tipo_inmueble, id_tamano_inmueble, num_habitaciones, num_banos, barrio, direccion, ciudad, tarifa_hora, tarifa_jornada, horario_descripcion, id_modalidad_trabajo, insumos_cliente, vigilancia, id_tipo_mascota, condiciones_extra, id_estado, destacada, nueva, vistas, activo, creado_en, actualizado_en, expira_en) FROM stdin;
1	2	\N	Aseo apartamento Laureles	Necesito aseo general los miércoles, incluye cocina y baños.	2	2	3	2	Laureles	Cra 19 # 8-45, La Campina	Yopal	20000.00	\N	\N	1	t	f	13	\N	9	f	t	0	t	2026-11-30 12:46:48.592505	2026-11-30 12:46:48.592505	2026-12-30 12:46:48.592505
2	2	\N	Limpieza profunda casa Envigado	Limpieza profunda mensual en casa de dos pisos.	1	3	4	3	El Trianón	Cl 24 # 25-10, Balmoral	Yopal	18000.00	\N	\N	3	f	f	14	\N	9	f	t	0	t	2026-11-30 12:46:48.592505	2026-11-30 12:46:48.592505	2026-12-20 12:46:48.592505
3	2	\N	Asistente de hogar tiempo completo	Busco empleada de tiempo completo para hogar con dos niños.	1	2	3	2	Robledo	Cra 22 # 11-30, Villa Maria	Yopal	1500000.00	\N	\N	2	t	f	14	\N	9	f	t	0	t	2026-11-30 12:46:48.592505	2026-11-30 12:46:48.592505	2027-01-14 12:46:48.592505
4	2	\N	Aseo semanal apartamento Centro	Necesito persona para aseo general cada miercoles. Apartamento de dos habitaciones, incluye cocina y banos.	2	1	\N	\N	\N	Cl 10 # 20-15, El Centro	Yopal	18000.00	\N	\N	1	t	f	13	\N	9	f	t	45	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-03-01 00:00:00
5	13	\N	Empleada interna finca La Palmera	Buscamos empleada interna para finca ganadera. Incluye alimentacion y habitacion. Cocina para 4 personas y aseo de la casa.	1	3	\N	\N	\N	Km 5 via Morichal	Yopal	1800000.00	\N	\N	5	t	t	14	\N	9	t	t	120	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-06-01 00:00:00
6	13	\N	Ninera medio tiempo dos ninos	Se necesita ninera para dos ninos de 3 y 6 anos, lunes a viernes en las mananas mientras los padres trabajan.	1	2	\N	\N	\N	Cra 26 # 15-80, La Campina	Yopal	15000.00	\N	\N	1	t	f	13	\N	9	f	t	78	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-02-15 00:00:00
7	14	\N	Jardinero quincenal casa con piscina	Casa campestre con jardin grande, piscina y zona BBQ. Se necesita jardinero cada 15 dias para podas, fumigacion y limpieza de piscina.	1	3	\N	\N	\N	Condominio Palma Real, Km 2 via Aguazul	Yopal	30000.00	\N	\N	3	f	t	14	\N	9	t	t	95	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-04-01 00:00:00
8	14	\N	Aseo profundo oficina contable	Oficina de 80 m2 en segundo piso. Limpieza profunda los sabados: pisos, vidrios, banos, cocina, escritorios.	3	1	\N	\N	\N	Cl 9 # 18-22, El Centro	Yopal	20000.00	\N	\N	4	t	f	13	\N	9	f	t	33	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-02-28 00:00:00
9	15	\N	Cocinera almuerzos lunes a viernes	Familia de 5 personas. Preparar almuerzo casero y dejar cocina limpia. Preferiblemente con experiencia en comida llanera.	1	2	\N	\N	\N	Cra 21 # 7-55, Balmoral	Yopal	20000.00	\N	\N	6	t	f	15	\N	9	t	t	110	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-05-01 00:00:00
10	15	\N	Cuidado adulto mayor fin de semana	Acompanamiento a senora de 78 anos los sabados y domingos. Incluye medicamentos, alimentacion y compania.	2	2	\N	\N	\N	Cl 18 # 23-40, Los Heroes	Yopal	22000.00	\N	\N	4	f	f	13	\N	9	f	t	65	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-03-15 00:00:00
11	16	\N	Todero para mantenimiento mensual	Casa de dos pisos. Necesito todero una vez al mes para pintura, plomeria basica, cambio de chapas y arreglos menores.	1	3	\N	\N	\N	Cra 15 # 12-60, El Progreso	Yopal	35000.00	\N	\N	3	f	f	14	\N	9	f	t	28	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-04-15 00:00:00
12	16	\N	Empleada por dias tres veces a la semana	Aseo general de casa grande con 4 habitaciones, 3 banos. Lunes, miercoles y viernes de 7am a 1pm. Se paga puntual.	1	3	\N	\N	\N	Cl 25 # 28-10, Llano Lindo	Yopal	19000.00	\N	\N	6	t	t	16	\N	9	t	t	87	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-06-30 00:00:00
13	2	\N	Planchado y organizacion de ropa	Necesito persona para planchar y organizar ropa de familia de 4 personas, una vez por semana. Incluye closets y lenceria del hogar.	2	2	\N	\N	\N	Cra 19 # 8-45, La Campina	Yopal	16000.00	\N	\N	1	t	f	13	\N	9	f	t	22	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-03-01 00:00:00
14	13	\N	Limpieza post-obra apartamento nuevo	Apartamento recien terminado necesita limpieza profunda: retirar polvo de obra, lavar pisos, ventanas y banos. Trabajo de un dia.	2	2	\N	\N	\N	Conjunto Torres del Llano, Torre 3	Yopal	25000.00	\N	\N	1	f	f	13	\N	9	f	f	15	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-01-31 00:00:00
15	14	\N	Fumigacion y control de plagas jardin	Finca con jardines extensos necesita fumigacion trimestral. Preferiblemente persona con experiencia en control biologico.	1	3	\N	\N	\N	Finca El Porvenir, via Tilodiran	Yopal	35000.00	\N	\N	3	f	t	13	\N	9	f	t	40	t	2026-11-30 13:55:52.370562	2026-11-30 13:55:52.370562	2027-05-15 00:00:00
\.


--
-- Data for Name: perfiles_empleado; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.perfiles_empleado (id_perfiles_empleado, id_usuarios, bio, id_nivel_experiencia, anios_experiencia, tarifa_hora, tarifa_negociable, id_modalidad_trabajo, id_turno_preferido, distancia_max_km, barrio_zona, hv_visible, aparecer_busquedas, rating_promedio, total_resenas, total_trabajos, verificado, activo, creado_en, actualizado_en) FROM stdin;
1	1	Soy responsable, puntual y con experiencia en hogares.	2	2	18000.00	f	1	1	10	Chapinero	t	t	0.00	0	0	f	t	2026-11-30 12:46:48.568938	2026-11-30 12:46:48.568938
2	3	Experta en limpieza y organización de apartamentos.	3	5	22000.00	f	1	2	5	El Poblado	t	t	0.00	0	0	f	t	2026-11-30 12:46:48.568938	2026-11-30 12:46:48.568938
3	5	Responsable y detallista. Experiencia en casas de familia en Yopal y Aguazul.	3	4	20000.00	t	1	1	8	La Campina	t	t	4.70	15	23	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
4	6	Cocina llanera y del interior. Especialista en almuerzos para familias grandes.	3	6	22000.00	f	2	4	10	El Progreso	t	t	4.90	22	35	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
5	7	Joven y dinamica. Me encanta trabajar con ninos y mantener los espacios limpios.	2	2	17000.00	t	1	1	5	Balmoral	t	t	4.50	8	12	f	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
6	8	Todero y jardinero. Mantenimiento de fincas y casas con zonas verdes.	3	8	25000.00	t	3	1	15	La Esperanza	t	t	4.80	18	40	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
7	9	Dedicada y puntual. Experiencia en limpieza profunda y organizacion de closets.	2	3	18000.00	f	1	2	7	Villa Maria	t	t	4.60	11	17	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
8	10	Jardinero con experiencia en podas, fumigacion y zonas comunes.	3	10	28000.00	t	3	1	20	El Remanso	t	t	4.40	9	28	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
9	11	Especializada en cuidado de adultos mayores. Paciente y carinosa.	3	5	23000.00	f	2	4	6	Los Heroes	t	t	4.90	25	42	t	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
10	12	Todero con moto. Plomeria basica, pintura y mantenimiento general del hogar.	3	12	30000.00	t	3	1	25	El Centro	t	t	4.30	7	15	f	t	2026-11-30 13:55:16.925827	2026-11-30 13:55:16.925827
\.


--
-- Data for Name: postulacion_chips; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.postulacion_chips (id_postulacion_chips, id_postulaciones, texto, activo, creado_en, actualizado_en) FROM stdin;
1	1	Con referencias	t	2026-11-30 12:46:48.617673	2026-11-30 12:46:48.617673
2	1	Disponible inmediato	t	2026-11-30 12:46:48.617673	2026-11-30 12:46:48.617673
3	2	Productos propios	t	2026-11-30 12:46:48.617673	2026-11-30 12:46:48.617673
\.


--
-- Data for Name: postulaciones; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.postulaciones (id_postulaciones, id_ofertas, id_empleado, id_hojas_vida, id_estado, disponible_desde, id_modalidad_disp, id_turno_postulacion, nota_disponibilidad, id_forma_cobro, tarifa_min, tarifa_max, mensaje_empleador, acepta_terminos, activo, postulado_en, respondido_en, nota_rechazo, origen_postulacion, actualizado_en) FROM stdin;
1	1	1	1	14	2025-05-01	1	1	\N	19	18000.00	22000.00	Tengo experiencia en apartamentos similares, soy muy organizada.	t	t	2026-11-30 12:46:48.611097	\N	\N	\N	2026-11-30 12:46:48.611097
2	2	3	2	15	2025-05-10	3	4	\N	19	17000.00	20000.00	Especializada en limpieza profunda, traigo mis propios productos.	t	t	2026-11-30 12:46:48.611097	\N	\N	\N	2026-11-30 12:46:48.611097
3	3	1	3	14	2025-05-15	2	5	\N	19	1400000.00	1600000.00	Tengo experiencia cuidando niños y puedo empezar de inmediato.	t	t	2026-11-30 12:46:48.611097	\N	\N	\N	2026-11-30 12:46:48.611097
\.


--
-- Data for Name: resenas; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.resenas (id_resenas, id_postulaciones, id_reviewer, id_reviewed, calificacion, comentario, id_tipo, activo, creado_en, actualizado_en) FROM stdin;
1	1	2	1	4.8	Excelente trabajo, muy puntual y responsable.	22	t	2026-11-30 12:46:48.768845	2026-11-30 12:46:48.768845
2	2	2	3	4.5	Buen trabajo de limpieza, dejó todo muy ordenado.	22	t	2026-11-30 12:46:48.768845	2026-11-30 12:46:48.768845
3	1	1	2	5.0	El empleador fue muy amable y el espacio era cómodo.	23	t	2026-11-30 12:46:48.768845	2026-11-30 12:46:48.768845
\.


--
-- Data for Name: tamano_inmueble; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tamano_inmueble (id_tamano_inmueble, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	pequeno	Menos de 60 m² aproximadamente	t	2026-11-30 12:46:48.563877	2026-11-30 12:46:48.563877
2	mediano	Entre 60 m² y 120 m²	t	2026-11-30 12:46:48.563877	2026-11-30 12:46:48.563877
3	grande	Más de 120 m² o propiedades amplias	t	2026-11-30 12:46:48.563877	2026-11-30 12:46:48.563877
\.


--
-- Data for Name: tipo_inmueble; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tipo_inmueble (id_tipo_inmueble, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	casa	Casa unifamiliar independiente	t	2026-11-30 12:46:48.560148	2026-11-30 12:46:48.560148
2	apartamento	Unidad residencial en conjunto o edificio	t	2026-11-30 12:46:48.560148	2026-11-30 12:46:48.560148
3	oficina_local	Espacio de trabajo comercial o empresarial	t	2026-11-30 12:46:48.560148	2026-11-30 12:46:48.560148
\.


--
-- Data for Name: tr_contratacion_especialidades; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tr_contratacion_especialidades (id_tr_contratacion_especialidades, id_contrataciones, id_especialidades, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	t	2026-11-30 12:46:48.789607	2026-11-30 12:46:48.789607
2	2	1	t	2026-11-30 12:46:48.789607	2026-11-30 12:46:48.789607
3	3	2	t	2026-11-30 12:46:48.789607	2026-11-30 12:46:48.789607
\.


--
-- Data for Name: tr_oferta_servicios; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tr_oferta_servicios (id_tr_oferta_servicios, id_ofertas, id_especialidades, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	t	2026-11-30 12:46:48.596376	2026-11-30 12:46:48.596376
2	2	1	t	2026-11-30 12:46:48.596376	2026-11-30 12:46:48.596376
3	3	2	t	2026-11-30 12:46:48.596376	2026-11-30 12:46:48.596376
4	4	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
5	4	9	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
6	5	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
7	5	2	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
8	6	3	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
9	7	5	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
10	8	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
11	8	9	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
12	9	2	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
13	10	7	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
14	11	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
15	12	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
16	12	9	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
17	13	8	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
18	14	1	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
19	14	9	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
20	15	5	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
21	15	6	t	2026-11-30 13:56:02.260023	2026-11-30 13:56:02.260023
\.


--
-- Data for Name: tr_perfil_especialidades; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tr_perfil_especialidades (id_tr_perfil_especialidades, id_perfiles_empleado, id_especialidades, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	t	2026-11-30 12:46:48.5739	2026-11-30 12:46:48.5739
2	1	2	t	2026-11-30 12:46:48.5739	2026-11-30 12:46:48.5739
3	2	1	t	2026-11-30 12:46:48.5739	2026-11-30 12:46:48.5739
\.


--
-- Data for Name: tr_postulacion_dias; Type: TABLE DATA; Schema: empleo; Owner: -
--

COPY empleo.tr_postulacion_dias (id_tr_postulacion_dias, id_postulaciones, id_dia_semana, activo, creado_en, actualizado_en) FROM stdin;
1	1	3	t	2026-11-30 12:46:48.614673	2026-11-30 12:46:48.614673
2	2	1	t	2026-11-30 12:46:48.614673	2026-11-30 12:46:48.614673
3	3	1	t	2026-11-30 12:46:48.614673	2026-11-30 12:46:48.614673
\.


--
-- Data for Name: reporte_mensajes; Type: TABLE DATA; Schema: soporte; Owner: -
--

COPY soporte.reporte_mensajes (id_reporte_mensajes, id_reportes, id_remitente, mensaje, archivo_url, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	El problema ocurre desde ayer, lo probé en iOS y Android también.	\N	t	2026-11-30 12:46:48.894441	2026-11-30 12:46:48.894441
2	2	2	Adjunto captura del extracto bancario con el doble cargo.	\N	t	2026-11-30 12:46:48.894441	2026-11-30 12:46:48.894441
3	2	2	Ya hablé con mi banco y me confirmaron que salieron dos débitos.	\N	t	2026-11-30 12:46:48.894441	2026-11-30 12:46:48.894441
4	4	4	uy laurita		t	2026-11-30 18:18:54.104053	2026-11-30 18:18:54.104053
5	2	4	no moleste porfa, saludos cordiales		t	2026-11-30 18:19:50.671535	2026-11-30 18:19:50.671535
6	4	1	weeepaaa		t	2026-11-30 18:20:35.239534	2026-11-30 18:20:35.239534
7	4	1	como ess pspsspspsps		t	2026-11-30 18:20:39.430389	2026-11-30 18:20:39.430389
8	4	4	que ha sucedido?		t	2026-11-30 21:52:12.777924	2026-11-30 21:52:12.777924
\.


--
-- Data for Name: reportes; Type: TABLE DATA; Schema: soporte; Owner: -
--

COPY soporte.reportes (id_reportes, id_usuarios, id_tipo, descripcion, archivo_url, id_estado, activo, creado_en, actualizado_en) FROM stdin;
1	1	24	El botón de postulación no responde en móvil Chrome.	\N	16	t	2026-11-30 12:46:48.867689	2026-11-30 12:46:48.867689
2	2	26	Se me realizó un cobro duplicado por la suscripción Pro.	\N	17	t	2026-11-30 12:46:48.867689	2026-11-30 12:46:48.867689
3	3	25	Un usuario me envió mensajes ofensivos en el chat.	\N	16	t	2026-11-30 12:46:48.867689	2026-11-30 12:46:48.867689
4	1	26	no me carga\nla mala, para todos ustedes		17	t	2026-11-30 18:16:44.453382	2026-11-30 21:52:15.335088
\.


--
-- Data for Name: plan_features; Type: TABLE DATA; Schema: suscripciones; Owner: -
--

COPY suscripciones.plan_features (id_plan_features, id_planes, feature, incluida, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: planes; Type: TABLE DATA; Schema: suscripciones; Owner: -
--

COPY suscripciones.planes (id_planes, nombre, precio_mensual, precio_anual, descripcion, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: usuarios_suscripciones; Type: TABLE DATA; Schema: suscripciones; Owner: -
--

COPY suscripciones.usuarios_suscripciones (id_usuarios_suscripciones, id_usuarios, id_planes, id_modalidad_suscripcion, id_estado, inicio_en, fin_en, auto_renovar, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Data for Name: carritos; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.carritos (id_carritos, id_usuarios, id_estado, id_cupones, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	\N	t	2026-11-30 12:46:49.069635	2026-11-30 12:46:49.069635
2	2	1	1	t	2026-11-30 12:46:49.069635	2026-11-30 12:46:49.069635
3	3	2	\N	t	2026-11-30 12:46:49.069635	2026-11-30 12:46:49.069635
4	1	2	\N	f	2026-11-30 18:15:47.108157	2026-11-30 18:15:47.108157
5	4	1	\N	t	2026-11-30 18:18:00.713988	2026-11-30 18:18:00.713988
6	1	2	\N	f	2026-11-30 18:37:47.47587	2026-11-30 18:37:47.47587
\.


--
-- Data for Name: categorias_tienda; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.categorias_tienda (id_categorias_tienda, nombre, icono, activa, creado_en, actualizado_en) FROM stdin;
1	Limpieza del hogar	icon-broom	t	2026-11-30 12:46:48.964606	2026-11-30 12:46:48.964606
2	Equipos y herramientas	icon-wrench	t	2026-11-30 12:46:48.964606	2026-11-30 12:46:48.964606
3	Uniformes y ropa	icon-shirt	t	2026-11-30 12:46:48.964606	2026-11-30 12:46:48.964606
4	Jardinería		t	2026-11-30 18:19:31.111641	2026-11-30 18:19:31.111641
\.


--
-- Data for Name: cupones; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.cupones (id_cupones, codigo, descuento_pct, descuento_fijo, usos_maximos, usos_actuales, activo, expira_en, creado_en, actualizado_en) FROM stdin;
1	BIENVENIDO10	10	\N	500	0	t	2027-01-29 12:46:49.017792	2026-11-30 12:46:49.017792	2026-11-30 12:46:49.017792
2	VERANO20	20	\N	200	0	t	2026-12-30 12:46:49.017792	2026-11-30 12:46:49.017792	2026-11-30 12:46:49.017792
3	JOBSYPRO15	15	\N	100	0	t	2027-02-28 12:46:49.017792	2026-11-30 12:46:49.017792	2026-11-30 12:46:49.017792
\.


--
-- Data for Name: facturacion; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.facturacion (id_pedidos, id_usuarios, id_carritos, id_estado, subtotal, descuento_total, cupon_descuento, envio, total, factura_nombre, factura_doc, factura_correo, factura_telefono, factura_direccion, factura_ciudad, factura_dpto, activo, creado_en, actualizado_en, factura_barrio, factura_detalle, factura_notas) FROM stdin;
1	1	1	13	37800.00	0.00	0.00	0.00	37800.00	Laura Martínez	1020304050	laura.martinez@email.com	\N	\N	Bogotá	\N	t	2026-11-30 12:46:49.133109	2026-11-30 12:46:49.133109	\N	\N	\N
2	2	2	12	189000.00	18900.00	0.00	0.00	170100.00	Carlos Rincón	1098765432	carlos.rincon@email.com	\N	\N	Medellín	\N	t	2026-11-30 12:46:49.133109	2026-11-30 12:46:49.133109	\N	\N	\N
3	3	3	12	37500.00	0.00	0.00	0.00	37500.00	Valentina Gómez	1044556677	vgomez@email.com	\N	\N	Cali	\N	t	2026-11-30 12:46:49.133109	2026-11-30 12:46:49.133109	\N	\N	\N
4	1	4	13	37800.00	0.00	0.00	8000.00	45800.00	Laura Martínez	\N	\N	3001112233	carrera 7 # 4-67	Paz de Ariporo	\N	t	2026-11-30 18:15:47.13315	2026-11-30 18:15:47.13315	torres de san marcos	501	
5	1	6	12	189000.00	0.00	0.00	8000.00	197000.00	Laura Martínez	\N	\N	3001112233	carrera 7# 4-67 Paz de Ariporo	Paz de Ariporo	\N	t	2026-11-30 18:37:47.479431	2026-11-30 18:37:47.68106	torres de san marcos	501	
\.


--
-- Data for Name: metodo_pago; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.metodo_pago (id_metodo_pago, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	tarjeta	Tarjeta débito o crédito Visa / Mastercard	t	2026-11-30 12:46:48.921404	2026-11-30 12:46:48.921404
2	pse	Pago en línea PSE desde cuenta bancaria	t	2026-11-30 12:46:48.921404	2026-11-30 12:46:48.921404
3	nequi	Pago desde billetera digital Nequi	t	2026-11-30 12:46:48.921404	2026-11-30 12:46:48.921404
4	daviplata	Pago desde billetera digital Daviplata	t	2026-11-30 12:46:48.921404	2026-11-30 12:46:48.921404
5	saldo_jobsy	Pago descontado del saldo disponible en la plataforma	t	2026-11-30 12:46:48.921404	2026-11-30 12:46:48.921404
\.


--
-- Data for Name: metodos_pago_guardados; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.metodos_pago_guardados (id_metodos_pago_guardados, id_usuarios, id_metodo_pago, alias, numero_cuenta, id_tipo_cuenta, es_principal, activo, creado_en, actualizado_en) FROM stdin;
1	1	3	Mi Nequi	3101234567	8	t	t	2026-11-30 12:46:49.709632	2026-11-30 12:46:49.709632
2	2	4	Daviplata Carlos	3209876543	8	t	t	2026-11-30 12:46:49.709632	2026-11-30 12:46:49.709632
3	3	3	Nequi Valentina	3156784321	8	t	t	2026-11-30 12:46:49.709632	2026-11-30 12:46:49.709632
\.


--
-- Data for Name: pagos; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.pagos (id_pagos, id_pedidos, id_contrataciones, id_usuarios, id_metodo_pago, id_tipo_pago, id_estado, id_tipo_cuenta, monto, referencia_ext, banco, titular_tarjeta, ultimos4, activo, creado_en, actualizado_en) FROM stdin;
1	1	\N	1	3	5	11	\N	37800.00	\N	\N	\N	\N	t	2026-11-30 12:46:49.217522	2026-11-30 12:46:49.217522
2	2	\N	2	3	5	10	\N	170100.00	\N	\N	\N	\N	t	2026-11-30 12:46:49.217522	2026-11-30 12:46:49.217522
3	3	\N	3	1	5	10	\N	37500.00	\N	\N	\N	\N	t	2026-11-30 12:46:49.217522	2026-11-30 12:46:49.217522
4	4	\N	1	2	5	11	\N	45800.00	SIM-PSE-PED-4-1796062547	Nequi			t	2026-11-30 18:15:47.384375	2026-11-30 18:15:47.384375
5	5	\N	1	4	5	10	\N	197000.00	SIM-DAVIPLATA-PED-5-1796063867				t	2026-11-30 18:37:47.646109	2026-11-30 18:37:47.646109
\.


--
-- Data for Name: pedido_items; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.pedido_items (id_pedido_items, id_pedidos, id_productos, cantidad, precio_unitario, subtotal, activo, creado_en, actualizado_en) FROM stdin;
1	1	1	2	18900.00	37800.00	t	2026-11-30 12:46:49.193261	2026-11-30 12:46:49.193261
2	2	2	1	189000.00	189000.00	t	2026-11-30 12:46:49.193261	2026-11-30 12:46:49.193261
3	3	3	3	12500.00	37500.00	t	2026-11-30 12:46:49.193261	2026-11-30 12:46:49.193261
4	4	1	2	18900.00	37800.00	t	2026-11-30 18:15:47.167079	2026-11-30 18:15:47.167079
5	5	2	1	189000.00	189000.00	t	2026-11-30 18:37:47.482442	2026-11-30 18:37:47.482442
\.


--
-- Data for Name: productos; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.productos (id_productos, id_categorias_tienda, nombre, descripcion, id_tipo, precio, precio_original, descuento_pct, stock, imagen_url, es_nuevo, destacado, envio_gratis, rating_promedio, total_resenas, activo, creado_en, actualizado_en) FROM stdin;
4	1	Limpiador multiusos lavanda 1L	Limpiador biodegradable con aroma a lavanda. Ideal para pisos, mesones y superficies de cocina.	1	14900.00	\N	0	200	https://images.unsplash.com/photo-1563453392212-326f5e854473?w=400&h=400&fit=crop	f	f	f	4.30	12	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
5	1	Escoba profesional cerda suave	Escoba con cerda sintetica suave y mango ergonomico de aluminio. Perfecta para pisos delicados.	1	32900.00	38000.00	13	85	https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=400&h=400&fit=crop	f	t	f	4.60	28	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
6	1	Trapero microfibra giratorio	Sistema de trapero giratorio con balde escurridor. La microfibra atrapa polvo y suciedad sin regar.	1	54900.00	64900.00	15	60	https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?w=400&h=400&fit=crop	t	t	t	4.80	45	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
7	1	Desinfectante concentrado 500ml	Elimina el 99.9%% de bacterias y virus. Rinde hasta 10 litros diluido. Aroma pino fresco.	1	11500.00	\N	0	320	https://images.unsplash.com/photo-1583947215259-38e31be8751f?w=400&h=400&fit=crop	f	f	f	4.10	8	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
8	1	Limpiavidrios con atomizador 750ml	Formula anti-rayas para ventanas, espejos y superficies de vidrio. Secado rapido sin marcas.	1	9800.00	\N	0	150	https://images.unsplash.com/photo-1556228578-0d85b1a4d571?w=400&h=400&fit=crop	f	f	f	4.00	5	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
10	2	Hidrolavadora a presion 1500 PSI	Hidrolavadora electrica para fachadas, pisos y vehiculos. Incluye lanza y manguera de 5m.	2	285000.00	\N	0	25	https://images.unsplash.com/photo-1621274147744-cfb5694bb233?w=400&h=400&fit=crop	t	t	t	4.50	15	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
1	1	Desengrasante multiusos 1L	Limpiador potente para cocinas y superficies grasosas.	1	18900.00	22000.00	14	158	https://images.unsplash.com/photo-1563453392212-326f5e854473?w=400&h=400&fit=crop	f	t	f	0.00	0	t	2026-11-30 12:46:48.991603	2026-11-30 18:19:14.562105
11	2	Escalera aluminio 6 pasos plegable	Escalera liviana de aluminio con gomas antideslizantes. Soporta hasta 120 kg.	2	149000.00	\N	0	41	https://images.unsplash.com/photo-1504148455328-c376907d081c?w=400&h=400&fit=crop	f	f	t	4.40	11	t	2026-11-30 13:56:42.944242	2026-11-30 21:41:34.674592
9	2	Aspiradora portatil Jobsy Pro	Aspiradora compacta de 1200W con filtro HEPA. Incluye 3 boquillas y cable de 5 metros.	2	189000.00	219000.00	14	45	https://images.unsplash.com/photo-1558317374-067fb5f30001?w=400&h=400&fit=crop	f	t	t	4.70	34	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
12	1	Guantes de nitrilo caja x100	Guantes desechables talla M. Sin polvo ni latex. Ideales para limpieza y manipulacion de quimicos.	3	29900.00	34900.00	14	180	https://images.unsplash.com/photo-1584820927498-cfe5211fd8bf?w=400&h=400&fit=crop	f	f	f	4.20	19	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
13	1	Tapabocas reutilizable x5 unidades	Tapabocas de tela con filtro intercambiable. Lavables y comodos para jornadas largas.	3	18500.00	\N	0	250	https://images.unsplash.com/photo-1584634731339-252c581abfc5?w=400&h=400&fit=crop	f	f	f	3.90	7	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
14	3	Delantal profesional con bolsillos	Delantal de tela resistente con 3 bolsillos y tiras ajustables. Color azul marino.	4	24900.00	\N	0	120	https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400&h=400&fit=crop	t	f	f	4.50	22	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
16	4	Kit herramientas de jardin x5 piezas	Pala, rastrillo, tijeras de poda, trasplantador y guantes. Mangos de madera ergonomicos.	2	67900.00	79000.00	14	45	https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400&h=400&fit=crop	t	t	f	4.70	31	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
15	3	Botas de caucho antideslizantes	Botas impermeables para trabajo en exteriores. Suela con agarre reforzado. Tallas 36 a 44.	4	45000.00	52000.00	13	70	https://images.unsplash.com/photo-1615397349754-cfa2066a298e?w=400&h=400&fit=crop	f	t	f	4.60	16	t	2026-11-30 13:56:42.944242	2026-11-30 13:56:42.944242
3	1	Kit guantes de nitrilo x3 pares	Guantes desechables resistentes para limpieza profunda.	3	12500.00	\N	0	198	https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400&h=400&fit=crop	f	f	f	0.00	0	t	2026-11-30 12:46:48.991603	2026-11-30 18:18:28.041426
2	2	Aspiradora portátil Jobsy Pro	Aspiradora inalámbrica liviana, ideal para escaleras y sofás.	2	189000.00	210000.00	10	56	https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=400&h=400&fit=crop	t	t	f	0.00	0	t	2026-11-30 12:46:48.991603	2026-11-30 18:37:47.489993
17	4	Manguera extensible 15m con pistola	Manguera expandible que se contrae sola. Incluye pistola de 7 funciones y adaptadores.	2	39900.00	\N	0	354	https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=400&h=400&fit=crop	f	f	f	4.30	13	t	2026-11-30 13:56:42.944242	2026-11-30 21:58:18.801965
\.


--
-- Data for Name: saldo_jobsy; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.saldo_jobsy (id_saldo_jobsy, id_usuarios, saldo_disponible, total_ganado, total_retirado, proximo_pago, activo, creado_en, actualizado_en) FROM stdin;
1	1	80000.00	160000.00	80000.00	2025-06-01	t	2026-11-30 12:46:49.300608	2026-11-30 12:46:49.300608
2	3	108000.00	216000.00	108000.00	2025-06-01	t	2026-11-30 12:46:49.300608	2026-11-30 12:46:49.300608
3	2	0.00	0.00	0.00	\N	t	2026-11-30 12:46:49.300608	2026-11-30 12:46:49.300608
\.


--
-- Data for Name: tipo_transaccion; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.tipo_transaccion (id_tipo_transaccion, nombre, descripcion, activo, creado_en, actualizado_en) FROM stdin;
1	ingreso	Entrada de dinero a la cuenta del usuario	t	2026-11-30 12:46:48.945841	2026-11-30 12:46:48.945841
2	egreso	Salida de dinero de la cuenta del usuario	t	2026-11-30 12:46:48.945841	2026-11-30 12:46:48.945841
3	reembolso	Devolución de fondos al usuario por cancelación	t	2026-11-30 12:46:48.945841	2026-11-30 12:46:48.945841
\.


--
-- Data for Name: tr_carrito_items; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.tr_carrito_items (id_tr_carrito_items, id_carritos, id_productos, cantidad, precio_unitario, seleccionado, activo, creado_en, actualizado_en) FROM stdin;
2	2	2	1	189000.00	t	t	2026-11-30 12:46:49.103193	2026-11-30 12:46:49.103193
3	3	3	3	12500.00	t	t	2026-11-30 12:46:49.103193	2026-11-30 12:46:49.103193
1	1	1	2	18900.00	f	f	2026-11-30 12:46:49.103193	2026-11-30 18:15:47.442065
4	1	2	1	189000.00	f	f	2026-11-30 18:37:06.288205	2026-11-30 18:37:47.714779
5	1	17	4	39900.00	t	t	2026-11-30 21:59:34.05323	2026-11-30 22:00:35.901611
6	1	13	7	18500.00	t	t	2026-11-30 22:00:42.968465	2026-11-30 22:00:46.7617
\.


--
-- Data for Name: transacciones; Type: TABLE DATA; Schema: tienda; Owner: -
--

COPY tienda.transacciones (id_transacciones, id_usuarios, id_pagos, id_tipo_transaccion, monto, descripcion, referencia, activo, creado_en, actualizado_en) FROM stdin;
1	2	2	1	170100.00	Compra tienda - Aspiradora Jobsy Pro	\N	t	2026-11-30 12:46:49.269737	2026-11-30 12:46:49.269737
2	3	3	1	37500.00	Compra tienda - Kit guantes nitrilo x3	\N	t	2026-11-30 12:46:49.269737	2026-11-30 12:46:49.269737
3	1	1	2	37800.00	Pago pendiente - Desengrasante multiusos	\N	t	2026-11-30 12:46:49.269737	2026-11-30 12:46:49.269737
4	1	5	2	197000.00	Pago PED-5	TRX-dn8ri65vyewo	t	2026-11-30 18:37:47.664032	2026-11-30 18:37:47.664032
\.


--
-- Data for Name: configuraciones; Type: TABLE DATA; Schema: usuarios; Owner: -
--

COPY usuarios.configuraciones (id_configuraciones, id_usuarios, perfil_publico, mostrar_correo, mostrar_telefono, hv_visible, aparecer_busquedas, mostrar_ubicacion, doble_factor, notif_correo, notif_plataforma, notif_nuevas_ofertas, notif_actualizaciones, notif_mensajes, notif_postulaciones, activo, creado_en, actualizado_en) FROM stdin;
1	1	t	f	f	t	t	f	f	f	t	t	t	t	t	t	2026-11-30 18:38:16.466133	2026-11-30 18:38:16.466133
\.


--
-- Data for Name: notificaciones; Type: TABLE DATA; Schema: usuarios; Owner: -
--

COPY usuarios.notificaciones (id_notificaciones, id_usuarios, id_tipo, titulo, cuerpo, leida, url_destino, activo, creado_en, actualizado_en) FROM stdin;
\.


--
-- Name: dias_semana_id_dia_semana_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.dias_semana_id_dia_semana_seq', 8, false);


--
-- Name: estados_id_estado_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.estados_id_estado_seq', 18, false);


--
-- Name: generos_id_genero_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.generos_id_genero_seq', 4, false);


--
-- Name: modalidades_suscripcion_id_modalidad_suscripcion_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.modalidades_suscripcion_id_modalidad_suscripcion_seq', 3, false);


--
-- Name: modalidades_trabajo_id_modalidad_trabajo_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.modalidades_trabajo_id_modalidad_trabajo_seq', 7, false);


--
-- Name: niveles_experiencia_id_nivel_experiencia_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.niveles_experiencia_id_nivel_experiencia_seq', 4, false);


--
-- Name: tipos_id_tipo_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.tipos_id_tipo_seq', 32, false);


--
-- Name: turnos_id_turno_seq; Type: SEQUENCE SET; Schema: catalogo; Owner: -
--

SELECT pg_catalog.setval('catalogo.turnos_id_turno_seq', 6, false);


--
-- Name: credenciales_id_credenciales_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.credenciales_id_credenciales_seq', 16, true);


--
-- Name: documentos_identidad_id_documentos_identidad_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.documentos_identidad_id_documentos_identidad_seq', 1, false);


--
-- Name: roles_usuarios_id_roles_usuarios_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.roles_usuarios_id_roles_usuarios_seq', 4, false);


--
-- Name: sesiones_id_sesiones_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.sesiones_id_sesiones_seq', 1, false);


--
-- Name: tipo_documento_id_tipo_documento_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.tipo_documento_id_tipo_documento_seq', 1, false);


--
-- Name: usuarios_id_usuarios_seq; Type: SEQUENCE SET; Schema: core; Owner: -
--

SELECT pg_catalog.setval('core.usuarios_id_usuarios_seq', 16, true);


--
-- Name: certificaciones_id_certificaciones_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.certificaciones_id_certificaciones_seq', 4, false);


--
-- Name: contrataciones_id_contrataciones_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.contrataciones_id_contrataciones_seq', 4, false);


--
-- Name: dias_trabajados_id_dias_trabajados_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.dias_trabajados_id_dias_trabajados_seq', 4, false);


--
-- Name: disponibilidad_empleado_id_disponibilidad_empleado_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.disponibilidad_empleado_id_disponibilidad_empleado_seq', 4, false);


--
-- Name: documentos_usuario_id_documentos_usuario_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.documentos_usuario_id_documentos_usuario_seq', 4, false);


--
-- Name: especialidades_id_especialidades_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.especialidades_id_especialidades_seq', 9, true);


--
-- Name: hojas_vida_id_hojas_vida_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.hojas_vida_id_hojas_vida_seq', 4, false);


--
-- Name: horarios_agendados_id_horarios_agendados_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.horarios_agendados_id_horarios_agendados_seq', 4, false);


--
-- Name: hv_experiencias_id_hv_experiencias_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.hv_experiencias_id_hv_experiencias_seq', 4, false);


--
-- Name: oferta_fotos_id_oferta_fotos_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.oferta_fotos_id_oferta_fotos_seq', 16, true);


--
-- Name: ofertas_id_ofertas_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.ofertas_id_ofertas_seq', 15, true);


--
-- Name: perfiles_empleado_id_perfiles_empleado_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.perfiles_empleado_id_perfiles_empleado_seq', 10, true);


--
-- Name: postulacion_chips_id_postulacion_chips_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.postulacion_chips_id_postulacion_chips_seq', 4, false);


--
-- Name: postulaciones_id_postulaciones_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.postulaciones_id_postulaciones_seq', 4, false);


--
-- Name: resenas_id_resenas_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.resenas_id_resenas_seq', 4, false);


--
-- Name: tamano_inmueble_id_tamano_inmueble_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tamano_inmueble_id_tamano_inmueble_seq', 4, false);


--
-- Name: tipo_inmueble_id_tipo_inmueble_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tipo_inmueble_id_tipo_inmueble_seq', 4, false);


--
-- Name: tr_contratacion_especialidade_id_tr_contratacion_especialid_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tr_contratacion_especialidade_id_tr_contratacion_especialid_seq', 4, false);


--
-- Name: tr_oferta_servicios_id_tr_oferta_servicios_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tr_oferta_servicios_id_tr_oferta_servicios_seq', 21, true);


--
-- Name: tr_perfil_especialidades_id_tr_perfil_especialidades_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tr_perfil_especialidades_id_tr_perfil_especialidades_seq', 4, false);


--
-- Name: tr_postulacion_dias_id_tr_postulacion_dias_seq; Type: SEQUENCE SET; Schema: empleo; Owner: -
--

SELECT pg_catalog.setval('empleo.tr_postulacion_dias_id_tr_postulacion_dias_seq', 4, false);


--
-- Name: reporte_mensajes_id_reporte_mensajes_seq; Type: SEQUENCE SET; Schema: soporte; Owner: -
--

SELECT pg_catalog.setval('soporte.reporte_mensajes_id_reporte_mensajes_seq', 8, true);


--
-- Name: reportes_id_reportes_seq; Type: SEQUENCE SET; Schema: soporte; Owner: -
--

SELECT pg_catalog.setval('soporte.reportes_id_reportes_seq', 4, true);


--
-- Name: plan_features_id_plan_features_seq; Type: SEQUENCE SET; Schema: suscripciones; Owner: -
--

SELECT pg_catalog.setval('suscripciones.plan_features_id_plan_features_seq', 1, false);


--
-- Name: planes_id_planes_seq; Type: SEQUENCE SET; Schema: suscripciones; Owner: -
--

SELECT pg_catalog.setval('suscripciones.planes_id_planes_seq', 1, false);


--
-- Name: usuarios_suscripciones_id_usuarios_suscripciones_seq; Type: SEQUENCE SET; Schema: suscripciones; Owner: -
--

SELECT pg_catalog.setval('suscripciones.usuarios_suscripciones_id_usuarios_suscripciones_seq', 1, false);


--
-- Name: carritos_id_carritos_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.carritos_id_carritos_seq', 6, true);


--
-- Name: categorias_tienda_id_categorias_tienda_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.categorias_tienda_id_categorias_tienda_seq', 4, true);


--
-- Name: cupones_id_cupones_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.cupones_id_cupones_seq', 4, false);


--
-- Name: facturacion_id_pedidos_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.facturacion_id_pedidos_seq', 5, true);


--
-- Name: metodo_pago_id_metodo_pago_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.metodo_pago_id_metodo_pago_seq', 6, false);


--
-- Name: metodos_pago_guardados_id_metodos_pago_guardados_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.metodos_pago_guardados_id_metodos_pago_guardados_seq', 4, false);


--
-- Name: pagos_id_pagos_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.pagos_id_pagos_seq', 5, true);


--
-- Name: pedido_items_id_pedido_items_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.pedido_items_id_pedido_items_seq', 5, true);


--
-- Name: productos_id_productos_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.productos_id_productos_seq', 17, true);


--
-- Name: saldo_jobsy_id_saldo_jobsy_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.saldo_jobsy_id_saldo_jobsy_seq', 4, false);


--
-- Name: tipo_transaccion_id_tipo_transaccion_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.tipo_transaccion_id_tipo_transaccion_seq', 4, false);


--
-- Name: tr_carrito_items_id_tr_carrito_items_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.tr_carrito_items_id_tr_carrito_items_seq', 6, true);


--
-- Name: transacciones_id_transacciones_seq; Type: SEQUENCE SET; Schema: tienda; Owner: -
--

SELECT pg_catalog.setval('tienda.transacciones_id_transacciones_seq', 4, true);


--
-- Name: configuraciones_id_configuraciones_seq; Type: SEQUENCE SET; Schema: usuarios; Owner: -
--

SELECT pg_catalog.setval('usuarios.configuraciones_id_configuraciones_seq', 1, true);


--
-- Name: notificaciones_id_notificaciones_seq; Type: SEQUENCE SET; Schema: usuarios; Owner: -
--

SELECT pg_catalog.setval('usuarios.notificaciones_id_notificaciones_seq', 1, false);


--
-- Name: dias_semana dias_semana_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.dias_semana
    ADD CONSTRAINT dias_semana_nombre_key UNIQUE (nombre);


--
-- Name: dias_semana dias_semana_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.dias_semana
    ADD CONSTRAINT dias_semana_pkey PRIMARY KEY (id_dia_semana);


--
-- Name: estados estados_contexto_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.estados
    ADD CONSTRAINT estados_contexto_nombre_key UNIQUE (contexto, nombre);


--
-- Name: estados estados_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.estados
    ADD CONSTRAINT estados_pkey PRIMARY KEY (id_estado);


--
-- Name: generos generos_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.generos
    ADD CONSTRAINT generos_nombre_key UNIQUE (nombre);


--
-- Name: generos generos_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.generos
    ADD CONSTRAINT generos_pkey PRIMARY KEY (id_genero);


--
-- Name: modalidades_suscripcion modalidades_suscripcion_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_suscripcion
    ADD CONSTRAINT modalidades_suscripcion_nombre_key UNIQUE (nombre);


--
-- Name: modalidades_suscripcion modalidades_suscripcion_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_suscripcion
    ADD CONSTRAINT modalidades_suscripcion_pkey PRIMARY KEY (id_modalidad_suscripcion);


--
-- Name: modalidades_trabajo modalidades_trabajo_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_trabajo
    ADD CONSTRAINT modalidades_trabajo_nombre_key UNIQUE (nombre);


--
-- Name: modalidades_trabajo modalidades_trabajo_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.modalidades_trabajo
    ADD CONSTRAINT modalidades_trabajo_pkey PRIMARY KEY (id_modalidad_trabajo);


--
-- Name: niveles_experiencia niveles_experiencia_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.niveles_experiencia
    ADD CONSTRAINT niveles_experiencia_nombre_key UNIQUE (nombre);


--
-- Name: niveles_experiencia niveles_experiencia_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.niveles_experiencia
    ADD CONSTRAINT niveles_experiencia_pkey PRIMARY KEY (id_nivel_experiencia);


--
-- Name: tipos tipos_contexto_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.tipos
    ADD CONSTRAINT tipos_contexto_nombre_key UNIQUE (contexto, nombre);


--
-- Name: tipos tipos_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.tipos
    ADD CONSTRAINT tipos_pkey PRIMARY KEY (id_tipo);


--
-- Name: turnos turnos_nombre_key; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.turnos
    ADD CONSTRAINT turnos_nombre_key UNIQUE (nombre);


--
-- Name: turnos turnos_pkey; Type: CONSTRAINT; Schema: catalogo; Owner: -
--

ALTER TABLE ONLY catalogo.turnos
    ADD CONSTRAINT turnos_pkey PRIMARY KEY (id_turno);


--
-- Name: credenciales credenciales_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.credenciales
    ADD CONSTRAINT credenciales_pkey PRIMARY KEY (id_credenciales);


--
-- Name: documentos_identidad documentos_identidad_id_usuarios_id_tipo_documento_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad
    ADD CONSTRAINT documentos_identidad_id_usuarios_id_tipo_documento_key UNIQUE (id_usuarios, id_tipo_documento);


--
-- Name: documentos_identidad documentos_identidad_numero_documento_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad
    ADD CONSTRAINT documentos_identidad_numero_documento_key UNIQUE (numero_documento);


--
-- Name: documentos_identidad documentos_identidad_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad
    ADD CONSTRAINT documentos_identidad_pkey PRIMARY KEY (id_documentos_identidad);


--
-- Name: roles_usuarios roles_usuarios_nombre_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.roles_usuarios
    ADD CONSTRAINT roles_usuarios_nombre_key UNIQUE (nombre);


--
-- Name: roles_usuarios roles_usuarios_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.roles_usuarios
    ADD CONSTRAINT roles_usuarios_pkey PRIMARY KEY (id_roles_usuarios);


--
-- Name: sesiones sesiones_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sesiones
    ADD CONSTRAINT sesiones_pkey PRIMARY KEY (id_sesiones);


--
-- Name: sesiones sesiones_token_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sesiones
    ADD CONSTRAINT sesiones_token_key UNIQUE (token);


--
-- Name: tipo_documento tipo_documento_nombre_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.tipo_documento
    ADD CONSTRAINT tipo_documento_nombre_key UNIQUE (nombre);


--
-- Name: tipo_documento tipo_documento_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.tipo_documento
    ADD CONSTRAINT tipo_documento_pkey PRIMARY KEY (id_tipo_documento);


--
-- Name: usuarios usuarios_correo_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.usuarios
    ADD CONSTRAINT usuarios_correo_key UNIQUE (correo);


--
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id_usuarios);


--
-- Name: certificaciones certificaciones_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.certificaciones
    ADD CONSTRAINT certificaciones_pkey PRIMARY KEY (id_certificaciones);


--
-- Name: contrataciones contrataciones_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT contrataciones_pkey PRIMARY KEY (id_contrataciones);


--
-- Name: dias_trabajados dias_trabajados_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.dias_trabajados
    ADD CONSTRAINT dias_trabajados_pkey PRIMARY KEY (id_dias_trabajados);


--
-- Name: disponibilidad_empleado disponibilidad_empleado_id_perfiles_empleado_id_dia_semana__key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado
    ADD CONSTRAINT disponibilidad_empleado_id_perfiles_empleado_id_dia_semana__key UNIQUE (id_perfiles_empleado, id_dia_semana, id_turno);


--
-- Name: disponibilidad_empleado disponibilidad_empleado_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado
    ADD CONSTRAINT disponibilidad_empleado_pkey PRIMARY KEY (id_disponibilidad_empleado);


--
-- Name: documentos_usuario documentos_usuario_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.documentos_usuario
    ADD CONSTRAINT documentos_usuario_pkey PRIMARY KEY (id_documentos_usuario);


--
-- Name: especialidades especialidades_nombre_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.especialidades
    ADD CONSTRAINT especialidades_nombre_key UNIQUE (nombre);


--
-- Name: especialidades especialidades_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.especialidades
    ADD CONSTRAINT especialidades_pkey PRIMARY KEY (id_especialidades);


--
-- Name: hojas_vida hojas_vida_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hojas_vida
    ADD CONSTRAINT hojas_vida_pkey PRIMARY KEY (id_hojas_vida);


--
-- Name: horarios_agendados horarios_agendados_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.horarios_agendados
    ADD CONSTRAINT horarios_agendados_pkey PRIMARY KEY (id_horarios_agendados);


--
-- Name: hv_experiencias hv_experiencias_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hv_experiencias
    ADD CONSTRAINT hv_experiencias_pkey PRIMARY KEY (id_hv_experiencias);


--
-- Name: oferta_fotos oferta_fotos_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.oferta_fotos
    ADD CONSTRAINT oferta_fotos_pkey PRIMARY KEY (id_oferta_fotos);


--
-- Name: ofertas ofertas_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT ofertas_pkey PRIMARY KEY (id_ofertas);


--
-- Name: perfiles_empleado perfiles_empleado_id_usuarios_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT perfiles_empleado_id_usuarios_key UNIQUE (id_usuarios);


--
-- Name: perfiles_empleado perfiles_empleado_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT perfiles_empleado_pkey PRIMARY KEY (id_perfiles_empleado);


--
-- Name: postulacion_chips postulacion_chips_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulacion_chips
    ADD CONSTRAINT postulacion_chips_pkey PRIMARY KEY (id_postulacion_chips);


--
-- Name: postulaciones postulaciones_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT postulaciones_pkey PRIMARY KEY (id_postulaciones);


--
-- Name: resenas resenas_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas
    ADD CONSTRAINT resenas_pkey PRIMARY KEY (id_resenas);


--
-- Name: tamano_inmueble tamano_inmueble_nombre_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tamano_inmueble
    ADD CONSTRAINT tamano_inmueble_nombre_key UNIQUE (nombre);


--
-- Name: tamano_inmueble tamano_inmueble_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tamano_inmueble
    ADD CONSTRAINT tamano_inmueble_pkey PRIMARY KEY (id_tamano_inmueble);


--
-- Name: tipo_inmueble tipo_inmueble_nombre_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tipo_inmueble
    ADD CONSTRAINT tipo_inmueble_nombre_key UNIQUE (nombre);


--
-- Name: tipo_inmueble tipo_inmueble_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tipo_inmueble
    ADD CONSTRAINT tipo_inmueble_pkey PRIMARY KEY (id_tipo_inmueble);


--
-- Name: tr_contratacion_especialidades tr_contratacion_especialidade_id_contrataciones_id_especial_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_contratacion_especialidades
    ADD CONSTRAINT tr_contratacion_especialidade_id_contrataciones_id_especial_key UNIQUE (id_contrataciones, id_especialidades);


--
-- Name: tr_contratacion_especialidades tr_contratacion_especialidades_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_contratacion_especialidades
    ADD CONSTRAINT tr_contratacion_especialidades_pkey PRIMARY KEY (id_tr_contratacion_especialidades);


--
-- Name: tr_oferta_servicios tr_oferta_servicios_id_ofertas_id_especialidades_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_oferta_servicios
    ADD CONSTRAINT tr_oferta_servicios_id_ofertas_id_especialidades_key UNIQUE (id_ofertas, id_especialidades);


--
-- Name: tr_oferta_servicios tr_oferta_servicios_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_oferta_servicios
    ADD CONSTRAINT tr_oferta_servicios_pkey PRIMARY KEY (id_tr_oferta_servicios);


--
-- Name: tr_perfil_especialidades tr_perfil_especialidades_id_perfiles_empleado_id_especialid_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_perfil_especialidades
    ADD CONSTRAINT tr_perfil_especialidades_id_perfiles_empleado_id_especialid_key UNIQUE (id_perfiles_empleado, id_especialidades);


--
-- Name: tr_perfil_especialidades tr_perfil_especialidades_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_perfil_especialidades
    ADD CONSTRAINT tr_perfil_especialidades_pkey PRIMARY KEY (id_tr_perfil_especialidades);


--
-- Name: tr_postulacion_dias tr_postulacion_dias_id_postulaciones_id_dia_semana_key; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_postulacion_dias
    ADD CONSTRAINT tr_postulacion_dias_id_postulaciones_id_dia_semana_key UNIQUE (id_postulaciones, id_dia_semana);


--
-- Name: tr_postulacion_dias tr_postulacion_dias_pkey; Type: CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_postulacion_dias
    ADD CONSTRAINT tr_postulacion_dias_pkey PRIMARY KEY (id_tr_postulacion_dias);


--
-- Name: reporte_mensajes reporte_mensajes_pkey; Type: CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reporte_mensajes
    ADD CONSTRAINT reporte_mensajes_pkey PRIMARY KEY (id_reporte_mensajes);


--
-- Name: reportes reportes_pkey; Type: CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reportes
    ADD CONSTRAINT reportes_pkey PRIMARY KEY (id_reportes);


--
-- Name: plan_features plan_features_pkey; Type: CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.plan_features
    ADD CONSTRAINT plan_features_pkey PRIMARY KEY (id_plan_features);


--
-- Name: planes planes_nombre_key; Type: CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.planes
    ADD CONSTRAINT planes_nombre_key UNIQUE (nombre);


--
-- Name: planes planes_pkey; Type: CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.planes
    ADD CONSTRAINT planes_pkey PRIMARY KEY (id_planes);


--
-- Name: usuarios_suscripciones usuarios_suscripciones_pkey; Type: CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones
    ADD CONSTRAINT usuarios_suscripciones_pkey PRIMARY KEY (id_usuarios_suscripciones);


--
-- Name: carritos carritos_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.carritos
    ADD CONSTRAINT carritos_pkey PRIMARY KEY (id_carritos);


--
-- Name: categorias_tienda categorias_tienda_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.categorias_tienda
    ADD CONSTRAINT categorias_tienda_pkey PRIMARY KEY (id_categorias_tienda);


--
-- Name: cupones cupones_codigo_key; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.cupones
    ADD CONSTRAINT cupones_codigo_key UNIQUE (codigo);


--
-- Name: cupones cupones_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.cupones
    ADD CONSTRAINT cupones_pkey PRIMARY KEY (id_cupones);


--
-- Name: facturacion facturacion_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.facturacion
    ADD CONSTRAINT facturacion_pkey PRIMARY KEY (id_pedidos);


--
-- Name: metodo_pago metodo_pago_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodo_pago
    ADD CONSTRAINT metodo_pago_pkey PRIMARY KEY (id_metodo_pago);


--
-- Name: metodos_pago_guardados metodos_pago_guardados_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodos_pago_guardados
    ADD CONSTRAINT metodos_pago_guardados_pkey PRIMARY KEY (id_metodos_pago_guardados);


--
-- Name: pagos pagos_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT pagos_pkey PRIMARY KEY (id_pagos);


--
-- Name: pedido_items pedido_items_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pedido_items
    ADD CONSTRAINT pedido_items_pkey PRIMARY KEY (id_pedido_items);


--
-- Name: productos productos_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.productos
    ADD CONSTRAINT productos_pkey PRIMARY KEY (id_productos);


--
-- Name: saldo_jobsy saldo_jobsy_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.saldo_jobsy
    ADD CONSTRAINT saldo_jobsy_pkey PRIMARY KEY (id_saldo_jobsy);


--
-- Name: tipo_transaccion tipo_transaccion_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tipo_transaccion
    ADD CONSTRAINT tipo_transaccion_pkey PRIMARY KEY (id_tipo_transaccion);


--
-- Name: tr_carrito_items tr_carrito_items_id_carritos_id_productos_key; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tr_carrito_items
    ADD CONSTRAINT tr_carrito_items_id_carritos_id_productos_key UNIQUE (id_carritos, id_productos);


--
-- Name: tr_carrito_items tr_carrito_items_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tr_carrito_items
    ADD CONSTRAINT tr_carrito_items_pkey PRIMARY KEY (id_tr_carrito_items);


--
-- Name: transacciones transacciones_pkey; Type: CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.transacciones
    ADD CONSTRAINT transacciones_pkey PRIMARY KEY (id_transacciones);


--
-- Name: configuraciones configuraciones_pkey; Type: CONSTRAINT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.configuraciones
    ADD CONSTRAINT configuraciones_pkey PRIMARY KEY (id_configuraciones);


--
-- Name: notificaciones notificaciones_pkey; Type: CONSTRAINT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.notificaciones
    ADD CONSTRAINT notificaciones_pkey PRIMARY KEY (id_notificaciones);


--
-- Name: ix_docid_tipo; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_docid_tipo ON core.documentos_identidad USING btree (id_tipo_documento);


--
-- Name: ix_docid_usuario; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_docid_usuario ON core.documentos_identidad USING btree (id_usuarios);


--
-- Name: ix_sesiones_expira; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_sesiones_expira ON core.sesiones USING btree (expira_en) WHERE activa;


--
-- Name: ix_sesiones_usuario; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_sesiones_usuario ON core.sesiones USING btree (id_usuarios);


--
-- Name: ix_usuarios_correo; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_usuarios_correo ON core.usuarios USING btree (correo);


--
-- Name: ix_usuarios_genero; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_usuarios_genero ON core.usuarios USING btree (id_genero);


--
-- Name: ix_usuarios_rol; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX ix_usuarios_rol ON core.usuarios USING btree (id_roles_usuarios);


--
-- Name: ux_credenciales_usuario; Type: INDEX; Schema: core; Owner: -
--

CREATE UNIQUE INDEX ux_credenciales_usuario ON core.credenciales USING btree (id_usuarios);


--
-- Name: ix_carrito_items_carrito; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_carrito_items_carrito ON tienda.tr_carrito_items USING btree (id_carritos);


--
-- Name: ix_carritos_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_carritos_usuario ON tienda.carritos USING btree (id_usuarios);


--
-- Name: ix_facturacion_estado; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_facturacion_estado ON tienda.facturacion USING btree (id_estado);


--
-- Name: ix_facturacion_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_facturacion_usuario ON tienda.facturacion USING btree (id_usuarios);


--
-- Name: ix_mpg_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_mpg_usuario ON tienda.metodos_pago_guardados USING btree (id_usuarios);


--
-- Name: ix_pagos_contratacion; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_pagos_contratacion ON tienda.pagos USING btree (id_contrataciones);


--
-- Name: ix_pagos_pedido; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_pagos_pedido ON tienda.pagos USING btree (id_pedidos);


--
-- Name: ix_pagos_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_pagos_usuario ON tienda.pagos USING btree (id_usuarios);


--
-- Name: ix_pedido_items_pedido; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_pedido_items_pedido ON tienda.pedido_items USING btree (id_pedidos);


--
-- Name: ix_productos_activo; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_productos_activo ON tienda.productos USING btree (activo) WHERE activo;


--
-- Name: ix_productos_categoria; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_productos_categoria ON tienda.productos USING btree (id_categorias_tienda);


--
-- Name: ix_transacciones_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE INDEX ix_transacciones_usuario ON tienda.transacciones USING btree (id_usuarios);


--
-- Name: ux_mpg_principal; Type: INDEX; Schema: tienda; Owner: -
--

CREATE UNIQUE INDEX ux_mpg_principal ON tienda.metodos_pago_guardados USING btree (id_usuarios) WHERE (es_principal AND activo);


--
-- Name: ux_saldo_usuario; Type: INDEX; Schema: tienda; Owner: -
--

CREATE UNIQUE INDEX ux_saldo_usuario ON tienda.saldo_jobsy USING btree (id_usuarios);


--
-- Name: ix_notificaciones_usuario; Type: INDEX; Schema: usuarios; Owner: -
--

CREATE INDEX ix_notificaciones_usuario ON usuarios.notificaciones USING btree (id_usuarios);


--
-- Name: ux_configuraciones_usuario; Type: INDEX; Schema: usuarios; Owner: -
--

CREATE UNIQUE INDEX ux_configuraciones_usuario ON usuarios.configuraciones USING btree (id_usuarios);


--
-- Name: credenciales fk_cred_usuarios; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.credenciales
    ADD CONSTRAINT fk_cred_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: documentos_identidad fk_docid_tipo; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad
    ADD CONSTRAINT fk_docid_tipo FOREIGN KEY (id_tipo_documento) REFERENCES core.tipo_documento(id_tipo_documento);


--
-- Name: documentos_identidad fk_docid_usuarios; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.documentos_identidad
    ADD CONSTRAINT fk_docid_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: sesiones fk_ses_usuarios; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sesiones
    ADD CONSTRAINT fk_ses_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: usuarios fk_usuarios_genero; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.usuarios
    ADD CONSTRAINT fk_usuarios_genero FOREIGN KEY (id_genero) REFERENCES catalogo.generos(id_genero);


--
-- Name: usuarios fk_usuarios_roles; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.usuarios
    ADD CONSTRAINT fk_usuarios_roles FOREIGN KEY (id_roles_usuarios) REFERENCES core.roles_usuarios(id_roles_usuarios);


--
-- Name: certificaciones fk_cert_estado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.certificaciones
    ADD CONSTRAINT fk_cert_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: certificaciones fk_cert_perfil; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.certificaciones
    ADD CONSTRAINT fk_cert_perfil FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado);


--
-- Name: postulacion_chips fk_chips_post; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulacion_chips
    ADD CONSTRAINT fk_chips_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones);


--
-- Name: contrataciones fk_cont_empleado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_empleado FOREIGN KEY (id_empleado) REFERENCES core.usuarios(id_usuarios);


--
-- Name: contrataciones fk_cont_empleador; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_empleador FOREIGN KEY (id_empleador) REFERENCES core.usuarios(id_usuarios);


--
-- Name: tr_contratacion_especialidades fk_cont_esp_cont; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_contratacion_especialidades
    ADD CONSTRAINT fk_cont_esp_cont FOREIGN KEY (id_contrataciones) REFERENCES empleo.contrataciones(id_contrataciones);


--
-- Name: tr_contratacion_especialidades fk_cont_esp_esp; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_contratacion_especialidades
    ADD CONSTRAINT fk_cont_esp_esp FOREIGN KEY (id_especialidades) REFERENCES empleo.especialidades(id_especialidades);


--
-- Name: contrataciones fk_cont_estado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: contrataciones fk_cont_modalidad; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_modalidad FOREIGN KEY (id_modalidad) REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo);


--
-- Name: contrataciones fk_cont_oferta; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_oferta FOREIGN KEY (id_ofertas) REFERENCES empleo.ofertas(id_ofertas);


--
-- Name: contrataciones fk_cont_post; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.contrataciones
    ADD CONSTRAINT fk_cont_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones);


--
-- Name: dias_trabajados fk_dias_trab_dia; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.dias_trabajados
    ADD CONSTRAINT fk_dias_trab_dia FOREIGN KEY (id_dia_semana) REFERENCES catalogo.dias_semana(id_dia_semana);


--
-- Name: disponibilidad_empleado fk_disp_dia; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado
    ADD CONSTRAINT fk_disp_dia FOREIGN KEY (id_dia_semana) REFERENCES catalogo.dias_semana(id_dia_semana);


--
-- Name: disponibilidad_empleado fk_disp_perfil; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado
    ADD CONSTRAINT fk_disp_perfil FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado);


--
-- Name: disponibilidad_empleado fk_disp_turno; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.disponibilidad_empleado
    ADD CONSTRAINT fk_disp_turno FOREIGN KEY (id_turno) REFERENCES catalogo.turnos(id_turno);


--
-- Name: documentos_usuario fk_docu_estado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.documentos_usuario
    ADD CONSTRAINT fk_docu_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: documentos_usuario fk_docu_tipo; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.documentos_usuario
    ADD CONSTRAINT fk_docu_tipo FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: documentos_usuario fk_docu_usuarios; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.documentos_usuario
    ADD CONSTRAINT fk_docu_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: horarios_agendados fk_horarios_cont; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.horarios_agendados
    ADD CONSTRAINT fk_horarios_cont FOREIGN KEY (id_contrataciones) REFERENCES empleo.contrataciones(id_contrataciones);


--
-- Name: horarios_agendados fk_horarios_dia; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.horarios_agendados
    ADD CONSTRAINT fk_horarios_dia FOREIGN KEY (id_dia_semana) REFERENCES catalogo.dias_semana(id_dia_semana);


--
-- Name: horarios_agendados fk_horarios_turno; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.horarios_agendados
    ADD CONSTRAINT fk_horarios_turno FOREIGN KEY (id_turno) REFERENCES catalogo.turnos(id_turno);


--
-- Name: hv_experiencias fk_hv_exp_hv; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hv_experiencias
    ADD CONSTRAINT fk_hv_exp_hv FOREIGN KEY (id_hojas_vida) REFERENCES empleo.hojas_vida(id_hojas_vida);


--
-- Name: hv_experiencias fk_hv_exp_tipo; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hv_experiencias
    ADD CONSTRAINT fk_hv_exp_tipo FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: hojas_vida fk_hv_usuarios; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.hojas_vida
    ADD CONSTRAINT fk_hv_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: oferta_fotos fk_oferta_fotos_oferta; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.oferta_fotos
    ADD CONSTRAINT fk_oferta_fotos_oferta FOREIGN KEY (id_ofertas) REFERENCES empleo.ofertas(id_ofertas);


--
-- Name: tr_oferta_servicios fk_oferta_srv_esp; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_oferta_servicios
    ADD CONSTRAINT fk_oferta_srv_esp FOREIGN KEY (id_especialidades) REFERENCES empleo.especialidades(id_especialidades);


--
-- Name: tr_oferta_servicios fk_oferta_srv_oferta; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_oferta_servicios
    ADD CONSTRAINT fk_oferta_srv_oferta FOREIGN KEY (id_ofertas) REFERENCES empleo.ofertas(id_ofertas);


--
-- Name: ofertas fk_ofertas_dias; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_dias FOREIGN KEY (id_dias_trabajados) REFERENCES empleo.dias_trabajados(id_dias_trabajados);


--
-- Name: ofertas fk_ofertas_empleador; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_empleador FOREIGN KEY (id_empleador) REFERENCES core.usuarios(id_usuarios);


--
-- Name: ofertas fk_ofertas_estado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: ofertas fk_ofertas_mascota; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_mascota FOREIGN KEY (id_tipo_mascota) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: ofertas fk_ofertas_modalidad; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_modalidad FOREIGN KEY (id_modalidad_trabajo) REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo);


--
-- Name: ofertas fk_ofertas_tamano; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_tamano FOREIGN KEY (id_tamano_inmueble) REFERENCES empleo.tamano_inmueble(id_tamano_inmueble);


--
-- Name: ofertas fk_ofertas_tipo_inm; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.ofertas
    ADD CONSTRAINT fk_ofertas_tipo_inm FOREIGN KEY (id_tipo_inmueble) REFERENCES empleo.tipo_inmueble(id_tipo_inmueble);


--
-- Name: tr_perfil_especialidades fk_perfil_esp_esp; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_perfil_especialidades
    ADD CONSTRAINT fk_perfil_esp_esp FOREIGN KEY (id_especialidades) REFERENCES empleo.especialidades(id_especialidades);


--
-- Name: tr_perfil_especialidades fk_perfil_esp_perfil; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_perfil_especialidades
    ADD CONSTRAINT fk_perfil_esp_perfil FOREIGN KEY (id_perfiles_empleado) REFERENCES empleo.perfiles_empleado(id_perfiles_empleado);


--
-- Name: perfiles_empleado fk_perfil_modalidad; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT fk_perfil_modalidad FOREIGN KEY (id_modalidad_trabajo) REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo);


--
-- Name: perfiles_empleado fk_perfil_nivel; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT fk_perfil_nivel FOREIGN KEY (id_nivel_experiencia) REFERENCES catalogo.niveles_experiencia(id_nivel_experiencia);


--
-- Name: perfiles_empleado fk_perfil_turno; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT fk_perfil_turno FOREIGN KEY (id_turno_preferido) REFERENCES catalogo.turnos(id_turno);


--
-- Name: perfiles_empleado fk_perfil_usuarios; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.perfiles_empleado
    ADD CONSTRAINT fk_perfil_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: tr_postulacion_dias fk_post_dias_dia; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_postulacion_dias
    ADD CONSTRAINT fk_post_dias_dia FOREIGN KEY (id_dia_semana) REFERENCES catalogo.dias_semana(id_dia_semana);


--
-- Name: tr_postulacion_dias fk_post_dias_post; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.tr_postulacion_dias
    ADD CONSTRAINT fk_post_dias_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones);


--
-- Name: postulaciones fk_post_empleado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_empleado FOREIGN KEY (id_empleado) REFERENCES core.usuarios(id_usuarios);


--
-- Name: postulaciones fk_post_estado; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: postulaciones fk_post_forma_cobro; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_forma_cobro FOREIGN KEY (id_forma_cobro) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: postulaciones fk_post_hv; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_hv FOREIGN KEY (id_hojas_vida) REFERENCES empleo.hojas_vida(id_hojas_vida);


--
-- Name: postulaciones fk_post_modalidad; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_modalidad FOREIGN KEY (id_modalidad_disp) REFERENCES catalogo.modalidades_trabajo(id_modalidad_trabajo);


--
-- Name: postulaciones fk_post_oferta; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_oferta FOREIGN KEY (id_ofertas) REFERENCES empleo.ofertas(id_ofertas);


--
-- Name: postulaciones fk_post_turno; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.postulaciones
    ADD CONSTRAINT fk_post_turno FOREIGN KEY (id_turno_postulacion) REFERENCES catalogo.turnos(id_turno);


--
-- Name: resenas fk_resenas_post; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas
    ADD CONSTRAINT fk_resenas_post FOREIGN KEY (id_postulaciones) REFERENCES empleo.postulaciones(id_postulaciones);


--
-- Name: resenas fk_resenas_reviewed; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas
    ADD CONSTRAINT fk_resenas_reviewed FOREIGN KEY (id_reviewed) REFERENCES core.usuarios(id_usuarios);


--
-- Name: resenas fk_resenas_reviewer; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas
    ADD CONSTRAINT fk_resenas_reviewer FOREIGN KEY (id_reviewer) REFERENCES core.usuarios(id_usuarios);


--
-- Name: resenas fk_resenas_tipo; Type: FK CONSTRAINT; Schema: empleo; Owner: -
--

ALTER TABLE ONLY empleo.resenas
    ADD CONSTRAINT fk_resenas_tipo FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: reportes fk_rep_estado; Type: FK CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reportes
    ADD CONSTRAINT fk_rep_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: reportes fk_rep_tipo; Type: FK CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reportes
    ADD CONSTRAINT fk_rep_tipo FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: reportes fk_rep_usuarios; Type: FK CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reportes
    ADD CONSTRAINT fk_rep_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: reporte_mensajes fk_rm_remitente; Type: FK CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reporte_mensajes
    ADD CONSTRAINT fk_rm_remitente FOREIGN KEY (id_remitente) REFERENCES core.usuarios(id_usuarios);


--
-- Name: reporte_mensajes fk_rm_reportes; Type: FK CONSTRAINT; Schema: soporte; Owner: -
--

ALTER TABLE ONLY soporte.reporte_mensajes
    ADD CONSTRAINT fk_rm_reportes FOREIGN KEY (id_reportes) REFERENCES soporte.reportes(id_reportes);


--
-- Name: plan_features fk_pf_planes; Type: FK CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.plan_features
    ADD CONSTRAINT fk_pf_planes FOREIGN KEY (id_planes) REFERENCES suscripciones.planes(id_planes);


--
-- Name: usuarios_suscripciones fk_us_estado; Type: FK CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones
    ADD CONSTRAINT fk_us_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: usuarios_suscripciones fk_us_modalidad; Type: FK CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones
    ADD CONSTRAINT fk_us_modalidad FOREIGN KEY (id_modalidad_suscripcion) REFERENCES catalogo.modalidades_suscripcion(id_modalidad_suscripcion);


--
-- Name: usuarios_suscripciones fk_us_planes; Type: FK CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones
    ADD CONSTRAINT fk_us_planes FOREIGN KEY (id_planes) REFERENCES suscripciones.planes(id_planes);


--
-- Name: usuarios_suscripciones fk_us_usuarios; Type: FK CONSTRAINT; Schema: suscripciones; Owner: -
--

ALTER TABLE ONLY suscripciones.usuarios_suscripciones
    ADD CONSTRAINT fk_us_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: tr_carrito_items fk_carrito_items_carrito; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tr_carrito_items
    ADD CONSTRAINT fk_carrito_items_carrito FOREIGN KEY (id_carritos) REFERENCES tienda.carritos(id_carritos);


--
-- Name: tr_carrito_items fk_carrito_items_producto; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.tr_carrito_items
    ADD CONSTRAINT fk_carrito_items_producto FOREIGN KEY (id_productos) REFERENCES tienda.productos(id_productos);


--
-- Name: carritos fk_carritos_cupon; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.carritos
    ADD CONSTRAINT fk_carritos_cupon FOREIGN KEY (id_cupones) REFERENCES tienda.cupones(id_cupones);


--
-- Name: carritos fk_carritos_estado; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.carritos
    ADD CONSTRAINT fk_carritos_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: carritos fk_carritos_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.carritos
    ADD CONSTRAINT fk_carritos_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: facturacion fk_facturacion_carrito; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.facturacion
    ADD CONSTRAINT fk_facturacion_carrito FOREIGN KEY (id_carritos) REFERENCES tienda.carritos(id_carritos);


--
-- Name: facturacion fk_facturacion_estado; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.facturacion
    ADD CONSTRAINT fk_facturacion_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: facturacion fk_facturacion_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.facturacion
    ADD CONSTRAINT fk_facturacion_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: metodos_pago_guardados fk_mpg_metodo; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodos_pago_guardados
    ADD CONSTRAINT fk_mpg_metodo FOREIGN KEY (id_metodo_pago) REFERENCES tienda.metodo_pago(id_metodo_pago);


--
-- Name: metodos_pago_guardados fk_mpg_tipo_cta; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodos_pago_guardados
    ADD CONSTRAINT fk_mpg_tipo_cta FOREIGN KEY (id_tipo_cuenta) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: metodos_pago_guardados fk_mpg_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.metodos_pago_guardados
    ADD CONSTRAINT fk_mpg_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: pagos fk_pagos_estado; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_estado FOREIGN KEY (id_estado) REFERENCES catalogo.estados(id_estado);


--
-- Name: pagos fk_pagos_metodo; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_metodo FOREIGN KEY (id_metodo_pago) REFERENCES tienda.metodo_pago(id_metodo_pago);


--
-- Name: pagos fk_pagos_pedido; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_pedido FOREIGN KEY (id_pedidos) REFERENCES tienda.facturacion(id_pedidos);


--
-- Name: pagos fk_pagos_tipo; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_tipo FOREIGN KEY (id_tipo_pago) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: pagos fk_pagos_tipo_cta; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_tipo_cta FOREIGN KEY (id_tipo_cuenta) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: pagos fk_pagos_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pagos
    ADD CONSTRAINT fk_pagos_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: pedido_items fk_pedido_items_pedido; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pedido_items
    ADD CONSTRAINT fk_pedido_items_pedido FOREIGN KEY (id_pedidos) REFERENCES tienda.facturacion(id_pedidos);


--
-- Name: pedido_items fk_pedido_items_producto; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.pedido_items
    ADD CONSTRAINT fk_pedido_items_producto FOREIGN KEY (id_productos) REFERENCES tienda.productos(id_productos);


--
-- Name: productos fk_productos_categoria; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.productos
    ADD CONSTRAINT fk_productos_categoria FOREIGN KEY (id_categorias_tienda) REFERENCES tienda.categorias_tienda(id_categorias_tienda);


--
-- Name: productos fk_productos_tipo; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.productos
    ADD CONSTRAINT fk_productos_tipo FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: saldo_jobsy fk_saldo_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.saldo_jobsy
    ADD CONSTRAINT fk_saldo_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: transacciones fk_trans_pagos; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.transacciones
    ADD CONSTRAINT fk_trans_pagos FOREIGN KEY (id_pagos) REFERENCES tienda.pagos(id_pagos);


--
-- Name: transacciones fk_trans_tipo; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.transacciones
    ADD CONSTRAINT fk_trans_tipo FOREIGN KEY (id_tipo_transaccion) REFERENCES tienda.tipo_transaccion(id_tipo_transaccion);


--
-- Name: transacciones fk_trans_usuarios; Type: FK CONSTRAINT; Schema: tienda; Owner: -
--

ALTER TABLE ONLY tienda.transacciones
    ADD CONSTRAINT fk_trans_usuarios FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: configuraciones configuraciones_id_usuarios_fkey; Type: FK CONSTRAINT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.configuraciones
    ADD CONSTRAINT configuraciones_id_usuarios_fkey FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- Name: notificaciones notificaciones_id_tipo_fkey; Type: FK CONSTRAINT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.notificaciones
    ADD CONSTRAINT notificaciones_id_tipo_fkey FOREIGN KEY (id_tipo) REFERENCES catalogo.tipos(id_tipo);


--
-- Name: notificaciones notificaciones_id_usuarios_fkey; Type: FK CONSTRAINT; Schema: usuarios; Owner: -
--

ALTER TABLE ONLY usuarios.notificaciones
    ADD CONSTRAINT notificaciones_id_usuarios_fkey FOREIGN KEY (id_usuarios) REFERENCES core.usuarios(id_usuarios);


--
-- PostgreSQL database dump complete
--

\unrestrict venmY9Ub2Rqj2gnPfa3Z1VEZgZxLVUhhQgfmoU1jisINDyAooixTml9LmDgwSnK

