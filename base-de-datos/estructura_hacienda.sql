--
-- PostgreSQL database dump
--

\restrict C1KU8krsC2E1QSrdzprNc9VsfMxqlNcxv4qD3RPxK48ZqkYQ1zOwIHPQ1Pht15U

-- Dumped from database version 15.19
-- Dumped by pg_dump version 15.19

-- Started on 2026-12-01 21:20:47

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 214 (class 1259 OID 24655)
-- Name: animales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.animales (
    id_animal integer NOT NULL,
    caravana character varying(10) NOT NULL,
    categoria character varying(30) NOT NULL,
    ubicacion character varying(40) NOT NULL,
    estado character varying(20) DEFAULT 'activo'::character varying NOT NULL,
    CONSTRAINT animales_categoria_check CHECK (((categoria)::text = ANY ((ARRAY['ternero'::character varying, 'ternera'::character varying, 'vaquillona'::character varying, 'vaca'::character varying, 'novillo'::character varying, 'toro'::character varying])::text[]))),
    CONSTRAINT animales_estado_check CHECK (((estado)::text = ANY ((ARRAY['activo'::character varying, 'vendido'::character varying, 'baja'::character varying])::text[]))),
    CONSTRAINT chk_ubicacion CHECK (((ubicacion)::text = ANY ((ARRAY['recria'::character varying, 'tambo'::character varying, 'feedlot'::character varying, 'lote_vaca_seca'::character varying])::text[])))
);


ALTER TABLE public.animales OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 24667)
-- Name: ciclo_reproductivo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ciclo_reproductivo (
    id_ciclo integer NOT NULL,
    caravana_madre character varying(10) NOT NULL,
    caravana_toro character varying(10),
    fecha_servicio date,
    fecha_tacto date,
    resultado character varying(15),
    observaciones text,
    CONSTRAINT ciclo_reproductivo_resultado_check CHECK (((resultado)::text = ANY ((ARRAY['preñada'::character varying, 'vacia'::character varying, 'rechazo'::character varying])::text[])))
);


ALTER TABLE public.ciclo_reproductivo OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 24666)
-- Name: ciclo_reproductivo_id_ciclo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.ciclo_reproductivo ALTER COLUMN id_ciclo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.ciclo_reproductivo_id_ciclo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 217 (class 1259 OID 32783)
-- Name: nacimiento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nacimiento (
    id_nacimiento integer NOT NULL,
    id_ciclo integer NOT NULL,
    caravana_cria character varying NOT NULL,
    fecha_nacimiento date NOT NULL,
    sexo_cria character varying(10) NOT NULL,
    observaciones text,
    CONSTRAINT nacimiento_sexo_cria_check CHECK (((sexo_cria)::text = ANY ((ARRAY['macho'::character varying, 'hembra'::character varying])::text[])))
);


ALTER TABLE public.nacimiento OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 32817)
-- Name: sanidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sanidad (
    id_sanidad integer NOT NULL,
    caravana_animal character varying(10) NOT NULL,
    tipo_intervencion character varying(40) NOT NULL,
    producto character varying(100),
    fecha date NOT NULL,
    proxima_fecha date,
    observaciones character varying(300),
    CONSTRAINT sanidad_tipo_intervencion_check CHECK (((tipo_intervencion)::text = ANY ((ARRAY['vacunacion'::character varying, 'tratamiento'::character varying, 'control'::character varying])::text[])))
);


ALTER TABLE public.sanidad OWNER TO postgres;

--
-- TOC entry 3193 (class 2606 OID 24665)
-- Name: animales animales_caravana_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animales
    ADD CONSTRAINT animales_caravana_key UNIQUE (caravana);


--
-- TOC entry 3195 (class 2606 OID 24663)
-- Name: animales animales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.animales
    ADD CONSTRAINT animales_pkey PRIMARY KEY (id_animal);


--
-- TOC entry 3197 (class 2606 OID 24674)
-- Name: ciclo_reproductivo ciclo_reproductivo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciclo_reproductivo
    ADD CONSTRAINT ciclo_reproductivo_pkey PRIMARY KEY (id_ciclo);


--
-- TOC entry 3199 (class 2606 OID 32792)
-- Name: nacimiento nacimiento_caravana_cria_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nacimiento
    ADD CONSTRAINT nacimiento_caravana_cria_key UNIQUE (caravana_cria);


--
-- TOC entry 3201 (class 2606 OID 32790)
-- Name: nacimiento nacimiento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nacimiento
    ADD CONSTRAINT nacimiento_pkey PRIMARY KEY (id_nacimiento);


--
-- TOC entry 3203 (class 2606 OID 32822)
-- Name: sanidad sanidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sanidad
    ADD CONSTRAINT sanidad_pkey PRIMARY KEY (id_sanidad);


--
-- TOC entry 3204 (class 2606 OID 24675)
-- Name: ciclo_reproductivo caravana_madre; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciclo_reproductivo
    ADD CONSTRAINT caravana_madre FOREIGN KEY (caravana_madre) REFERENCES public.animales(caravana);


--
-- TOC entry 3205 (class 2606 OID 24680)
-- Name: ciclo_reproductivo caravana_toro; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciclo_reproductivo
    ADD CONSTRAINT caravana_toro FOREIGN KEY (caravana_toro) REFERENCES public.animales(caravana);


--
-- TOC entry 3208 (class 2606 OID 32823)
-- Name: sanidad fk_caravana_animal; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sanidad
    ADD CONSTRAINT fk_caravana_animal FOREIGN KEY (caravana_animal) REFERENCES public.animales(caravana);


--
-- TOC entry 3206 (class 2606 OID 32798)
-- Name: nacimiento fk_caravana_cria; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nacimiento
    ADD CONSTRAINT fk_caravana_cria FOREIGN KEY (caravana_cria) REFERENCES public.animales(caravana);


--
-- TOC entry 3207 (class 2606 OID 32793)
-- Name: nacimiento fk_id_ciclo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nacimiento
    ADD CONSTRAINT fk_id_ciclo FOREIGN KEY (id_ciclo) REFERENCES public.ciclo_reproductivo(id_ciclo);


-- Completed on 2026-12-01 21:20:48

--
-- PostgreSQL database dump complete
--

\unrestrict C1KU8krsC2E1QSrdzprNc9VsfMxqlNcxv4qD3RPxK48ZqkYQ1zOwIHPQ1Pht15U

