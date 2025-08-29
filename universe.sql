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
-- Name: chemical_element; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.chemical_element (
    chemical_element_id integer NOT NULL,
    name character varying(70) NOT NULL,
    symbol text NOT NULL
);


ALTER TABLE public.chemical_element OWNER TO freecodecamp;

--
-- Name: chemical_element_chemical_element_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.chemical_element_chemical_element_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chemical_element_chemical_element_id_seq OWNER TO freecodecamp;

--
-- Name: chemical_element_chemical_element_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.chemical_element_chemical_element_id_seq OWNED BY public.chemical_element.chemical_element_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    galaxy_shape text,
    volume_in_cubic_lightyears numeric(10,2)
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    had_visitors boolean NOT NULL,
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
    name character varying(30) NOT NULL,
    description text,
    diameter_in_km integer,
    has_life boolean NOT NULL,
    had_visitors boolean NOT NULL,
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
    name character varying(30) NOT NULL,
    color character varying(30) NOT NULL,
    mass_in_ru_earth integer,
    distance_from_earth_lightyears integer,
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
-- Name: chemical_element chemical_element_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.chemical_element ALTER COLUMN chemical_element_id SET DEFAULT nextval('public.chemical_element_chemical_element_id_seq'::regclass);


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
-- Data for Name: chemical_element; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.chemical_element VALUES (1, 'Hydrogen', 'H');
INSERT INTO public.chemical_element VALUES (2, 'Oxygen', 'O');
INSERT INTO public.chemical_element VALUES (3, 'Carbon', 'C');
INSERT INTO public.chemical_element VALUES (4, 'Nitrogen', 'N');
INSERT INTO public.chemical_element VALUES (5, 'Helium', 'He');
INSERT INTO public.chemical_element VALUES (6, 'Iron', 'Fe');
INSERT INTO public.chemical_element VALUES (7, 'Gold', 'Au');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Barred Spiral', 850000.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Unbarred Spiral', 1000000.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Loose Spiral', 500000.00);
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Elliptical', 'Elliptical', 1200000.00);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'Grand-Design Spiral', 450000.00);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Elliptical/Spiral Hybrid', 'Elliptical with prominent disk', 600000.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 'Earth s only natural satellite, also known as the Moon.', false, true, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'One of Mars s two moons, a small and irregularly shaped body.', false, false, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The second and smaller moon of Mars, also irregularly shaped.', false, false, 2);
INSERT INTO public.moon VALUES (4, 'Io', 'A highly active moon of Jupiter, with hundreds of volcanoes.', false, false, 4);
INSERT INTO public.moon VALUES (5, 'Europa', 'Jupiter s moon, known for its icy surface and potential sub-surface ocean.', false, false, 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the Solar System, orbiting Jupiter.', false, false, 4);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Jupiter s fourth largest moon, characterized by its ancient surface.', false, false, 4);
INSERT INTO public.moon VALUES (8, 'Titan', 'Saturn s largest moon, with a thick nitrogen-rich atmosphere and lakes of methane.', false, false, 5);
INSERT INTO public.moon VALUES (9, 'Rhea', 'One of Saturn s moons, with a mostly icy surface and rings.', false, false, 5);
INSERT INTO public.moon VALUES (10, 'Enceladus', 'A moon of Saturn with geysers that suggest a subsurface ocean.', false, false, 5);
INSERT INTO public.moon VALUES (11, 'Mimas', 'A moon of Saturn known for the large impact crater on its surface, called the "Death Star" crater.', false, false, 5);
INSERT INTO public.moon VALUES (12, 'Ariel', 'One of the moons of Uranus, with a surface marked by canyons and ridges.', false, false, 7);
INSERT INTO public.moon VALUES (13, 'Titania', 'The largest moon of Uranus, characterized by a mixture of rock and ice.', false, false, 7);
INSERT INTO public.moon VALUES (14, 'Miranda', 'A small moon of Uranus with a strange surface of canyons and ridges.', false, false, 7);
INSERT INTO public.moon VALUES (15, 'Phoebe', 'An irregularly shaped moon of Saturn, thought to be a captured object from the Kuiper Belt.', false, false, 5);
INSERT INTO public.moon VALUES (16, 'Iapetus', 'A moon of Saturn with a two-tone coloration, dark on one side and light on the other.', false, false, 5);
INSERT INTO public.moon VALUES (17, 'Triton', 'The largest moon of Neptune, with a retrograde orbit and active geysers.', false, false, 8);
INSERT INTO public.moon VALUES (18, 'Nereid', 'A moon of Neptune, known for its highly elliptical orbit.', false, false, 8);
INSERT INTO public.moon VALUES (19, 'Charon', 'The largest moon of Pluto, with a surface marked by craters and valleys.', false, false, 12);
INSERT INTO public.moon VALUES (20, 'Charonron', 'A massive moon of Pluto, half the size of the dwarf planet itself.', false, false, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'The third planet from the Sun, home to humanity and abundant life.', 12742, true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'The fourth planet from the Sun, known for its red appearance and ancient riverbeds.', 6779, false, false, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Second planet from the Sun, covered with clouds and extremely hot surface.', 12104, false, false, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 'The largest planet in the Solar System, known for its Great Red Spot.', 139820, false, false, 1);
INSERT INTO public.planet VALUES (5, 'Saturn', 'Famous for its beautiful ring system and numerous moons.', 116460, false, false, 1);
INSERT INTO public.planet VALUES (6, 'Mercury', 'The closest planet to the Sun, with extreme temperature fluctuations.', 4879, false, false, 1);
INSERT INTO public.planet VALUES (7, 'Alpha Centauri b', 'Exoplanet orbiting the star Alpha Centauri A, potentially habitable.', 12750, true, false, 2);
INSERT INTO public.planet VALUES (8, 'Kepler-452b', 'An exoplanet located in the "habitable zone" of its star.', 13000, true, false, 3);
INSERT INTO public.planet VALUES (9, 'Gliese 581g', 'Potentially habitable exoplanet in the Gliese 581 system.', 11000, true, false, 4);
INSERT INTO public.planet VALUES (10, 'HD 189733b', 'A hot Jupiter-like exoplanet, known for its harsh weather patterns.', 130000, false, false, 5);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1d', 'A rocky planet orbiting the star TRAPPIST-1, with potential for liquid water.', 10500, true, false, 6);
INSERT INTO public.planet VALUES (12, 'LHS 1140 b', 'A super-Earth located in the constellation of Cetus, with potential atmosphere.', 15000, true, false, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow', 333000, 0, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red', 123000, 4, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 'White', 203000, 8, 1);
INSERT INTO public.star VALUES (4, 'Alpha Andromedae', 'Blue-White', 315000, 97, 2);
INSERT INTO public.star VALUES (5, 'M87*', 'Yellow-White', 489000, 53000000, 4);
INSERT INTO public.star VALUES (6, 'TRI-102', 'Blue', 298000, 3000, 3);


--
-- Name: chemical_element_chemical_element_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.chemical_element_chemical_element_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: chemical_element chemical_element_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.chemical_element
    ADD CONSTRAINT chemical_element_pkey PRIMARY KEY (chemical_element_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: chemical_element uniquenamechemicalelement; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.chemical_element
    ADD CONSTRAINT uniquenamechemicalelement UNIQUE (name);


--
-- Name: galaxy uniquenamegalaxy; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uniquenamegalaxy UNIQUE (name);


--
-- Name: moon uniquenamemoon; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uniquenamemoon UNIQUE (name);


--
-- Name: planet uniquenameplanet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uniquenameplanet UNIQUE (name);


--
-- Name: star uniquenamestar; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uniquenamestar UNIQUE (name);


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

