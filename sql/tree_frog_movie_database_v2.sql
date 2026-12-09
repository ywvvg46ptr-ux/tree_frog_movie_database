/*
Tree Frog Movie Database
Create database and populate database script
*/

/*
Drop existing and recreate database
*/

DROP DATABASE IF EXISTS tree_frog_movie_database;
CREATE DATABASE tree_frog_movie_database;
USE tree_frog_movie_database;

/*
TABLES
- person
- movie
- genre
- reviewer
- award
- movie_credit
- movie_genre
- rating
- award_win
*/

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE person
*/

CREATE TABLE person (
    person_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(20),
    birth_date DATE,
    birth_city VARCHAR(100)
);

CREATE INDEX idx_person_name
    ON person(last_name, first_name);

-- -----------------------------------------------------------------------------------------

/*
CREATE TABLE movie
*/
CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    release_year YEAR
);

CREATE INDEX idx_movie_title
    ON movie(title);

CREATE INDEX idx_release_year
    ON movie(release_year);

-- -----------------------------------------------------------------------------------------

/*
CREATE TABLE genre
*/

CREATE TABLE genre (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL,
    UNIQUE (genre_name)
);

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE reviewer
*/

CREATE TABLE reviewer (
    reviewer_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(45) NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    reviewer_type VARCHAR(20),
    UNIQUE (username)
);


-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE award
*/

CREATE TABLE award (
    award_id INT AUTO_INCREMENT PRIMARY KEY,
    ceremony_name VARCHAR(100) NOT NULL,
    category_name VARCHAR(100) NOT NULL
);

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE movie_credit
This is a junction table between movie and credit tables
*/

CREATE TABLE movie_credit (
    person_id INT NOT NULL,
    movie_id INT NOT NULL,
    role VARCHAR(45) NOT NULL,

    PRIMARY KEY (person_id, movie_id, role),

    CONSTRAINT fk_credit_person
        FOREIGN KEY (person_id)
        REFERENCES person(person_id),

    CONSTRAINT fk_credit_movie
        FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id)
);

CREATE INDEX idx_credit_movie
    ON movie_credit(movie_id);

CREATE INDEX idx_credit_role
    ON movie_credit(role);

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE movie_genre
This is a junction table between movie and genre
*/

CREATE TABLE movie_genre (
    movie_id INT NOT NULL,
    genre_id INT NOT NULL,

    PRIMARY KEY (movie_id, genre_id),

    CONSTRAINT fk_mg_movie
        FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id),

    CONSTRAINT fk_mg_genre
        FOREIGN KEY (genre_id)
        REFERENCES genre(genre_id)
);

CREATE INDEX idx_mg_genre
    ON movie_genre(genre_id);

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE rating
This is a junction table between review and movie
*/

CREATE TABLE rating (
    reviewer_id INT NOT NULL,
    movie_id INT NOT NULL,
    score INT,
    rating_date DATE,

    PRIMARY KEY (reviewer_id, movie_id),

    CONSTRAINT fk_rating_reviewer
        FOREIGN KEY (reviewer_id)
        REFERENCES reviewer(reviewer_id),

    CONSTRAINT fk_rating_movie
        FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id),

    CONSTRAINT chk_rating_score
        CHECK (score BETWEEN 1 AND 10)
);

CREATE INDEX idx_rating_movie
    ON rating(movie_id);

-- -----------------------------------------------------------------------------------------
/*
CREATE TABLE award_win (...);
*/

CREATE TABLE award_win (
    award_win_id INT AUTO_INCREMENT PRIMARY KEY,
    award_id INT NOT NULL,
    movie_id INT NOT NULL,
    person_id INT NULL,
    award_year YEAR,

    CONSTRAINT fk_win_award
        FOREIGN KEY (award_id)
        REFERENCES award(award_id),

    CONSTRAINT fk_win_movie
        FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id),

    CONSTRAINT fk_win_person
        FOREIGN KEY (person_id)
        REFERENCES person(person_id)
);

CREATE INDEX idx_win_award
    ON award_win(award_id);

CREATE INDEX idx_win_movie
    ON award_win(movie_id);

CREATE INDEX idx_win_person
    ON award_win(person_id);

