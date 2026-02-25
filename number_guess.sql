--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL,
    secret_number integer NOT NULL,
    played_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    best_game integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2, 925, 924, '2026-02-25 14:42:08.695565');
INSERT INTO public.games VALUES (2, 3, 558, 557, '2026-02-25 14:42:09.598256');
INSERT INTO public.games VALUES (3, 2, 842, 839, '2026-02-25 14:42:10.103724');
INSERT INTO public.games VALUES (4, 2, 84, 82, '2026-02-25 14:42:10.498996');
INSERT INTO public.games VALUES (5, 2, 744, 743, '2026-02-25 14:42:10.968031');
INSERT INTO public.games VALUES (6, 4, 561, 560, '2026-02-25 14:42:58.70343');
INSERT INTO public.games VALUES (7, 5, 535, 534, '2026-02-25 14:42:59.558296');
INSERT INTO public.games VALUES (8, 4, 298, 295, '2026-02-25 14:42:59.974751');
INSERT INTO public.games VALUES (9, 4, 834, 832, '2026-02-25 14:43:00.485769');
INSERT INTO public.games VALUES (10, 4, 485, 484, '2026-02-25 14:43:00.980336');
INSERT INTO public.games VALUES (11, 6, 692, 691, '2026-02-25 14:43:21.339401');
INSERT INTO public.games VALUES (12, 7, 906, 905, '2026-02-25 14:43:22.221614');
INSERT INTO public.games VALUES (13, 6, 21, 18, '2026-02-25 14:43:22.623809');
INSERT INTO public.games VALUES (14, 6, 52, 50, '2026-02-25 14:43:23.05982');
INSERT INTO public.games VALUES (15, 6, 124, 123, '2026-02-25 14:43:23.549151');
INSERT INTO public.games VALUES (16, 8, 630, 629, '2026-02-25 14:43:49.596093');
INSERT INTO public.games VALUES (17, 9, 22, 21, '2026-02-25 14:43:50.511617');
INSERT INTO public.games VALUES (18, 8, 956, 953, '2026-02-25 14:43:51.039829');
INSERT INTO public.games VALUES (19, 8, 110, 108, '2026-02-25 14:43:51.448906');
INSERT INTO public.games VALUES (20, 8, 75, 74, '2026-02-25 14:43:51.859614');
INSERT INTO public.games VALUES (21, 10, 109, 108, '2026-02-25 14:44:36.201637');
INSERT INTO public.games VALUES (22, 11, 256, 255, '2026-02-25 14:44:36.883915');
INSERT INTO public.games VALUES (23, 10, 470, 467, '2026-02-25 14:44:37.304833');
INSERT INTO public.games VALUES (24, 10, 146, 144, '2026-02-25 14:44:37.643491');
INSERT INTO public.games VALUES (25, 10, 675, 674, '2026-02-25 14:44:38.029656');
INSERT INTO public.games VALUES (26, 12, 23, 22, '2026-02-25 14:44:50.138546');
INSERT INTO public.games VALUES (27, 13, 608, 607, '2026-02-25 14:44:50.956324');
INSERT INTO public.games VALUES (28, 12, 701, 698, '2026-02-25 14:44:51.414628');
INSERT INTO public.games VALUES (29, 12, 967, 965, '2026-02-25 14:44:51.849993');
INSERT INTO public.games VALUES (30, 12, 662, 661, '2026-02-25 14:44:52.234304');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, '', 0, 0);
INSERT INTO public.users VALUES (2, 'user_1772048527701', 0, 0);
INSERT INTO public.users VALUES (3, 'user_1772048527700', 0, 0);
INSERT INTO public.users VALUES (4, 'user_1772048577759', 0, 0);
INSERT INTO public.users VALUES (5, 'user_1772048577758', 0, 0);
INSERT INTO public.users VALUES (6, 'user_1772048600446', 0, 0);
INSERT INTO public.users VALUES (7, 'user_1772048600445', 0, 0);
INSERT INTO public.users VALUES (8, 'user_1772048628678', 0, 0);
INSERT INTO public.users VALUES (9, 'user_1772048628677', 0, 0);
INSERT INTO public.users VALUES (10, 'user_1772048675467', 0, 0);
INSERT INTO public.users VALUES (11, 'user_1772048675466', 0, 0);
INSERT INTO public.users VALUES (12, 'user_1772048689391', 0, 0);
INSERT INTO public.users VALUES (13, 'user_1772048689390', 0, 0);
INSERT INTO public.users VALUES (14, 'user_1772048740464', 0, 0);
INSERT INTO public.users VALUES (15, 'user_1772048740463', 0, 0);
INSERT INTO public.users VALUES (16, 'user_1772048751129', 0, 0);
INSERT INTO public.users VALUES (17, 'user_1772048751128', 0, 0);
INSERT INTO public.users VALUES (19, 'user_1772049250648', 2, 565);
INSERT INTO public.users VALUES (18, 'user_1772049250649', 5, 160);
INSERT INTO public.users VALUES (21, 'user_1772049271170', 2, 131);
INSERT INTO public.users VALUES (20, 'user_1772049271171', 5, 55);
INSERT INTO public.users VALUES (23, 'user_1772049315186', 2, 239);
INSERT INTO public.users VALUES (22, 'user_1772049315187', 5, 9);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 30, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 23, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

