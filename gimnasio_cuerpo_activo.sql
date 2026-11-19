--
-- PostgreSQL database dump
--

\restrict Y5VAIPbHiX5rvykieHH3G2rjYIc18ior0eCtf7w0TmVi0dOwObh4e5gkSazlzP2

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-19 17:22:45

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
-- TOC entry 871 (class 1247 OID 16576)
-- Name: nombre_planes; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.nombre_planes AS ENUM (
    'mensual',
    'trimestral',
    'anual'
);


ALTER TYPE public.nombre_planes OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 229 (class 1259 OID 16635)
-- Name: clases_grupales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clases_grupales (
    id_clase_grupal integer NOT NULL,
    nombre character varying(30) NOT NULL,
    dia_semana character varying(10) NOT NULL,
    hora time without time zone NOT NULL,
    cupo smallint NOT NULL,
    entrenador_id integer NOT NULL,
    estado character varying(10) DEFAULT 'activa'::character varying NOT NULL,
    CONSTRAINT clases_grupales_cupo_check CHECK ((cupo > 0)),
    CONSTRAINT clases_grupales_estado_check CHECK (((estado)::text = ANY ((ARRAY['activa'::character varying, 'suspendida'::character varying])::text[])))
);


ALTER TABLE public.clases_grupales OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16634)
-- Name: clases_grupales_id_clase_grupal_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clases_grupales_id_clase_grupal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clases_grupales_id_clase_grupal_seq OWNER TO postgres;

--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 228
-- Name: clases_grupales_id_clase_grupal_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clases_grupales_id_clase_grupal_seq OWNED BY public.clases_grupales.id_clase_grupal;


--
-- TOC entry 227 (class 1259 OID 16622)
-- Name: entrenadores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entrenadores (
    id_entrenador integer NOT NULL,
    nombre character varying(30) NOT NULL,
    especialidad character varying(30) NOT NULL,
    correo character varying(50) NOT NULL
);


ALTER TABLE public.entrenadores OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16621)
-- Name: entrenadores_id_entrenador_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.entrenadores_id_entrenador_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.entrenadores_id_entrenador_seq OWNER TO postgres;

--
-- TOC entry 5007 (class 0 OID 0)
-- Dependencies: 226
-- Name: entrenadores_id_entrenador_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.entrenadores_id_entrenador_seq OWNED BY public.entrenadores.id_entrenador;


--
-- TOC entry 221 (class 1259 OID 16554)
-- Name: fichas_medicas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fichas_medicas (
    id_ficha_medica integer NOT NULL,
    peso numeric(5,2) NOT NULL,
    estatura integer NOT NULL,
    lesiones text,
    socio_documento character varying(10) NOT NULL,
    CONSTRAINT fichas_medicas_estatura_check CHECK (((estatura > 0) AND (estatura < 250))),
    CONSTRAINT fichas_medicas_peso_check CHECK ((peso > (0)::numeric))
);


ALTER TABLE public.fichas_medicas OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16553)
-- Name: fichas_medicas_id_ficha_medica_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fichas_medicas_id_ficha_medica_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fichas_medicas_id_ficha_medica_seq OWNER TO postgres;

--
-- TOC entry 5008 (class 0 OID 0)
-- Dependencies: 220
-- Name: fichas_medicas_id_ficha_medica_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fichas_medicas_id_ficha_medica_seq OWNED BY public.fichas_medicas.id_ficha_medica;


--
-- TOC entry 230 (class 1259 OID 16653)
-- Name: inscripciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inscripciones (
    id_clase_grupal integer NOT NULL,
    id_socio character varying(10) NOT NULL,
    fecha_inscripcion date NOT NULL
);


ALTER TABLE public.inscripciones OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16599)
-- Name: membresias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.membresias (
    id_membresia integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    socio_documento character varying(10) NOT NULL,
    id_plan integer NOT NULL,
    valor_pagado numeric(10,2) NOT NULL,
    CONSTRAINT membresias_check CHECK ((fecha_fin > fecha_inicio)),
    CONSTRAINT membresias_fecha_fin_check CHECK ((fecha_fin >= (fecha_inicio + '1 mon'::interval))),
    CONSTRAINT membresias_valor_pagado_check CHECK ((valor_pagado > (0)::numeric))
);