CREATE INDEX idx_win_year
    ON award_win(award_year);

-- -----------------------------------------------------------------------------------------


/*
DATA
Populate the tables with data
*/

-- -----------------------------------------------------------------------------------------
/*
INSERT INTO genre
*/

INSERT INTO genre (genre_id, genre_name)
VALUES
(1,'Drama'),
(2,'Action'),
(3,'Adventure'),
(4,'Biography'),
(5,'Crime'),
(6,'Fantasy'),
(7,'History'),
(8,'Mystery'),
(9,'Romance'),
(10,'Science Fiction'),
(11,'Thriller'),
(12,'War'),
(13,'Comedy'),
(14,'Musical'),
(15,'Western');

-- -----------------------------------------------------------------------------------------
/*
INSERT INTO movie
*/

INSERT INTO movie (movie_id,title,release_year)
VALUES
(1,'Wings',1927),
(2,'Casablanca',1942),
(3,'The Godfather',1972),
(4,'The Sting',1973),
(5,'Rocky',1976),
(6,'Kramer vs. Kramer',1979),
(7,'Gandhi',1982),
(8,'Amadeus',1984),
(9,'Platoon',1986),
(10,'Rain Man',1988),
(11,'Dances with Wolves',1990),
(12,'Schindler''s List',1993),
(13,'Forrest Gump',1994),
(14,'Braveheart',1995),
(15,'Titanic',1997),
(16,'American Beauty',1999),
(17,'Gladiator',2000),
(18,'A Beautiful Mind',2001),
(19,'Chicago',2002),
(20,'The Lord of the Rings: The Return of the King',2003),
(21,'Million Dollar Baby',2004),
(22,'The Departed',2006),
(23,'The Hurt Locker',2008),
(24,'The King''s Speech',2010),
(25,'Argo',2012),
(26,'Spotlight',2015),
(27,'Moonlight',2016),
(28,'Parasite',2019),
(29,'Everything Everywhere All at Once',2022),
(30,'Oppenheimer',2023);
-- -----------------------------------------------------------------------------------------
/*
INSERT INTO person
*/

INSERT INTO person
(person_id,first_name,last_name,birth_date,birth_city)
VALUES
(1,'Marlon','Brando','1924-04-03','Omaha'),
(2,'Al','Pacino','1940-04-25','New York'),
(3,'Francis Ford','Coppola','1939-04-07','Detroit'),
(4,'Sylvester','Stallone','1946-07-06','New York'),
(5,'Robert','Redford','1936-08-18','Santa Monica'),
(6,'Paul','Newman','1925-01-26','Cleveland'),
(7,'Ben','Kingsley','1943-12-31','Yorkshire'),
(8,'Richard','Attenborough','1923-08-29','Cambridge'),
(9,'Tom','Hulce','1953-12-06','Detroit'),
(10,'Milos','Forman','1932-02-18','Caslav'),
(11,'Tom','Cruise','1962-07-03','Syracuse'),
(12,'Steven','Spielberg','1946-12-18','Cincinnati'),
(13,'Tom','Hanks','1956-07-09','Concord'),
(14,'Robin','Wright','1966-04-08','Dallas'),
(15,'Mel','Gibson','1956-01-03','Peekskill'),
(16,'Leonardo','DiCaprio','1974-11-11','Los Angeles'),
(17,'Kate','Winslet','1975-10-05','Reading'),
(18,'James','Cameron','1954-08-16','Kapuskasing'),
(19,'Kevin','Spacey','1959-07-26','South Orange'),
(20,'Russell','Crowe','1964-04-07','Wellington'),
(21,'Ridley','Scott','1937-11-30','South Shields'),
(22,'Ron','Howard','1954-03-01','Duncan'),
(23,'Jennifer','Connelly','1970-12-12','Cairo'),
(24,'Martin','Scorsese','1942-11-17','New York'),
(25,'Kathryn','Bigelow','1951-11-27','San Carlos'),
(26,'Colin','Firth','1960-09-10','Grayshott'),
(27,'Ben','Affleck','1972-08-15','Berkeley'),
(28,'Bong','Joon-ho','1969-09-14','Daegu'),
(29,'Michelle','Yeoh','1962-08-06','Ipoh'),
(30,'Christopher','Nolan','1970-07-30','London');

