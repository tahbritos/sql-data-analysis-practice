-- Objective:
-- Demonstrate fundamental SQL techniques used in exploratory data analysis,
-- focusing on counting records and applying basic filters.

-- Business context:
-- The queries answer common exploratory questions such as transaction volume,
-- customer distribution by location, and content classification based on attributes.

-- SQL concepts applied:
-- - COUNT and COUNT DISTINCT
-- - WHERE filtering
-- - Pattern matching with LIKE
-- - Range filtering with BETWEEN
-- - DISTINCT value selection
-- - ORDER BY

-- Notes:
-- These queries represent typical first-step analyses performed when
-- exploring a new relational dataset.




-- How many payment transactions were greater than $5.00? R. 3618
SELECT COUNT(*) FROM payment
WHERE amount > 5.00;


-- How many actors have a first name that starts with the letter P? R. 5
SELECT COUNT (first_name) FROM actor
WHERE first_name LIKE 'P%';


-- How many unique districts are our customers from? R. 378
SELECT COUNT (DISTINCT district) FROM address;


-- Retrieve the list of names for those distinct districts from the previous question
SELECT DISTINCT district FROM address
ORDER BY district ASC;


-- How many films have a rating of R and a replacement cost between $5 and $15? R. 52
SELECT COUNT (title) FROM film
WHERE rating = 'R' 
AND replacement_cost BETWEEN 5 and 15;


-- How many films have the word Truman somewhere in the title? R. 5
SELECT COUNT(title) FROM film
WHERE title Like '%Truman%';





