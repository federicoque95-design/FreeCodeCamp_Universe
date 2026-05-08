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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    distance_in_mly numeric(10,3),
    discovered_year integer,
    size_in_kly integer,
    age_in_billions_of_years numeric(10,2),
    galaxy_type_id integer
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    diameter_km numeric(10,2),
    has_atmosphere boolean,
    avg_temperature_k integer,
    discovered_year integer,
    moon_type_id integer NOT NULL,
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
-- Name: moon_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_type (
    moon_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.moon_type OWNER TO freecodecamp;

--
-- Name: moon_type_moon_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_type_moon_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_type_moon_type_id_seq OWNER TO freecodecamp;

--
-- Name: moon_type_moon_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_type_moon_type_id_seq OWNED BY public.moon_type.moon_type_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_type_id integer,
    planet_age_mlns integer,
    diameter_k_km numeric(10,2),
    max_temperature_in_k integer,
    min_temperature_in_k integer,
    might_have_life boolean,
    star_distance_au numeric(10,2),
    star_id integer,
    galaxy_id integer,
    discovered_year integer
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_age_in_millions_of_years integer,
    temperature_in_k integer,
    has_planets boolean,
    galaxy_id integer,
    star_type_id integer,
    discovered_year integer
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
-- Name: star_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_type (
    star_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.star_type OWNER TO freecodecamp;

--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_type_star_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_type_star_type_id_seq OWNER TO freecodecamp;

--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_type_star_type_id_seq OWNED BY public.star_type.star_type_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_type moon_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_type ALTER COLUMN moon_type_id SET DEFAULT nextval('public.moon_type_moon_type_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star_type star_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type ALTER COLUMN star_type_id SET DEFAULT nextval('public.star_type_star_type_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (2, 'galassia del triangolo', 3.000, 1654, 60, 12.00, 1);
INSERT INTO public.galaxy VALUES (3, 'messier 87', 55.000, 1781, 120, 13.00, 2);
INSERT INTO public.galaxy VALUES (4, 'messier 32', 2.500, 1749, 7, 10.00, 2);
INSERT INTO public.galaxy VALUES (5, 'girandola del sud', 15.000, 1752, 55, 11.00, 3);
INSERT INTO public.galaxy VALUES (6, 'grande nube di magellano', 0.160, 1519, 14, 14.00, 4);
INSERT INTO public.galaxy VALUES (7, 'piccola nube di magellano', 0.200, 1519, 7, 12.00, 4);
INSERT INTO public.galaxy VALUES (8, 'ngc 1300', 61.000, 1835, 110, 12.00, 3);
INSERT INTO public.galaxy VALUES (1, 'via lattea', 0.027, NULL, 100, 13.70, 3);
INSERT INTO public.galaxy VALUES (9, 'andromeda', 2.500, 964, 220, 10.00, 1);
INSERT INTO public.galaxy VALUES (10, 'girandola', 21.000, 1781, 170, 11.80, 1);
INSERT INTO public.galaxy VALUES (11, 'galassia vortice', 23.000, 1773, 76, 12.10, 1);
INSERT INTO public.galaxy VALUES (12, 'galassia di Bode', 11.800, 1774, 90, 13.20, 1);
INSERT INTO public.galaxy VALUES (13, 'ngc 1365', 56.000, 1826, 200, 12.00, 3);
INSERT INTO public.galaxy VALUES (14, 'condor', 212.000, 1835, 522, 5.00, 3);
INSERT INTO public.galaxy VALUES (15, 'messier 60', 57.000, 1779, 120, 12.50, 2);
INSERT INTO public.galaxy VALUES (16, 'ic 1101', 1040.000, 1790, 2000, 12.50, 2);
INSERT INTO public.galaxy VALUES (17, 'messier 49', 56.000, 1771, 150, 12.80, 2);
INSERT INTO public.galaxy VALUES (18, 'sombrero', 29.000, 1781, 50, 13.20, 5);
INSERT INTO public.galaxy VALUES (19, 'ngc 5866', 44.000, 1781, 60, 10.00, 5);
INSERT INTO public.galaxy VALUES (20, 'ngc 1023', 33.000, 1784, 60, 11.50, 5);
INSERT INTO public.galaxy VALUES (21, 'messier 84', 52.000, 1781, 110, 12.50, 5);
INSERT INTO public.galaxy VALUES (22, 'centaurus a', 12.000, 1826, 60, 13.00, 5);
INSERT INTO public.galaxy VALUES (23, 'ngc 4449', 12.000, 1784, 20, 10.00, 4);
INSERT INTO public.galaxy VALUES (24, 'galassia di Barnard', 1.600, 1884, 10, 12.50, 4);
INSERT INTO public.galaxy VALUES (25, 'ic 10', 2.200, 1887, 7, 11.00, 4);
INSERT INTO public.galaxy VALUES (26, 'ruota di carro', 500.000, 1941, 150, NULL, 6);
INSERT INTO public.galaxy VALUES (27, 'antenne', 65.000, 1785, 100, 12.00, 6);
INSERT INTO public.galaxy VALUES (28, 'galassia sigaro', 12.000, 1774, 38, 13.00, 6);
INSERT INTO public.galaxy VALUES (29, 'galassia girino', 420.000, 1894, 280, 12.50, 6);
INSERT INTO public.galaxy VALUES (30, 'ngc 4676', 290.000, 1785, 100, 12.00, 6);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'galassie a spirale', 'Disco rotante con bracci curvi e molta polvere/gas');
INSERT INTO public.galaxy_type VALUES (2, 'galassie ellittiche', 'Forma a sferoide, povera di gas, stelle vecchie');
INSERT INTO public.galaxy_type VALUES (3, 'galassie a spirale barrata', 'Simile alla spirale, ma i bracci partono da una barra centrale');
INSERT INTO public.galaxy_type VALUES (4, 'galassie irregolari', 'Senza forma definita, spesso frutto di collisioni galattiche');
INSERT INTO public.galaxy_type VALUES (5, 'galassie lenticolari', 'Via di mezzo: disco piatto ma senza bracci a spirale');
INSERT INTO public.galaxy_type VALUES (6, 'galassie peculiari e attive', 'Forme insolite o nuclei che emettono energia estrema');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'luna', 3475.00, false, 250, NULL, 1, 1);
INSERT INTO public.moon VALUES (2, 'phobos', 22.20, false, 233, 1877, 2, 2);
INSERT INTO public.moon VALUES (3, 'deimos', 12.40, false, 233, 1877, 2, 2);
INSERT INTO public.moon VALUES (4, 'metis', 43.00, false, 122, 1979, 1, 5);
INSERT INTO public.moon VALUES (5, 'adrastea', 12.00, false, 122, 1979, 1, 5);
INSERT INTO public.moon VALUES (6, 'amaltea', 167.00, false, 122, 1892, 1, 5);
INSERT INTO public.moon VALUES (7, 'tebe', 98.00, false, 124, 1979, 1, 5);
INSERT INTO public.moon VALUES (8, 'io', 3643.00, true, 130, 1610, 1, 5);
INSERT INTO public.moon VALUES (9, 'europa', 3121.00, true, 102, 1610, 1, 5);
INSERT INTO public.moon VALUES (10, 'ganimede', 5268.00, true, 110, 1610, 1, 5);
INSERT INTO public.moon VALUES (11, 'callisto', 4821.00, true, 134, 1610, 1, 5);
INSERT INTO public.moon VALUES (12, 'pan', 28.00, false, 78, 1990, 1, 10);
INSERT INTO public.moon VALUES (13, 'dafni', 8.00, false, 78, 2005, 1, 10);
INSERT INTO public.moon VALUES (14, 'prometeo', 86.00, false, 74, 1980, 1, 10);
INSERT INTO public.moon VALUES (15, 'pandora', 81.00, false, 74, 1980, 1, 10);
INSERT INTO public.moon VALUES (16, 'epimeteo', 113.00, false, 75, 1966, 3, 10);
INSERT INTO public.moon VALUES (17, 'giano', 179.00, false, 75, 1966, 3, 10);
INSERT INTO public.moon VALUES (18, 'mimas', 396.00, false, 64, 1789, 1, 10);
INSERT INTO public.moon VALUES (19, 'encelado', 504.00, true, 75, 1789, 1, 10);
INSERT INTO public.moon VALUES (20, 'teti', 1062.00, false, 86, 1684, 1, 10);
INSERT INTO public.moon VALUES (21, 'dione', 1122.00, true, 87, 1684, 1, 10);
INSERT INTO public.moon VALUES (22, 'rea', 1527.00, true, 76, 1672, 1, 10);
INSERT INTO public.moon VALUES (23, 'titano', 5150.00, true, 94, 1655, 1, 10);
INSERT INTO public.moon VALUES (24, 'iperione', 270.00, false, 93, 1848, 1, 10);
INSERT INTO public.moon VALUES (25, 'giapeto', 1469.00, false, 130, 1671, 1, 10);
INSERT INTO public.moon VALUES (26, 'febe', 213.00, false, 75, 1899, 2, 10);
INSERT INTO public.moon VALUES (27, 'cordelia', 40.00, false, 64, 1986, 1, 11);
INSERT INTO public.moon VALUES (28, 'ofelia', 43.00, false, 64, 1986, 1, 11);
INSERT INTO public.moon VALUES (29, 'puck', 162.00, false, 64, 1985, 1, 11);
INSERT INTO public.moon VALUES (30, 'miranda', 471.00, false, 60, 1948, 1, 11);
INSERT INTO public.moon VALUES (31, 'ariel', 1148.00, false, 58, 1851, 1, 11);
INSERT INTO public.moon VALUES (32, 'umbriel', 1169.00, false, 61, 1851, 1, 11);
INSERT INTO public.moon VALUES (33, 'titania', 1577.00, false, 60, 1781, 1, 11);
INSERT INTO public.moon VALUES (34, 'oberon', 1522.00, false, 61, 1787, 1, 11);
INSERT INTO public.moon VALUES (35, 'sycorax', 150.00, false, 60, 1997, 2, 11);
INSERT INTO public.moon VALUES (36, 'naiade', 66.00, false, 51, 1989, 1, 12);
INSERT INTO public.moon VALUES (37, 'despina', 150.00, false, 51, 1989, 1, 12);
INSERT INTO public.moon VALUES (38, 'galatea', 176.00, false, 51, 1989, 1, 12);
INSERT INTO public.moon VALUES (39, 'larissa', 194.00, false, 51, 1981, 1, 12);
INSERT INTO public.moon VALUES (40, 'proteo', 420.00, false, 51, 1989, 1, 12);
INSERT INTO public.moon VALUES (41, 'tritone', 2706.00, true, 38, 1864, 2, 12);
INSERT INTO public.moon VALUES (42, 'nereide', 340.00, false, 50, 1949, 2, 12);
INSERT INTO public.moon VALUES (43, 'neso', 60.00, false, 50, 2002, 2, 12);


--
-- Data for Name: moon_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_type VALUES (1, 'regolare', 'Orbita circolare e "ordinata"; formatasi insieme al pianeta madre');
INSERT INTO public.moon_type VALUES (2, 'irregolare', 'Orbita ellittica o inclinata; spesso un asteroide catturato in seguito');
INSERT INTO public.moon_type VALUES (3, 'co-orbitale', 'Due o più lune che condividono la stessa orbita senza scontrarsi');
INSERT INTO public.moon_type VALUES (4, 'pastore', 'Piccola luna che "guida" i detriti degli anelli, mantenendone i bordi netti');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'terra', 1, 4540, 12.70, 330, 184, true, 1.00, 20, 1, NULL);
INSERT INTO public.planet VALUES (2, 'marte', 1, 4500, 6.70, 293, 130, true, 1.52, 20, 1, NULL);
INSERT INTO public.planet VALUES (3, 'venere', 1, 4500, 12.10, 737, 737, false, 0.72, 20, 1, NULL);
INSERT INTO public.planet VALUES (4, 'mercurio', 1, 4500, 4.80, 700, 100, false, 0.39, 20, 1, NULL);
INSERT INTO public.planet VALUES (5, 'giove', 2, 4600, 139.80, 165, 112, false, 5.20, 20, 1, NULL);
INSERT INTO public.planet VALUES (10, 'saturno', 2, 4500, 116.40, 134, 84, false, 9.58, 20, 1, NULL);
INSERT INTO public.planet VALUES (14, 'wd 1856+068 b', 2, 5000, 130.00, 160, 160, false, 0.02, 39, 1, NULL);
INSERT INTO public.planet VALUES (16, 'proxima b', 4, 4800, 14.00, 234, 200, true, 0.05, 25, 1, NULL);
INSERT INTO public.planet VALUES (18, 'tau ceti e', 4, 5800, 22.00, 280, 260, true, 0.55, 27, 1, NULL);
INSERT INTO public.planet VALUES (6, 'trappist-1b', 1, 7600, 14.20, 400, 400, false, 0.01, 26, 1, 2016);
INSERT INTO public.planet VALUES (7, 'trappist-1c', 1, 7600, 13.90, 340, 340, false, 0.02, 26, 1, 2016);
INSERT INTO public.planet VALUES (8, 'kepler-186b', 1, 4000, 13.60, 550, 550, false, 0.03, 24, 1, 2014);
INSERT INTO public.planet VALUES (9, 'tau ceti b', 1, 5800, 15.00, 500, 500, false, 0.10, 27, 1, 2012);
INSERT INTO public.planet VALUES (13, 'epsilon eridani b', 2, 800, 160.00, 150, 150, false, 3.39, 29, 1, 2000);
INSERT INTO public.planet VALUES (15, 'polluce b', 2, 720, 150.00, 600, 600, false, 1.64, 13, 1, 2006);
INSERT INTO public.planet VALUES (11, 'urano', 3, 4500, 50.70, 76, 49, false, 19.22, 20, 1, 1781);
INSERT INTO public.planet VALUES (12, 'nettuno', 3, 4500, 49.20, 72, 55, false, 30.05, 20, 1, 1846);
INSERT INTO public.planet VALUES (17, 'kepler-186f', 4, 4000, 14.90, 200, 180, true, 0.43, 24, 1, 2014);
INSERT INTO public.planet VALUES (19, 'tau ceti f', 4, 5800, 23.00, 180, 170, false, 1.35, 27, 1, 2012);
INSERT INTO public.planet VALUES (20, 'kepler-186d', 5, 4000, 20.40, 390, 390, false, 0.08, 24, 1, 2014);
INSERT INTO public.planet VALUES (21, 'kepler-186e', 5, 4000, 17.50, 310, 310, false, 0.12, 24, 1, 2014);
INSERT INTO public.planet VALUES (22, '61 cigni ab', 5, 6000, 24.00, 250, 220, false, 1.00, 28, 1, 2018);
INSERT INTO public.planet VALUES (23, 'epsilon eridani c', 5, 800, 32.00, 50, 40, false, 40.00, 29, 1, 2021);
INSERT INTO public.planet VALUES (24, 'tau ceti g', 5, 5800, 21.00, 450, 450, false, 0.13, 27, 1, 2012);
INSERT INTO public.planet VALUES (25, 'trappist-1e', 6, 7600, 11.60, 251, 240, true, 0.03, 26, 1, 2017);
INSERT INTO public.planet VALUES (26, 'trappist-1f', 6, 7600, 13.30, 219, 200, true, 0.04, 26, 1, 2017);
INSERT INTO public.planet VALUES (27, 'trappist-1g', 6, 7600, 14.30, 198, 180, true, 0.05, 26, 1, 2017);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'pianeti terrestri', 'Mondi rocciosi e densi con una superficie solida');
INSERT INTO public.planet_type VALUES (2, 'giganti gassosi', 'Enormi mondi composti quasi interamente da idrogeno ed elio');
INSERT INTO public.planet_type VALUES (3, 'giganti ghiacciati', 'Grandi pianeti ricchi di elementi pesanti e "ghiacci" di acqua e metano');
INSERT INTO public.planet_type VALUES (4, 'super-terre', 'Pianeti rocciosi più massicci della Terra, ma meno dei giganti gassosi');
INSERT INTO public.planet_type VALUES (5, 'mini-nettuno', 'Più piccoli di Nettuno, possiedono un nucleo solido e spesse coltri di gas');
INSERT INTO public.planet_type VALUES (6, 'pianeti oceano', 'Mondi ipotetici interamente ricoperti da uno strato di acqua profondo chilometri');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (9, 'b324', 5, 18000, false, 2, 1, NULL);
INSERT INTO public.star VALUES (12, 'aldebaran', 6400, 3900, true, 1, 2, NULL);
INSERT INTO public.star VALUES (17, 'm32-v1', 10000, 3400, false, 4, 2, NULL);
INSERT INTO public.star VALUES (18, 'hd 33579', 10, 8000, false, 6, 2, NULL);
INSERT INTO public.star VALUES (19, 'ngc 346-6', 5, 35000, false, 7, 2, NULL);
INSERT INTO public.star VALUES (37, 'lmc-d1', NULL, 20000, false, 6, 4, NULL);
INSERT INTO public.star VALUES (38, 'smc-d1', NULL, 18000, false, 7, 4, NULL);
INSERT INTO public.star VALUES (39, 'wd 1856+068', 10000, 4700, true, 1, 4, NULL);
INSERT INTO public.star VALUES (1, 'betelgeuse', 10, 3500, false, 1, 1, NULL);
INSERT INTO public.star VALUES (2, 'rigel', 8, 12100, false, 1, 1, NULL);
INSERT INTO public.star VALUES (11, 'arturo', 7100, 4290, true, 1, 2, NULL);
INSERT INTO public.star VALUES (13, 'polluce', 700, 4660, true, 1, 2, NULL);
INSERT INTO public.star VALUES (14, 'capella', 500, 4900, false, 1, 2, NULL);
INSERT INTO public.star VALUES (15, 'gamma crucis', 2000, 3600, false, 1, 2, NULL);
INSERT INTO public.star VALUES (20, 'sole', 4600, 5778, true, 1, 3, NULL);
INSERT INTO public.star VALUES (21, 'sirio a', 200, 9940, false, 1, 3, NULL);
INSERT INTO public.star VALUES (22, 'alpha centauri a', 5400, 5790, false, 1, 3, NULL);
INSERT INTO public.star VALUES (23, 'vega', 450, 9600, false, 1, 3, NULL);
INSERT INTO public.star VALUES (28, '61 cigni a', 6000, 4500, false, 1, 3, 1753);
INSERT INTO public.star VALUES (16, 'mira', 6000, 3000, false, 1, 2, 1596);
INSERT INTO public.star VALUES (3, 's doradus', 4, 20000, false, 6, 1, 1897);
INSERT INTO public.star VALUES (4, 'r136a1', 1, 50000, false, 6, 1, 1980);
INSERT INTO public.star VALUES (5, 'woh g64', 5, 3200, false, 6, 1, 1970);
INSERT INTO public.star VALUES (6, 'hd 5980', 3, 45000, false, 7, 1, 1977);
INSERT INTO public.star VALUES (7, 'af andromedae', 10, 15000, false, 9, 1, 1925);
INSERT INTO public.star VALUES (8, 'm31-rv', NULL, 3500, false, 9, 1, 1988);
INSERT INTO public.star VALUES (10, 'v1 cefeide', 50, 6000, false, 9, 1, 1923);
INSERT INTO public.star VALUES (24, 'kepler-186', 4000, 3780, true, 1, 3, 2014);
INSERT INTO public.star VALUES (25, 'proxima centauri', 4800, 3040, true, 1, 3, 1915);
INSERT INTO public.star VALUES (26, 'trappist-1', 7600, 2560, true, 1, 3, 1999);
INSERT INTO public.star VALUES (27, 'tau ceti', 5800, 5340, true, 1, 3, 1756);
INSERT INTO public.star VALUES (29, 'epsilon eridani', 800, 5080, true, 1, 3, 1801);
INSERT INTO public.star VALUES (30, 'sirio b', 200, 25200, false, 1, 4, 1862);
INSERT INTO public.star VALUES (31, 'procione b', 1300, 7740, false, 1, 4, 1896);
INSERT INTO public.star VALUES (32, 'stella di van maanen', 10000, 6220, false, 1, 4, 1917);
INSERT INTO public.star VALUES (33, 'stein 2051 b', 800, 7100, false, 1, 4, 1916);
INSERT INTO public.star VALUES (34, 'lp 145-141', 500, 8500, false, 1, 4, 1950);
INSERT INTO public.star VALUES (35, 'wd 1145+017', NULL, 15900, true, 1, 4, 2015);
INSERT INTO public.star VALUES (36, 'g29-38', 500, 11800, false, 1, 4, 1987);