-- -----------------------------------------------------------------------------------------
/*
INSERT INTO reviewer
*/

INSERT INTO reviewer
(reviewer_id,username,first_name,last_name,reviewer_type)
VALUES
(1,'critic01','Roger','Adams','Critic'),
(2,'critic02','Susan','Bell','Critic'),
(3,'critic03','Mark','Carter','Critic'),
(4,'critic04','Emily','Davis','Critic'),
(5,'critic05','John','Evans','Critic'),
(6,'fan01','Ryan','Ford','Audience'),
(7,'fan02','Sara','Green','Audience'),
(8,'fan03','Mike','Hall','Audience'),
(9,'fan04','Laura','Irwin','Audience'),
(10,'fan05','Chris','Jones','Audience'),
(11,'review11','Amy','King','Audience'),
(12,'review12','David','Lee','Audience'),
(13,'review13','Brian','Moore','Audience'),
(14,'review14','Nancy','Nash','Audience'),
(15,'review15','Paul','Owens','Audience'),
(16,'review16','Alex','Perez','Audience'),
(17,'review17','Linda','Quinn','Audience'),
(18,'review18','Sean','Reed','Audience'),
(19,'review19','Tina','Scott','Audience'),
(20,'review20','Victor','Turner','Audience'),
(21,'review21','Wendy','Underwood','Audience'),
(22,'review22','Peter','Vance','Audience'),
(23,'review23','Grace','White','Audience'),
(24,'review24','Sam','Young','Audience'),
(25,'review25','Karen','Zimmer','Audience'),
(26,'review26','Olivia','Brown','Audience'),
(27,'review27','Ethan','Clark','Audience'),
(28,'review28','Sophia','Lopez','Audience'),
(29,'review29','Noah','Walker','Audience'),
(30,'review30','Emma','Hill','Audience');


-- -----------------------------------------------------------------------------------------
/*
INSERT INTO award
*/
INSERT INTO award (award_id, ceremony_name, category_name)
VALUES
(1,'Academy Awards','Best Picture'),
(2,'Academy Awards','Best Director'),
(3,'Academy Awards','Best Actor'),
(4,'Academy Awards','Best Actress'),
(5,'Academy Awards','Best Supporting Actor'),
(6,'Academy Awards','Best Supporting Actress'),
(7,'Academy Awards','Best Original Screenplay'),
(8,'Academy Awards','Best Adapted Screenplay'),
(9,'Academy Awards','Best Cinematography'),
(10,'Academy Awards','Best Film Editing'),
(11,'Academy Awards','Best Original Score'),
(12,'Academy Awards','Best Visual Effects'),
(13,'Academy Awards','Best Production Design'),
(14,'Academy Awards','Best Costume Design'),
(15,'Academy Awards','Best Sound'),
(16,'Academy Awards','Best International Feature'),
(17,'Academy Awards','Best Animated Feature'),
(18,'Academy Awards','Best Documentary Feature'),
(19,'Academy Awards','Best Original Song'),
(20,'Academy Awards','Best Makeup and Hairstyling'),
(21,'Academy Awards','Best Writing'),
(22,'Academy Awards','Best Ensemble Cast'),
(23,'Academy Awards','Best Historical Drama'),
(24,'Academy Awards','Best War Film'),
(25,'Academy Awards','Best Biography Film'),
(26,'Academy Awards','Achievement in Filmmaking'),
(27,'Academy Awards','Outstanding Motion Picture'),
(28,'Academy Awards','Achievement in Directing'),
(29,'Academy Awards','Outstanding Lead Performance'),
(30,'Academy Awards','Outstanding Supporting Performance');

-- -----------------------------------------------------------------------------------------
/*
INSERT INTO movie_genre
*/

INSERT INTO movie_genre (movie_id, genre_id)
VALUES

-- Wings
(1,1),(1,9),(1,12),

-- Casablanca
(2,1),(2,9),(2,12),

-- The Godfather
(3,1),(3,5),

-- The Sting
(4,5),(4,13),

-- Rocky
(5,1),(5,4),

-- Kramer vs. Kramer
(6,1),

-- Gandhi
(7,4),(7,7),(7,1),

