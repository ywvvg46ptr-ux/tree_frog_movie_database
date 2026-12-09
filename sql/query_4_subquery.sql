/*
Tree Frog Movie Database Project
Query 4 - Subquery

Question
Which movies are rated above average?
 
Demonstrates
Subqueries
Aggregation
Business analysis
*/

SELECT m.title
FROM movie m
JOIN rating r
	ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING AVG(r.score) >
(
	SELECT AVG(score)
	FROM rating
);