--
-- Data for Name: star_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_type VALUES (1, 'supergiganti', 'Stelle colossali e luminosissime a fine vita; esploderanno in supernovae');
INSERT INTO public.star_type VALUES (2, 'giganti', 'Stelle espanse e luminose che hanno esaurito idrogeno nel nucleo');
INSERT INTO public.star_type VALUES (3, 'sequenza principale', 'Stelle nel pieno della vita che fondono idrogeno');
INSERT INTO public.star_type VALUES (4, 'nane bianche', 'Nuclei densi e caldi rimasti dopo la morte di stelle di piccola massa');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 30, true);


--
-- Name: galaxy_type_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_type_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 43, true);


--
-- Name: moon_type_moon_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_type_moon_type_id_seq', 4, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 27, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 7, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 39, true);


--
-- Name: star_type_star_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_type_star_type_id_seq', 4, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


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
-- Name: galaxy_type galaxy_type_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_unique UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: moon_type moon_type_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_type
    ADD CONSTRAINT moon_type_name_unique UNIQUE (name);


--
-- Name: moon_type moon_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_type
    ADD CONSTRAINT moon_type_pkey PRIMARY KEY (moon_type_id);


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
-- Name: planet_type planet_type__name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type__name_unique UNIQUE (name);


--
-- Name: planet_type planet_type_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_unique UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: star_type star_type_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_type_name_unique UNIQUE (name);


--
-- Name: star_type star_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_type
    ADD CONSTRAINT star_type_pkey PRIMARY KEY (star_type_id);


--
-- Name: galaxy galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: moon moon_moon_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_type_id_fkey FOREIGN KEY (moon_type_id) REFERENCES public.moon_type(moon_type_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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
-- Name: star star_star_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_type_id_fkey FOREIGN KEY (star_type_id) REFERENCES public.star_type(star_type_id);


--
-- PostgreSQL database dump complete
--

