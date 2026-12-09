/*
Tree Frog Movie Database Project
Query 1 - JOIN

Question
Which movies did an actor work on?

Demonstrates
JOINs
Relationship navigation
Actor-to-movie lookup

*/

SELECT p.first_name, p.last_name, m.title, mc.role
FROM person p
JOIN movie_credit mc
	ON p.person_id = mc.person_id
JOIN movie m
	ON mc.movie_id = m.movie_id;
