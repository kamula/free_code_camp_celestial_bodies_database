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
-- Name: atmosphere; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.atmosphere (
    atmosphere_id integer NOT NULL,
    name character varying(100) NOT NULL,
    color character varying(50)
);


ALTER TABLE public.atmosphere OWNER TO freecodecamp;

--
-- Name: atmosphere_atmosphere_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.atmosphere_atmosphere_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.atmosphere_atmosphere_id_seq OWNER TO freecodecamp;

--
-- Name: atmosphere_atmosphere_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.atmosphere_atmosphere_id_seq OWNED BY public.atmosphere.atmosphere_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(10,1),
    planet_types character varying(50),
    galaxy_types character varying(50),
    distance_from_earth numeric(10,1),
    number_of_stars integer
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
    name character varying(100) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth numeric(4,1),
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(4,1),
    distance_from_earth numeric(4,1),
    number_of_moons integer,
    star_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(4,1),
    planet_types character varying(50),
    distance_from_earth numeric(4,1),
    galaxy_id integer NOT NULL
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
-- Name: atmosphere atmosphere_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.atmosphere ALTER COLUMN atmosphere_id SET DEFAULT nextval('public.atmosphere_atmosphere_id_seq'::regclass);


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
-- Data for Name: atmosphere; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.atmosphere VALUES (1, 'Earth-like', 'Blue');
INSERT INTO public.atmosphere VALUES (2, 'Martian', 'Red');
INSERT INTO public.atmosphere VALUES (3, 'Venusian', 'Yellowish');
INSERT INTO public.atmosphere VALUES (4, 'Titanian', 'Orange');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Home galaxy of Earth and the Solar System', true, true, 136.0, 'Terrestrial, Gas Giant', 'Spiral', 0.0, 1000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy to the Milky Way', false, true, 100.0, 'Gas Giant, Ice Giant', 'Spiral', 253.7, 2000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy in the Local Group', false, true, 120.0, 'Terrestrial', 'Spiral', 300.0, 400000);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Supergiant elliptical galaxy with a massive black hole', false, true, 130.0, 'Unknown', 'Elliptical', 530.0, 2000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Famous interacting grand-design spiral galaxy', false, true, 40.0, 'Gas Giant', 'Spiral', 230.0, 1000000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Galaxy with a bright nucleus and large central bulge', false, true, 132.0, 'Rocky', 'Spiral', 290.0, 800000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Mercury I', 'Hypothetical small moon', false, true, 45.0, 0.1, 1);
INSERT INTO public.moon VALUES (2, 'Earth', 'Earth''s natural satellite', false, true, 45.0, 0.4, 2);
INSERT INTO public.moon VALUES (3, 'Proxima b I', 'Potential moon around Proxima b', false, true, 45.0, 40.1, 3);
INSERT INTO public.moon VALUES (4, 'Proxima b II', 'Second moon of Proxima b', false, true, 45.0, 40.2, 3);
INSERT INTO public.moon VALUES (5, 'Proxima c I', 'Moon around Proxima c', false, true, 45.0, 40.3, 4);
INSERT INTO public.moon VALUES (6, 'Sirius I I', 'Hypothetical moon', false, true, 24.0, 250.1, 5);
INSERT INTO public.moon VALUES (7, 'Sirius II I', 'Hypothetical moon', false, true, 24.0, 250.2, 6);
INSERT INTO public.moon VALUES (8, 'Sirius II II', 'Second moon', false, true, 24.0, 250.3, 6);
INSERT INTO public.moon VALUES (9, 'Betelgeuse I I', 'Gas giant moon', false, true, 88.0, 430.1, 7);
INSERT INTO public.moon VALUES (10, 'Betelgeuse I II', 'Second moon', false, true, 88.0, 430.2, 7);
INSERT INTO public.moon VALUES (11, 'Betelgeuse II I', 'Ice giant moon', false, true, 88.0, 430.3, 8);
INSERT INTO public.moon VALUES (12, 'Rigel I I', 'Rocky moon', false, true, 92.0, 500.1, 9);
INSERT INTO public.moon VALUES (13, 'Rigel II I', 'Gas giant moon', false, true, 92.0, 500.2, 10);
INSERT INTO public.moon VALUES (14, 'Rigel II II', 'Second moon', false, true, 92.0, 500.3, 10);
INSERT INTO public.moon VALUES (15, 'Vega I I', 'Potentially habitable moon', false, true, 45.0, 25.1, 11);
INSERT INTO public.moon VALUES (16, 'Vega I II', 'Second moon', false, true, 45.0, 25.2, 11);
INSERT INTO public.moon VALUES (17, 'Vega II I', 'Gas giant moon', false, true, 45.0, 25.3, 12);
INSERT INTO public.moon VALUES (18, 'Vega II II', 'Second moon', false, true, 45.0, 25.4, 12);
INSERT INTO public.moon VALUES (19, 'Vega II III', 'Third moon', false, true, 45.0, 25.5, 12);
INSERT INTO public.moon VALUES (20, 'Earth II', 'Hypothetical second moon of Earth', false, true, 45.0, 0.4, 2);
INSERT INTO public.moon VALUES (21, 'Mercury II', 'Hypothetical second moon of Mercury', false, true, 45.0, 0.2, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Closest planet to the Sun', false, true, 45.4, 0.0, 0, 1);
INSERT INTO public.planet VALUES (2, 'Earth', 'Home planet of humans', true, true, 45.4, 0.0, 1, 1);
INSERT INTO public.planet VALUES (3, 'Proxima b', 'Potentially habitable exoplanet', false, true, 45.0, 40.0, 0, 2);
INSERT INTO public.planet VALUES (4, 'Proxima c', 'Outer exoplanet in the system', false, true, 45.0, 40.0, 0, 2);
INSERT INTO public.planet VALUES (5, 'Sirius I', 'Hypothetical planet around Sirius', false, true, 24.2, 250.0, 2, 3);
INSERT INTO public.planet VALUES (6, 'Sirius II', 'Second hypothetical planet', false, true, 24.2, 250.0, 1, 3);
INSERT INTO public.planet VALUES (7, 'Betelgeuse I', 'Gas giant orbiting Betelgeuse', false, true, 88.0, 430.0, 3, 4);
INSERT INTO public.planet VALUES (8, 'Betelgeuse II', 'Ice giant orbiting Betelgeuse', false, true, 88.0, 430.0, 1, 4);
INSERT INTO public.planet VALUES (9, 'Rigel I', 'Rocky planet orbiting Rigel', false, true, 92.0, 500.0, 0, 5);
INSERT INTO public.planet VALUES (10, 'Rigel II', 'Gas giant orbiting Rigel', false, true, 92.0, 500.0, 2, 5);
INSERT INTO public.planet VALUES (11, 'Vega I', 'Potentially habitable planet', false, true, 45.0, 25.0, 1, 6);
INSERT INTO public.planet VALUES (12, 'Vega II', 'Gas giant orbiting Vega', false, true, 45.0, 25.0, 3, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Central star of the Solar System', true, true, 46.0, 'Terrestrial, Gas Giant', 0.0, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Nearest star to the Sun in the Alpha Centauri system', false, true, 45.0, 'Terrestrial', 40.0, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in the night sky', false, true, 242.0, 'Gas Giant', 250.0, 2);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant in Orion constellation', false, true, 88.0, 'Gas Giant', 430.0, 3);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue supergiant in Orion constellation', false, true, 92.0, 'Terrestrial', 500.0, 4);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star in the Lyra constellation', false, true, 45.0, 'Terrestrial, Gas Giant', 25.0, 5);


--
-- Name: atmosphere_atmosphere_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.atmosphere_atmosphere_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: atmosphere atmosphere_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.atmosphere
    ADD CONSTRAINT atmosphere_name_key UNIQUE (name);


--
-- Name: atmosphere atmosphere_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.atmosphere
    ADD CONSTRAINT atmosphere_pkey PRIMARY KEY (atmosphere_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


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