-- Amadeus
(8,4),(8,1),

-- Platoon
(9,12),(9,1),

-- Rain Man
(10,1),

-- Dances with Wolves
(11,15),(11,3),(11,1),

-- Schindler's List
(12,4),(12,7),(12,1),

-- Forrest Gump
(13,1),(13,9),

-- Braveheart
(14,7),(14,1),(14,2),

-- Titanic
(15,1),(15,9),

-- American Beauty
(16,1),

-- Gladiator
(17,2),(17,3),(17,1),

-- A Beautiful Mind
(18,4),(18,1),

-- Chicago
(19,14),(19,13),(19,1),

-- LOTR Return of the King
(20,6),(20,3),(20,2),

-- Million Dollar Baby
(21,1),

-- The Departed
(22,5),(22,11),(22,1),

-- The Hurt Locker
(23,12),(23,11),

-- The King's Speech
(24,4),(24,7),(24,1),

-- Argo
(25,1),(25,11),(25,7),

-- Spotlight
(26,1),(26,4),

-- Moonlight
(27,1),

-- Parasite
(28,1),(28,5),(28,11),

-- Everything Everywhere All at Once
(29,10),(29,13),(29,3),

-- Oppenheimer
(30,4),(30,7),(30,1);

-- -----------------------------------------------------------------------------------------
/*
INSERT INTO movie_credit
*/
INSERT INTO movie_credit (person_id, movie_id, role)
VALUES

-- Wings
(5,1,'Actor'),
(6,1,'Actor'),
(8,1,'Director'),

-- Casablanca
(5,2,'Actor'),
(6,2,'Actor'),
(8,2,'Director'),

-- The Godfather
(1,3,'Actor'),
(2,3,'Actor'),
(3,3,'Director'),

-- The Sting
(5,4,'Actor'),
(6,4,'Actor'),
(24,4,'Director'),

-- Rocky
(4,5,'Actor'),
(4,5,'Writer'),
(8,5,'Director'),

-- Kramer vs. Kramer
(13,6,'Actor'),
(14,6,'Actor'),
(22,6,'Director'),

-- Gandhi
(7,7,'Actor'),
(8,7,'Director'),
(8,7,'Producer'),

-- Amadeus
(9,8,'Actor'),
(10,8,'Director'),
(10,8,'Producer'),

-- Platoon
(20,9,'Actor'),
(24,9,'Director'),
(24,9,'Writer'),

-- Rain Man
(11,10,'Actor'),
(13,10,'Actor'),
(22,10,'Director'),

-- Dances with Wolves
(19,11,'Actor'),
(19,11,'Director'),
(19,11,'Producer'),

-- Schindler's List
(12,12,'Director'),
(13,12,'Actor'),
(14,12,'Actor'),

-- Forrest Gump
(13,13,'Actor'),
(14,13,'Actor'),
(22,13,'Director'),

-- Braveheart
(15,14,'Actor'),
(15,14,'Director'),
(15,14,'Producer'),

-- Titanic
(16,15,'Actor'),
(17,15,'Actor'),
(18,15,'Director'),

-- American Beauty
(19,16,'Actor'),
(14,16,'Actor'),
(22,16,'Director'),

-- Gladiator
(20,17,'Actor'),
(21,17,'Director'),
(21,17,'Producer'),

-- A Beautiful Mind
(23,18,'Actor'),
(22,18,'Director'),
(22,18,'Producer'),
(22,18,'Writer'),
(23,18,'Supporting Actress'),

-- Chicago
(13,19,'Actor'),
(14,19,'Actor'),
(22,19,'Director'),

-- LOTR Return of the King
(20,20,'Actor'),
(21,20,'Actor'),
(22,20,'Director'),

-- Million Dollar Baby
(20,21,'Actor'),
(14,21,'Actor'),
(22,21,'Director'),

-- The Departed
(16,22,'Actor'),
(24,22,'Director'),
(24,22,'Producer'),

-- The Hurt Locker
(25,23,'Director'),
(25,23,'Producer'),
(20,23,'Actor'),

-- The King's Speech
(26,24,'Actor'),
(22,24,'Producer'),
(22,24,'Director'),

