/*
Tree Frog Movie Database Project
Query 2 - Aggregate Function

Question
What is each movie's average rating?

Demonstrates
AVG()
GROUP BY
Reporting
*/

SELECT m.title,
	AVG(r.score) AS average_rating
FROM movie m
JOIN rating r
	ON m.movie_id = r.movie_id
GROUP BY m.title;