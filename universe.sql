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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    total_mass_kg numeric(10,2),
    number_of_asteroids integer,
    is_observed boolean NOT NULL,
    has_ceres boolean NOT NULL
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50) NOT NULL,
    distance_from_earth numeric(15,2),
    diameter_light_years integer,
    is_spiral boolean NOT NULL,
    has_black_hole boolean NOT NULL,
    age_billions_years numeric(5,2)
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
    planet_id integer NOT NULL,
    diameter_km integer,
    orbital_period_days numeric(10,2),
    is_spherical boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    surface_composition text,
    distance_from_planet_km numeric(10,2)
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
    star_id integer NOT NULL,
    planet_type character varying(30) NOT NULL,
    mass_earth_units numeric(10,2),
    radius_earth_units numeric(8,2),
    orbital_period_days numeric(10,2),
    is_habitable boolean NOT NULL,
    has_rings boolean NOT NULL,
    atmosphere_composition text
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
    galaxy_id integer NOT NULL,
    spectral_type character varying(20) NOT NULL,
    mass_solar_units numeric(8,2),
    temperature_kelvin integer,
    is_visible_to_naked_eye boolean NOT NULL,
    has_planet boolean NOT NULL,
    luminosity_solar_units numeric(10,2)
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
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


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
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'main belt', 1, 12.15, 123, true, false);
INSERT INTO public.asteroid_belt VALUES (2, 'kuiper belt', 2, 1.25, 58520, false, true);
INSERT INTO public.asteroid_belt VALUES (3, 'otor', 1, 2.32, 232323, false, true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 'spiral', 0.00, 100, true, true, 13.20);
INSERT INTO public.galaxy VALUES (2, 'andromeda', 'spiral', 253.00, 12, true, true, 10.00);
INSERT INTO public.galaxy VALUES (3, 'triangulum', 'spiral', 123.00, 123, true, true, 10.20);
INSERT INTO public.galaxy VALUES (4, 'sombrero', 'spiral', 528.00, 456, true, true, 15.30);
INSERT INTO public.galaxy VALUES (5, 'whirpol', 'spiral', 522.00, 98798, true, true, 10.20);
INSERT INTO public.galaxy VALUES (6, 'centaurus a', 'elipcitalc', 15.00, 851, false, true, 12.20);
INSERT INTO public.galaxy VALUES (7, 'large magelic', 'irregular', 132.00, 545, false, false, 12.20);
INSERT INTO public.galaxy VALUES (8, 'small magleic', 'irregular', 123.00, 231, false, false, 11.20);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', 1, 2, 3.30, true, false, 'silicate', 12.00);
INSERT INTO public.moon VALUES (2, 'photos', 2, 5, 5.20, false, false, 'caebrd', 12.00);
INSERT INTO public.moon VALUES (3, 'deimos', 2, 5, 6.70, false, true, 'sad', 123.00);
INSERT INTO public.moon VALUES (4, 'Io', 1, 4, 5.40, true, true, 'carbones', 2134.00);
INSERT INTO public.moon VALUES (5, 'Eurpoa', 3, 4, 56.70, false, false, 'asdas', 123.00);
INSERT INTO public.moon VALUES (6, 'ganymade', 3, 5, 6.70, true, true, 'asd', 213.00);
INSERT INTO public.moon VALUES (7, 'gallysto', 4, 6, 7.80, true, false, 'SFDsa445', 4545.00);
INSERT INTO public.moon VALUES (8, 'titan', 2, 4, 5.60, true, false, 'qwe', 123.00);
INSERT INTO public.moon VALUES (9, 'reha', 3, 4, 7.60, true, false, 'asd', 65.00);
INSERT INTO public.moon VALUES (10, 'iapethus', 3, 4, 56.70, false, true, 'ER', 4.00);
INSERT INTO public.moon VALUES (11, 'dione', 3, 7, 98.70, false, true, 'tr', 34.00);
INSERT INTO public.moon VALUES (12, 'tethys', 4, 5, 67.80, false, true, 'wather', 89.00);
INSERT INTO public.moon VALUES (13, 'encelaudus', 4, 6, 78.00, false, true, '23sfd', 343.00);
INSERT INTO public.moon VALUES (14, 'miranda', 3, 5, 67.80, false, true, 'etret', 9.00);
INSERT INTO public.moon VALUES (15, 'Ariel', 4, 67, 8.80, true, false, 'ass', 8.00);
INSERT INTO public.moon VALUES (16, 'Umbriel', 5, 9, 9.80, false, true, 'SDSd', 67.00);
INSERT INTO public.moon VALUES (17, 'Titania', 3, 5, 6.60, false, true, 'DFR', 123.00);
INSERT INTO public.moon VALUES (18, 'oberon', 2, 8, 9.20, true, false, 'ASAS', 123.00);
INSERT INTO public.moon VALUES (19, 'triton', 3, 4, 56.70, false, true, 'ER', 5.00);
INSERT INTO public.moon VALUES (20, 'nereid', 3, 6, 9.00, false, true, 'water', 23.00);
INSERT INTO public.moon VALUES (21, 'larisa', 4, 5, 67.80, false, true, 'EER', 23.00);
INSERT INTO public.moon VALUES (22, 'proteus', 1, 4, 6.70, true, true, 'ice', 213.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'mercury', 1, 'terrestial', 0.25, 0.54, 1.25, false, false, 'M Atmos');
INSERT INTO public.planet VALUES (2, 'venus', 1, 'terrestial', 0.84, 0.99, 257.25, false, false, 'CO R8');
INSERT INTO public.planet VALUES (3, 'earth', 1, 'terrestial', 0.85, 0.55, 0.55, true, false, '1231');
INSERT INTO public.planet VALUES (4, 'mars', 1, 'terrestial', 85.25, 2.50, 2.50, false, false, 'TG5');
INSERT INTO public.planet VALUES (5, 'jupiter', 1, 'gas giant', 0.20, 5.60, 363.30, false, false, 'EDR4');
INSERT INTO public.planet VALUES (6, 'saturn', 1, 'Gas Giant', 36.25, 2.30, 5.60, false, true, 'TG6');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant', 2.50, 9.30, 84.80, true, false, 'uknow');
INSERT INTO public.planet VALUES (8, 'neptune', 1, 'ice gian', 8.90, 7.50, 2.54, false, false, '5.2');
INSERT INTO public.planet VALUES (9, 'proxima b', 2, 'terrestial', 1.50, 8.10, 9.60, true, false, 'uknow');
INSERT INTO public.planet VALUES (10, 'proxima c', 2, 'gast ian', 7.30, 9.30, 4.10, false, false, 'unknow');
INSERT INTO public.planet VALUES (11, 'alpha', 3, 'terrestial', 4.50, 8.30, 6.30, false, false, 'unknow');
INSERT INTO public.planet VALUES (12, 'barbardsh', 2, 'terrestial', 1.20, 8.60, 2.90, true, false, 'unknow');
INSERT INTO public.planet VALUES (13, 'luythe', 4, 'terrestial', 2.50, 9.60, 9.30, true, false, 'uknow');
INSERT INTO public.planet VALUES (14, 'glyse 58', 4, 'terrstial', 6.30, 8.90, 7.20, true, false, '2.52');
INSERT INTO public.planet VALUES (15, 'glyse 59', 3, 'terrestial', 3.60, 8.50, 1.90, false, false, 'uknow');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'AS2', 1.20, 587, true, true, 1.20);
INSERT INTO public.star VALUES (2, 'sirius', 1, 'AS2', 2.02, 45, true, false, 23.00);
INSERT INTO public.star VALUES (3, 'Alpha centauri', 1, 'FR3', 2.50, 21, true, true, 1.52);
INSERT INTO public.star VALUES (4, 'beteguese', 1, 'QWE1', 20.20, 123, true, false, 123123.00);
INSERT INTO public.star VALUES (5, 'rigel', 1, 'QWE2', 12.32, 2321, true, false, 13123.00);
INSERT INTO public.star VALUES (6, 'proxima', 1, 'SW', 0.21, 545, false, true, 0.20);
INSERT INTO public.star VALUES (7, 'vega', 1, 'AC', 121.21, 123123, true, false, 40.12);
INSERT INTO public.star VALUES (8, 'altair', 1, 'AW4', 1.85, 123123, true, false, 10.26);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

