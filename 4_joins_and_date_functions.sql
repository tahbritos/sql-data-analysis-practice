-- Objective:
-- Demonstrate the use of table joins and date functions to extract
-- meaningful insights from relational data.

-- Business context:
-- The queries simulate real-world analytical questions such as identifying
-- customers by location, retrieving relational records across multiple tables,
-- and analyzing payment activity by time periods.

-- SQL concepts applied:
-- - INNER JOIN and LEFT JOIN
-- - Multi-table joins
-- - Date formatting and extraction using TO_CHAR
-- - DISTINCT values
-- - Filtering based on attributes and dates

-- Notes:
-- These queries focus on combining relational data and leveraging
-- date functions for temporal analysis.






-- What are the emails of the customers who live in California?

SELECT first_name,
last_name,
email,
district
FROM customer c
LEFT JOIN address a
ON c.address_id = a.address_id
WHERE district = 'California';


-- Get a list of all the movies "Nick Wahlberg" has been in.

SELECT first_name, 
last_name,
fa.film_id,
title
FROM actor a 
INNER JOIN film_actor fa
ON a.actor_id = fa.actor_id
INNER JOIN film f
ON fa.film_id = f.film_id
WHERE first_name = 'Nick' AND last_name = 'Wahlberg'


-- During which months did payments occur? Format your answer to return back the full month name

SELECT DISTINCT(TO_CHAR(payment_date, 'Month')) AS payment_month
FROM payment


-- How many payments occurred on a Monday?

SELECT COUNT(TO_CHAR(payment_date, 'Day')) AS payment_monday
FROM payment
WHERE TO_CHAR(payment_date, 'Day') = 'Monday   '



