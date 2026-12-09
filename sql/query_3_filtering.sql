/*
Tree Frog Movie Database Project
Query 3 - Filtering

Question
Which movies were released after 2015?
  
Demonstrates
WHERE
Filtering
Sorting data
*/

SELECT title, release_year
FROM movie
WHERE release_year > 2015;