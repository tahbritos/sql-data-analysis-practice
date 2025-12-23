-- Objective:
-- Demonstrate the ability to translate business questions into SQL queries
-- using filtering, aggregation, ordering, and result limiting.

-- Business context:
-- The queries address common analytical scenarios such as:
-- identifying high-value customers, counting records based on patterns,
-- and selecting records based on multiple conditional rules.

-- SQL concepts applied:
-- - WHERE with multiple conditions
-- - Aggregation functions (SUM, COUNT)
-- - GROUP BY and HAVING
-- - Pattern matching with LIKE
-- - ORDER BY and LIMIT

-- Notes:
-- Each query represents an independent analytical question commonly found
-- in SQL assessments and real-world data analysis tasks.



-- Return the customer IDs of customers who have spent at least $110 with the staff member who has an ID of 2
SELECT customer_id,
SUM(amount) AS total_spend,
staff_id
FROM payment
WHERE staff_id = 2
GROUP BY customer_id, staff_id
HAVING SUM(amount) >= 110;


-- How many films begin with the letter J?
SELECT COUNT(title) FROM film
WHERE title LIKE 'J%';


-- What customer has the highest customer ID number whose name starts with an 'E' and has an address ID lower than 500?
SELECT customer_id,
first_name,
last_name,
address_id
FROM customer
WHERE first_name LIKE 'E%' AND address_id < 500
ORDER BY customer_id DESC
LIMIT 1;