ALTER TABLE public.membresias OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16598)
-- Name: membresias_id_membresia_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.membresias_id_membresia_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.membresias_id_membresia_seq OWNER TO postgres;

--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 224
-- Name: membresias_id_membresia_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.membresias_id_membresia_seq OWNED BY public.membresias.id_membresia;


--
-- TOC entry 232 (class 1259 OID 16783)
-- Name: ocupacion_clases; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.ocupacion_clases AS
 SELECT c.id_clase_grupal,
    c.nombre,
    c.dia_semana,
    c.hora,
    c.cupo,
    count(i.id_socio) AS inscritos
   FROM (public.clases_grupales c
     LEFT JOIN public.inscripciones i ON ((c.id_clase_grupal = i.id_clase_grupal)))
  GROUP BY c.id_clase_grupal, c.nombre, c.dia_semana, c.hora, c.cupo;


ALTER VIEW public.ocupacion_clases OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16584)
-- Name: planes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.planes (
    id_plan integer NOT NULL,
    nombre public.nombre_planes NOT NULL,
    duracion smallint NOT NULL,
    precio numeric(10,2) NOT NULL,
    CONSTRAINT planes_duracion_check CHECK (((duracion >= 1) AND (duracion <= 12))),
    CONSTRAINT planes_precio_check CHECK ((precio > (0)::numeric))
);


ALTER TABLE public.planes OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16583)
-- Name: planes_id_plan_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.planes_id_plan_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planes_id_plan_seq OWNER TO postgres;

--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 222
-- Name: planes_id_plan_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.planes_id_plan_seq OWNED BY public.planes.id_plan;


--
-- TOC entry 219 (class 1259 OID 16543)
-- Name: socios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.socios (
    documento character varying(10) NOT NULL,
    nombre character varying(30) NOT NULL,
    correo character varying(50),
    telefono character varying(10) NOT NULL,
    acepta_whatsapp boolean DEFAULT false NOT NULL
);


ALTER TABLE public.socios OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16778)
-- Name: socios_vencidos; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.socios_vencidos AS
 SELECT s.documento,
    s.nombre,
    s.telefono,
    s.acepta_whatsapp,
    max(m.fecha_fin) AS fecha_vencimiento
   FROM (public.socios s
     JOIN public.membresias m ON (((s.documento)::text = (m.socio_documento)::text)))
  GROUP BY s.documento, s.nombre, s.telefono, s.acepta_whatsapp
 HAVING (max(m.fecha_fin) < CURRENT_DATE);


ALTER VIEW public.socios_vencidos OWNER TO postgres;

