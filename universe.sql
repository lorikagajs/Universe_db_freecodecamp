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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: discovered; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovered (
    discovered_id integer NOT NULL,
    name character varying(50) NOT NULL,
    bio text
);


ALTER TABLE public.discovered OWNER TO freecodecamp;

--
-- Name: discovered_discovered_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovered_discovered_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovered_discovered_id_seq OWNER TO freecodecamp;

--
-- Name: discovered_discovered_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovered_discovered_id_seq OWNED BY public.discovered.discovered_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    distance_from_earth_ly integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_my numeric(7,2),
    number_of_planets integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    size integer,
    distance_from_planet integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    is_alive boolean,
    temperature numeric(7,2),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: discovered discovered_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovered ALTER COLUMN discovered_id SET DEFAULT nextval('public.discovered_discovered_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: discovered; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovered VALUES (1, 'Lorik', 'He is a scientist.');
INSERT INTO public.discovered VALUES (2, 'Perparim', 'He is a scientist.');
INSERT INTO public.discovered VALUES (3, 'Arber', 'He is a car.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 123, 'Andromeda', 23.40, 422);
INSERT INTO public.galaxy VALUES (2, 5644, 'Milky Way', 53.25, 513);
INSERT INTO public.galaxy VALUES (3, 25674, 'Whirlpool Galaxy', 634.43, 744);
INSERT INTO public.galaxy VALUES (4, 6263, 'Black Eve Galaxy', 855.20, 621);
INSERT INTO public.galaxy VALUES (5, 696969, 'Cigar Galaxy', 12244.50, 31);
INSERT INTO public.galaxy VALUES (6, 32356, 'Hoags Galaxy', 12.50, 31242);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'titan', 4242, 4312, 2);
INSERT INTO public.moon VALUES (22, 'Phobos', 22, 9, 1);
INSERT INTO public.moon VALUES (23, 'Deimos', 12, 23, 14);
INSERT INTO public.moon VALUES (24, 'Io', 3642, 421, 5);
INSERT INTO public.moon VALUES (25, 'Europa', 3121, 670, 5);
INSERT INTO public.moon VALUES (26, 'Ganymede', 5268, 1070, 5);
INSERT INTO public.moon VALUES (27, 'Callisto', 4820, 1882, 5);
INSERT INTO public.moon VALUES (28, 'Amalthea', 167, 181, 5);
INSERT INTO public.moon VALUES (29, 'Himalia', 170, 11461, 5);
INSERT INTO public.moon VALUES (30, 'Mimas', 396, 185, 6);
INSERT INTO public.moon VALUES (31, 'Enceladus', 504, 238, 6);
INSERT INTO public.moon VALUES (32, 'Tethys', 1062, 294, 6);
INSERT INTO public.moon VALUES (33, 'Dione', 1122, 377, 6);
INSERT INTO public.moon VALUES (34, 'Rhea', 1527, 527, 6);
INSERT INTO public.moon VALUES (35, 'Titan', 5150, 1221, 6);
INSERT INTO public.moon VALUES (36, 'Iapetus', 1469, 3561, 6);
INSERT INTO public.moon VALUES (37, 'Miranda', 471, 129, 7);
INSERT INTO public.moon VALUES (38, 'Ariel', 1158, 191, 7);
INSERT INTO public.moon VALUES (39, 'Umbriel', 1169, 266, 7);
INSERT INTO public.moon VALUES (40, 'Titania', 1577, 436, 7);
INSERT INTO public.moon VALUES (41, 'Oberon', 1522, 583, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest and closest to the Sun.', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'The hottest planet due to a runaway greenhouse effect.', false, 2);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home and the only one known to harbor life.', true, 5);
INSERT INTO public.planet VALUES (5, 'Mars', 'Known as the red planet with the largest volcano in the solar system.', false, 2);
INSERT INTO public.planet VALUES (6, 'Jupiter', 'The largest planet with a massive storm called the Great Red Spot.', false, 3);
INSERT INTO public.planet VALUES (7, 'Saturn', 'Famous for its prominent ring system.', false, 3);
INSERT INTO public.planet VALUES (8, 'Uranus', 'An ice giant that rotates on its side.', false, 3);
INSERT INTO public.planet VALUES (9, 'Neptune', 'The farthest known major planet with very strong winds.', false, 3);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'An exoplanet located in the habitable zone of its star.', false, 4);
INSERT INTO public.planet VALUES (11, 'Proxima b', 'An exoplanet orbiting the closest star to the Sun.', false, 4);
INSERT INTO public.planet VALUES (12, 'HD 209458 b', 'A gas giant exoplanet also known as Osiris.', false, 4);
INSERT INTO public.planet VALUES (13, 'Gliese 581g', 'A potentially habitable exoplanet candidate.', false, 4);
INSERT INTO public.planet VALUES (14, 'TOI-700 d', 'An Earth sized exoplanet located in the habitable zone.', true, 5);
INSERT INTO public.planet VALUES (15, 'Kepler-452b', 'Often called Earths cousin due to its similarity in size.', false, 5);
INSERT INTO public.planet VALUES (16, 'TRAPPIST-1e', 'A rocky exoplanet in a system with several Earth sized planets.', true, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius', true, 2413.50, 1);
INSERT INTO public.star VALUES (2, 'Betelgeus', false, 734.40, 4);
INSERT INTO public.star VALUES (3, 'Rigel', true, 366.40, 2);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', true, 253.30, 1);
INSERT INTO public.star VALUES (5, 'Vega', true, 99.99, 4);
INSERT INTO public.star VALUES (6, 'UY Scuti', false, 734.40, 3);
INSERT INTO public.star VALUES (7, 'Polaris', true, 55.50, 1);
INSERT INTO public.star VALUES (8, 'Ana', true, 100.30, 5);


--
-- Name: discovered_discovered_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovered_discovered_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 41, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 16, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: discovered discovered_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovered
    ADD CONSTRAINT discovered_name_key UNIQUE (name);


--
-- Name: discovered discovered_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovered
    ADD CONSTRAINT discovered_pkey PRIMARY KEY (discovered_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

