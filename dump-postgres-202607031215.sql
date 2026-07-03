--
-- PostgreSQL database dump
--

-- Dumped from database version 16.2
-- Dumped by pg_dump version 16.2

-- Started on 2026-07-03 12:15:55

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4807 (class 1262 OID 5)
-- Name: postgres; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE postgres WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Spanish_Argentina.1252';


ALTER DATABASE postgres OWNER TO postgres;

\connect postgres

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4808 (class 0 OID 0)
-- Dependencies: 4807
-- Name: DATABASE postgres; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON DATABASE postgres IS 'default administrative connection database';


--
-- TOC entry 2 (class 3079 OID 16384)
-- Name: adminpack; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS adminpack WITH SCHEMA pg_catalog;


--
-- TOC entry 4809 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION adminpack; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION adminpack IS 'administrative functions for PostgreSQL';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 216 (class 1259 OID 16398)
-- Name: publicaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publicaciones (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    url_imagen character varying(255) NOT NULL,
    descripcion text,
    likes integer DEFAULT 0 NOT NULL,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.publicaciones OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16405)
-- Name: publicaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.publicaciones_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.publicaciones_id_seq OWNER TO postgres;

--
-- TOC entry 4810 (class 0 OID 0)
-- Dependencies: 217
-- Name: publicaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.publicaciones_id_seq OWNED BY public.publicaciones.id;


--
-- TOC entry 218 (class 1259 OID 16406)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id integer NOT NULL,
    nombre_usuario character varying(50) NOT NULL,
    nombre_completo character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    foto_perfil character varying(255) DEFAULT 'https://api.dicebear.com/7.x/thumbs/svg?seed=default'::character varying,
    biografia text,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16413)
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_seq OWNER TO postgres;

--
-- TOC entry 4811 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_seq OWNED BY public.usuarios.id;


--
-- TOC entry 4640 (class 2604 OID 16414)
-- Name: publicaciones id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones ALTER COLUMN id SET DEFAULT nextval('public.publicaciones_id_seq'::regclass);


--
-- TOC entry 4643 (class 2604 OID 16415)
-- Name: usuarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id SET DEFAULT nextval('public.usuarios_id_seq'::regclass);