--
-- TOC entry 4799 (class 2604 OID 16638)
-- Name: clases_grupales id_clase_grupal; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clases_grupales ALTER COLUMN id_clase_grupal SET DEFAULT nextval('public.clases_grupales_id_clase_grupal_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 16625)
-- Name: entrenadores id_entrenador; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenadores ALTER COLUMN id_entrenador SET DEFAULT nextval('public.entrenadores_id_entrenador_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 16557)
-- Name: fichas_medicas id_ficha_medica; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fichas_medicas ALTER COLUMN id_ficha_medica SET DEFAULT nextval('public.fichas_medicas_id_ficha_medica_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 16602)
-- Name: membresias id_membresia; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresias ALTER COLUMN id_membresia SET DEFAULT nextval('public.membresias_id_membresia_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 16587)
-- Name: planes id_plan; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planes ALTER COLUMN id_plan SET DEFAULT nextval('public.planes_id_plan_seq'::regclass);


--
-- TOC entry 4999 (class 0 OID 16635)
-- Dependencies: 229
-- Data for Name: clases_grupales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clases_grupales (id_clase_grupal, nombre, dia_semana, hora, cupo, entrenador_id, estado) FROM stdin;
1	Spinning mañana	lunes	06:00:00	15	1	activa
2	Spinning noche	miercoles	19:00:00	15	1	activa
3	Yoga	martes	07:00:00	12	2	activa
4	Yoga avanzado	jueves	18:30:00	3	2	activa
5	Funcional	viernes	18:00:00	20	3	activa
6	Funcional express	sabado	09:00:00	10	3	activa
\.


--
-- TOC entry 4997 (class 0 OID 16622)
-- Dependencies: 227
-- Data for Name: entrenadores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entrenadores (id_entrenador, nombre, especialidad, correo) FROM stdin;
1	Carlos Ramírez	Spinning	carlos.ramirez@cuerpoactivo.com
2	Diana Torres	Yoga	diana.torres@cuerpoactivo.com
3	Julián Mora	Entrenamiento funcional	julian.mora@cuerpoactivo.com
4	Sofía Quintero	Pilates	sofia.quintero@cuerpoactivo.com
\.


--
-- TOC entry 4991 (class 0 OID 16554)
-- Dependencies: 221
-- Data for Name: fichas_medicas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fichas_medicas (id_ficha_medica, peso, estatura, lesiones, socio_documento) FROM stdin;
1	62.50	165	\N	1001000001
2	78.00	178	Dolor lumbar leve	1001000002
3	58.30	160	\N	1001000003
4	55.00	158	Tendinitis en rodilla derecha	1001000005
5	85.20	182	\N	1001000006
6	90.40	185	Esguince de tobillo previo	1001000008
7	72.80	175	\N	1001000010
8	60.10	163	Molestia en hombro izquierdo	1001000011
9	80.00	180	\N	1001000012
10	68.70	172	\N	1001000014
11	76.50	174	Hernia discal L5	1001000016
12	83.30	179	\N	1001000018
\.


--
-- TOC entry 5000 (class 0 OID 16653)
-- Dependencies: 230
-- Data for Name: inscripciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inscripciones (id_clase_grupal, id_socio, fecha_inscripcion) FROM stdin;
1	1001000001	2026-11-04
1	1001000002	2026-11-13
1	1001000003	2026-09-02
1	1001000006	2026-09-03
1	1001000010	2026-10-05
2	1001000001	2026-11-05
2	1001000004	2026-09-22
2	1001000009	2026-07-03
2	1001000011	2026-10-28
2	1001000014	2026-09-12
3	1001000002	2026-11-13
3	1001000003	2026-04-02
3	1001000012	2026-11-11
3	1001000015	2026-11-16
3	1001000016	2026-02-01
4	1001000001	2026-11-06
4	1001000005	2026-11-06
4	1001000008	2026-11-02
5	1001000005	2026-11-07
5	1001000006	2026-09-05
5	1001000010	2026-06-01
5	1001000017	2026-10-13
5	1001000018	2026-11-16
5	1001000020	2026-11-18
6	1001000008	2026-11-02
6	1001000012	2026-11-11
6	1001000016	2026-03-10
\.


--
-- TOC entry 4995 (class 0 OID 16599)
-- Dependencies: 225
-- Data for Name: membresias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.membresias (id_membresia, fecha_inicio, fecha_fin, socio_documento, id_plan, valor_pagado) FROM stdin;
1	2026-06-01	2026-07-01	1001000001	1	90000.00
4	2026-11-12	2026-12-12	1001000002	1	90000.00
6	2026-09-20	2026-10-20	1001000004	1	90000.00
7	2026-11-05	2026-12-05	1001000005	1	90000.00
9	2026-08-15	2026-09-15	1001000007	1	90000.00
10	2026-11-01	2026-12-01	1001000008	1	90000.00
11	2026-11-01	2026-12-01	1001000008	1	90000.00
14	2026-10-25	2026-11-25	1001000011	1	90000.00
15	2026-11-10	2026-12-10	1001000012	1	90000.00
17	2026-09-10	2026-10-10	1001000014	1	90000.00
18	2026-11-15	2026-12-15	1001000015	1	90000.00
20	2026-10-12	2026-11-12	1001000017	1	90000.00
22	2026-11-16	2026-12-16	1001000018	1	90000.00
23	2026-10-28	2026-11-28	1001000019	1	90000.00
24	2026-11-17	2026-12-17	1001000020	1	90000.00
3	2026-08-10	2026-11-10	1001000002	2	240000.00
8	2026-09-01	2026-12-01	1001000006	2	240000.00
12	2026-07-01	2026-10-01	1001000009	2	240000.00
16	2026-10-01	2027-01-01	1001000013	2	240000.00
21	2026-06-15	2026-09-15	1001000018	2	240000.00
13	2026-05-20	2027-05-20	1001000010	3	800000.00
19	2026-01-10	2027-01-10	1001000016	3	800000.00
2	2026-11-03	2026-12-03	1001000001	1	81000.00
5	2026-03-15	2027-03-15	1001000003	3	720000.00
\.


--
-- TOC entry 4993 (class 0 OID 16584)
-- Dependencies: 223
-- Data for Name: planes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.planes (id_plan, nombre, duracion, precio) FROM stdin;
1	mensual	1	90000.00
2	trimestral	3	240000.00
3	anual	12	800000.00
\.


--
-- TOC entry 4989 (class 0 OID 16543)
-- Dependencies: 219
-- Data for Name: socios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.socios (documento, nombre, correo, telefono, acepta_whatsapp) FROM stdin;
1001000004	Julián Castro	\N	3100000004	f
1001000007	Mariana López	mariana.lopez@mail.com	3100000007	f
1001000009	Daniela Ruiz	\N	3100000009	f
1001000011	Natalia Cárdenas	natalia.cardenas@mail.com	3100000011	f
1001000013	Isabella Moreno	isabella.moreno@mail.com	3100000013	f
1001000014	Nicolás Parra	nicolas.parra@mail.com	3100000014	f
1001000015	Paula Salazar	\N	3100000015	f
1001000017	Juliana Ramos	juliana.ramos@mail.com	3100000017	f
1001000019	Karen Beltrán	karen.beltran@mail.com	3100000019	f
1001000020	Óscar Delgado	oscar.delgado@mail.com	3100000020	f
1001000001	Laura Pérez	laura.perez@mail.com	3100000001	t
1001000002	Andrés Gómez	andres.gomez@mail.com	3100000002	t
1001000003	Camila Rojas	camila.rojas@mail.com	3100000003	t
1001000005	Valentina Díaz	valentina.diaz@mail.com	3100000005	t
1001000006	Santiago Vargas	santiago.vargas@mail.com	3100000006	t
1001000008	Felipe Ortiz	felipe.ortiz@mail.com	3100000008	t
1001000010	Sebastián Mejía	sebastian.mejia@mail.com	3100000010	t
1001000012	Mateo Herrera	mateo.herrera@mail.com	3100000012	t
1001000016	Esteban Rincón	esteban.rincon@mail.com	3100000016	t
1001000018	David Acosta	david.acosta@mail.com	3100000018	t
\.


--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 228
-- Name: clases_grupales_id_clase_grupal_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clases_grupales_id_clase_grupal_seq', 6, true);


--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 226
-- Name: entrenadores_id_entrenador_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entrenadores_id_entrenador_seq', 4, true);


--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 220
-- Name: fichas_medicas_id_ficha_medica_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fichas_medicas_id_ficha_medica_seq', 12, true);


--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 224
-- Name: membresias_id_membresia_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.membresias_id_membresia_seq', 24, true);


--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 222
-- Name: planes_id_plan_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.planes_id_plan_seq', 3, true);


--
-- TOC entry 4829 (class 2606 OID 16756)
-- Name: clases_grupales clases_grupales_dia_semana_hora_entrenador_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clases_grupales
    ADD CONSTRAINT clases_grupales_dia_semana_hora_entrenador_id_key UNIQUE (dia_semana, hora, entrenador_id);


--
-- TOC entry 4831 (class 2606 OID 16647)
-- Name: clases_grupales clases_grupales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clases_grupales
    ADD CONSTRAINT clases_grupales_pkey PRIMARY KEY (id_clase_grupal);


--
-- TOC entry 4825 (class 2606 OID 16633)
-- Name: entrenadores entrenadores_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenadores
    ADD CONSTRAINT entrenadores_correo_key UNIQUE (correo);


--
-- TOC entry 4827 (class 2606 OID 16631)
-- Name: entrenadores entrenadores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrenadores
    ADD CONSTRAINT entrenadores_pkey PRIMARY KEY (id_entrenador);


--
-- TOC entry 4815 (class 2606 OID 16567)
-- Name: fichas_medicas fichas_medicas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fichas_medicas
    ADD CONSTRAINT fichas_medicas_pkey PRIMARY KEY (id_ficha_medica);


--
-- TOC entry 4817 (class 2606 OID 16569)
-- Name: fichas_medicas fichas_medicas_socio_documento_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fichas_medicas
    ADD CONSTRAINT fichas_medicas_socio_documento_key UNIQUE (socio_documento);


--
-- TOC entry 4833 (class 2606 OID 16660)
-- Name: inscripciones inscripciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_pkey PRIMARY KEY (id_clase_grupal, id_socio);


--
-- TOC entry 4823 (class 2606 OID 16610)
-- Name: membresias membresias_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresias
    ADD CONSTRAINT membresias_pkey PRIMARY KEY (id_membresia);


--
-- TOC entry 4819 (class 2606 OID 16597)
-- Name: planes planes_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planes
    ADD CONSTRAINT planes_nombre_key UNIQUE (nombre);


--
-- TOC entry 4821 (class 2606 OID 16595)
-- Name: planes planes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.planes
    ADD CONSTRAINT planes_pkey PRIMARY KEY (id_plan);


--
-- TOC entry 4811 (class 2606 OID 16552)
-- Name: socios socios_correo_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socios
    ADD CONSTRAINT socios_correo_key UNIQUE (correo);


--
-- TOC entry 4813 (class 2606 OID 16550)
-- Name: socios socios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.socios
    ADD CONSTRAINT socios_pkey PRIMARY KEY (documento);


--
-- TOC entry 4837 (class 2606 OID 16648)
-- Name: clases_grupales clases_grupales_entrenador_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clases_grupales
    ADD CONSTRAINT clases_grupales_entrenador_id_fkey FOREIGN KEY (entrenador_id) REFERENCES public.entrenadores(id_entrenador);


--
-- TOC entry 4834 (class 2606 OID 16770)
-- Name: fichas_medicas fichas_medicas_socio_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fichas_medicas
    ADD CONSTRAINT fichas_medicas_socio_documento_fkey FOREIGN KEY (socio_documento) REFERENCES public.socios(documento) ON DELETE CASCADE;


--
-- TOC entry 4838 (class 2606 OID 16661)
-- Name: inscripciones inscripciones_id_clase_grupal_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_id_clase_grupal_fkey FOREIGN KEY (id_clase_grupal) REFERENCES public.clases_grupales(id_clase_grupal);


--
-- TOC entry 4839 (class 2606 OID 16666)
-- Name: inscripciones inscripciones_id_socio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inscripciones
    ADD CONSTRAINT inscripciones_id_socio_fkey FOREIGN KEY (id_socio) REFERENCES public.socios(documento);


--
-- TOC entry 4835 (class 2606 OID 16616)
-- Name: membresias membresias_id_plan_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresias
    ADD CONSTRAINT membresias_id_plan_fkey FOREIGN KEY (id_plan) REFERENCES public.planes(id_plan);


--
-- TOC entry 4836 (class 2606 OID 16611)
-- Name: membresias membresias_socio_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membresias
    ADD CONSTRAINT membresias_socio_documento_fkey FOREIGN KEY (socio_documento) REFERENCES public.socios(documento);


-- Completed on 2026-11-19 17:22:45

--
-- PostgreSQL database dump complete
--

\unrestrict Y5VAIPbHiX5rvykieHH3G2rjYIc18ior0eCtf7w0TmVi0dOwObh4e5gkSazlzP2

