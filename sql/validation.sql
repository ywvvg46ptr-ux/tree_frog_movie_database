/*
Table checks
award
award_win
genre
movie
movie_credit
movie_genre
person
rating
reviewer
*/

/*
Confirm award
*/

SELECT *
FROM award;

-- award confirmed - 30 rows

/*
Confirm award win
*/

SELECT *
FROM award_win;

-- award win confirmed - 48 rows returned

/*
Confirm genre
*/
SELECT *
FROM genre;
-- genre confirmed - 30 rows

/*
Confirm movie
*/
SELECT *
FROM movie;

-- movie confirmed - 30 rows

/*
Confirm movie credit
*/
SELECT *
FROM movie_credit;

-- confirmed movie_credit - 92 rows returned

/*
Confirm movie genre
*/

SELECT *
FROM movie_genre;

-- movie genre confirmed - 70 rows returned

/*
Confirm Person
*/
SELECT *
FROM person;

-- person confirmed - 30 rows

/*
Confirm ratings
*/

SELECT *
FROM rating;

-- ratings confirmed - 90 rows

/*
Confirm reviewer
*/
SELECT *
FROM reviewer;

-- reviewer confirmed - 30 rows


--

/*
Validation
*/

SELECT
    m.title,
    ROUND(AVG(r.score),2) AS average_rating,
    COUNT(r.reviewer_id) AS reviews
FROM movie m
LEFT JOIN rating r
    ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
ORDER BY average_rating DESC;

-- 30 rows returned