-- Argo
(27,25,'Actor'),
(27,25,'Director'),
(27,25,'Producer'),

-- Spotlight
(13,26,'Actor'),
(14,26,'Actor'),
(22,26,'Producer'),

-- Moonlight
(13,27,'Actor'),
(14,27,'Actor'),
(22,27,'Producer'),

-- Parasite
(28,28,'Director'),
(28,28,'Writer'),
(28,28,'Producer'),

-- Everything Everywhere All at Once
(29,29,'Actor'),
(29,29,'Producer'),
(30,29,'Writer'),

-- Oppenheimer
(30,30,'Director'),
(16,30,'Actor'),
(13,30,'Actor');


-- -----------------------------------------------------------------------------------------
/*
INSERT INTO rating
*/

INSERT INTO rating
(reviewer_id,movie_id,score,rating_date)
VALUES

-- Wings
(1,1,8,'2026-01-01'),
(2,1,7,'2026-01-02'),
(3,1,8,'2026-01-03'),

-- Casablanca
(4,2,10,'2026-01-04'),
(5,2,9,'2026-01-05'),
(6,2,10,'2026-01-06'),

-- The Godfather
(7,3,10,'2026-01-07'),
(8,3,10,'2026-01-08'),
(9,3,9,'2026-01-09'),

-- The Sting
(10,4,8,'2026-01-10'),
(11,4,8,'2026-01-11'),
(12,4,9,'2026-01-12'),

-- Rocky
(13,5,9,'2026-01-13'),
(14,5,8,'2026-01-14'),
(15,5,9,'2026-01-15'),

-- Kramer vs. Kramer
(16,6,8,'2026-01-16'),
(17,6,8,'2026-01-17'),
(18,6,9,'2026-01-18'),

-- Gandhi
(19,7,9,'2026-01-19'),
(20,7,9,'2026-01-20'),
(21,7,10,'2026-01-21'),

-- Amadeus
(22,8,10,'2026-01-22'),
(23,8,9,'2026-01-23'),
(24,8,10,'2026-01-24'),

-- Platoon
(25,9,8,'2026-01-25'),
(26,9,9,'2026-01-26'),
(27,9,8,'2026-01-27'),

-- Rain Man
(28,10,9,'2026-01-28'),
(29,10,8,'2026-01-29'),
(30,10,9,'2026-01-30'),

-- Dances with Wolves
(1,11,8,'2026-02-01'),
(2,11,8,'2026-02-02'),
(3,11,9,'2026-02-03'),

-- Schindler's List
(4,12,10,'2026-02-04'),
(5,12,10,'2026-02-05'),
(6,12,10,'2026-02-06'),

-- Forrest Gump
(7,13,10,'2026-02-07'),
(8,13,9,'2026-02-08'),
(9,13,10,'2026-02-09'),

-- Braveheart
(10,14,9,'2026-02-10'),
(11,14,8,'2026-02-11'),
(12,14,9,'2026-02-12'),

-- Titanic
(13,15,10,'2026-02-13'),
(14,15,9,'2026-02-14'),
(15,15,10,'2026-02-15'),

-- American Beauty
(16,16,8,'2026-02-16'),
(17,16,9,'2026-02-17'),
(18,16,8,'2026-02-18'),

-- Gladiator
(19,17,10,'2026-02-19'),
(20,17,9,'2026-02-20'),
(21,17,10,'2026-02-21'),

-- A Beautiful Mind
(22,18,9,'2026-02-22'),
(23,18,9,'2026-02-23'),
(24,18,8,'2026-02-24'),

-- Chicago
(25,19,8,'2026-02-25'),
(26,19,8,'2026-02-26'),
(27,19,9,'2026-02-27'),

-- Return of the King
(28,20,10,'2026-02-28'),
(29,20,10,'2026-03-01'),
(30,20,10,'2026-03-02'),

-- Million Dollar Baby
(1,21,9,'2026-03-03'),
(2,21,8,'2026-03-04'),
(3,21,9,'2026-03-05'),

-- The Departed
(4,22,9,'2026-03-06'),
(5,22,10,'2026-03-07'),
(6,22,9,'2026-03-08'),