--
-- TOC entry 4798 (class 0 OID 16398)
-- Dependencies: 216
-- Data for Name: publicaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.publicaciones VALUES (1, 1, 'https://cataas.com/cat/says/Hola%20Mundo', 'Primer post desde mi nuevo backend! #NodeJS #Express', 42, '2026-06-24 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (2, 1, 'https://cdn2.thecatapi.com/images/MTY3ODk0Mg.jpg', 'Debugging a las 3am con compania felina #CatCoder', 87, '2026-06-26 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (3, 1, 'https://cataas.com/cat/cute', 'El look cuando el merge va sin conflictos', 120, '2026-06-28 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (4, 2, 'https://cdn2.thecatapi.com/images/MTY3ODk0Mg.jpg', 'Michi aprobo mi nuevo diseno en Figma #UXCat', 55, '2026-06-23 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (5, 2, 'https://cataas.com/cat/says/CSS%20rules', 'CSS es facil, dijo alguien que nunca centro un div #Frontend', 98, '2026-06-27 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (6, 3, 'https://cataas.com/cat/says/Deploy!', 'Deploy en viernes? El gato dice que si #YOLO', 34, '2026-06-22 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (7, 3, 'https://cdn2.thecatapi.com/images/ajkzf8g.jpg', 'Sesion de fotos con mi modelo peludo favorito', 210, '2026-06-25 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (8, 3, 'https://cataas.com/cat/funny', 'Cuando el cliente pide cambios a las 6pm del viernes', 175, '2026-06-29 06:25:26.202631');
INSERT INTO public.publicaciones VALUES (9, 4, 'https://cataas.com/cat/says/SQL%20JOIN', 'Un JOIN bien escrito es arte. Igual que este gatito #PostgreSQL', 63, '2026-06-21 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (10, 4, 'https://cdn2.thecatapi.com/images/MTY3ODk0Mg.jpg', 'Migraciones de BD a las 11pm... el gato me da fuerzas', 41, '2026-06-26 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (11, 5, 'https://cataas.com/cat/says/Full%20Stack', 'Front, back y BD... y aun asi el gato sabe mas que yo', 89, '2026-06-20 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (12, 5, 'https://cataas.com/cat/cute', 'Sprints de desarrollo feat. supervisor gatuno #Agile', 132, '2026-06-24 08:25:26.202631');
INSERT INTO public.publicaciones VALUES (13, 5, 'https://cdn2.thecatapi.com/images/ajkzf8g.jpg', 'Codigo en produccion corriendo sin errores. El gato orgulloso.', 256, '2026-06-29 07:55:26.202631');


--
-- TOC entry 4800 (class 0 OID 16406)
-- Dependencies: 218
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.usuarios VALUES (1, 'gato_programador', 'Matias Gomez', 'matias.gomez@email.com', '$2b$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', 'https://api.dicebear.com/7.x/thumbs/svg?seed=gato_programador', 'Amante de los gatos y el codigo | Node.js & React | Buenos Aires', '2026-06-29 08:25:26.202631');
INSERT INTO public.usuarios VALUES (2, 'michi_dev', 'Valentina Torres', 'valentina.torres@email.com', '$2b$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LnmG0ZNLT.K', 'https://api.dicebear.com/7.x/thumbs/svg?seed=michi_dev', 'Frontend Dev | Cats over everything | Cordoba, AR', '2026-06-29 08:25:26.202631');
INSERT INTO public.usuarios VALUES (3, 'felino_ui', 'Lucas Fernandez', 'lucas.fernandez@email.com', '$2b$10$TKh8H1.PpuAjLUBPgBzY1OBf4WT1xUiS3xEQRHVXJfFmJxRo6fW.G', 'https://api.dicebear.com/7.x/thumbs/svg?seed=felino_ui', 'UX/UI Designer & cat photographer | Rosario', '2026-06-29 08:25:26.202631');
INSERT INTO public.usuarios VALUES (4, 'gatita_backend', 'Sofia Ramirez', 'sofia.ramirez@email.com', '$2b$10$eLPKAjUFj9XHAhGWL.rSXu4UKa6xLTSv0bQ/T5uF/5z5WEyeKfJhS', 'https://api.dicebear.com/7.x/thumbs/svg?seed=gatita_backend', 'Backend Engineer | PostgreSQL addict | Mendoza', '2026-06-29 08:25:26.202631');
INSERT INTO public.usuarios VALUES (5, 'tigre_fullstack', 'Agustin Perez', 'agustin.perez@email.com', '$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/vjc0LX3XXz4kKEy0u', 'https://api.dicebear.com/7.x/thumbs/svg?seed=tigre_fullstack', 'Fullstack Dev | gatos son mi metodo agil | CABA', '2026-06-29 08:25:26.202631');


--
-- TOC entry 4812 (class 0 OID 0)
-- Dependencies: 217
-- Name: publicaciones_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publicaciones_id_seq', 13, true);


--
-- TOC entry 4813 (class 0 OID 0)
-- Dependencies: 219
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 5, true);


--
-- TOC entry 4647 (class 2606 OID 16417)
-- Name: publicaciones publicaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones
    ADD CONSTRAINT publicaciones_pkey PRIMARY KEY (id);


--
-- TOC entry 4649 (class 2606 OID 16419)
-- Name: usuarios usuarios_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_email_key UNIQUE (email);


--
-- TOC entry 4651 (class 2606 OID 16421)
-- Name: usuarios usuarios_nombre_usuario_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_nombre_usuario_key UNIQUE (nombre_usuario);


--
-- TOC entry 4653 (class 2606 OID 16423)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4654 (class 2606 OID 16424)
-- Name: publicaciones fk_publicaciones_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publicaciones
    ADD CONSTRAINT fk_publicaciones_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id) ON DELETE CASCADE;


-- Completed on 2026-07-03 12:15:55

--
-- PostgreSQL database dump complete
--