-- The Hurt Locker
(7,23,8,'2026-03-09'),
(8,23,8,'2026-03-10'),
(9,23,9,'2026-03-11'),

-- The King's Speech
(10,24,9,'2026-03-12'),
(11,24,9,'2026-03-13'),
(12,24,8,'2026-03-14'),

-- Argo
(13,25,8,'2026-03-15'),
(14,25,9,'2026-03-16'),
(15,25,8,'2026-03-17'),

-- Spotlight
(16,26,9,'2026-03-18'),
(17,26,9,'2026-03-19'),
(18,26,10,'2026-03-20'),

-- Moonlight
(19,27,9,'2026-03-21'),
(20,27,10,'2026-03-22'),
(21,27,9,'2026-03-23'),

-- Parasite
(22,28,10,'2026-03-24'),
(23,28,10,'2026-03-25'),
(24,28,9,'2026-03-26'),

-- Everything Everywhere All at Once
(25,29,10,'2026-03-27'),
(26,29,9,'2026-03-28'),
(27,29,10,'2026-03-29'),

-- Oppenheimer
(28,30,10,'2026-03-30'),
(29,30,10,'2026-03-31'),
(30,30,9,'2026-04-01');
-- -----------------------------------------------------------------------------------------
/*
INSERT INTO award_win
*/

INSERT INTO award_win
(award_win_id, award_id, movie_id, person_id, award_year)
VALUES

-- Wings
(1,1,1,NULL,1929),

-- Casablanca
(2,1,2,NULL,1944),

-- The Godfather
(3,1,3,NULL,1973),
(4,3,3,1,1973),

-- The Sting
(5,1,4,NULL,1974),

-- Rocky
(6,1,5,NULL,1977),
(7,7,5,4,1977),

-- Kramer vs. Kramer
(8,1,6,NULL,1980),

-- Gandhi
(9,1,7,NULL,1983),
(10,3,7,7,1983),
(11,2,7,8,1983),

-- Amadeus
(12,1,8,NULL,1985),
(13,2,8,10,1985),

-- Platoon
(14,1,9,NULL,1987),

-- Rain Man
(15,1,10,NULL,1989),

-- Dances with Wolves
(16,1,11,NULL,1991),

-- Schindler''s List
(17,1,12,NULL,1994),
(18,2,12,12,1994),

-- Forrest Gump
(19,1,13,NULL,1995),
(20,3,13,13,1995),

-- Braveheart
(21,1,14,NULL,1996),
(22,2,14,15,1996),

-- Titanic
(23,1,15,NULL,1998),
(24,2,15,18,1998),

-- American Beauty
(25,1,16,NULL,2000),
(26,3,16,19,2000),

-- Gladiator
(27,1,17,NULL,2001),
(28,3,17,20,2001),

-- A Beautiful Mind
(29,1,18,NULL,2002),
(30,6,18,23,2002),

-- Chicago
(31,1,19,NULL,2003),

-- The Lord of the Rings: The Return of the King
(32,1,20,NULL,2004),

-- Million Dollar Baby
(33,1,21,NULL,2005),

-- The Departed
(34,1,22,NULL,2007),
(35,2,22,24,2007),

-- The Hurt Locker
(36,1,23,NULL,2010),
(37,2,23,25,2010),

-- The King's Speech
(38,1,24,NULL,2011),
(39,3,24,26,2011),

-- Argo
(40,1,25,NULL,2013),

-- Spotlight
(41,1,26,NULL,2016),

-- Moonlight
(42,1,27,NULL,2017),

-- Parasite
(43,1,28,NULL,2020),
(44,2,28,28,2020),

-- Everything Everywhere All at Once
(45,1,29,NULL,2023),
(46,4,29,29,2023),

-- Oppenheimer
(47,1,30,NULL,2024),
(48,2,30,30,2024);

-- -----------------------------------------------------------------------------------------


/*
Create views
*/

DROP VIEW IF EXISTS movie_rating_summary;

CREATE VIEW movie_rating_summary AS
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    ROUND(AVG(r.score), 2) AS average_rating,
    COUNT(r.score) AS total_reviews
FROM movie m
LEFT JOIN rating r
    ON m.movie_id = r.movie_id
GROUP BY
    m.movie_id,
    m.title,
    m.release_year;

