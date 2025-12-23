-- Objective:
-- Demonstrate the use of aggregation functions to summarize data
-- and apply business rules using HAVING clauses.

-- Business context:
-- The queries address common analytical scenarios such as staff performance,
-- customer segmentation based on transaction volume, and identification of
-- high-value or loyal customers.

-- SQL concepts applied:
-- - Aggregation functions (COUNT, SUM, AVG)
-- - GROUP BY for data summarization
-- - HAVING for post-aggregation filtering
-- - Ordering aggregated results
-- - Combining WHERE and HAVING clauses

-- Notes:
-- These queries illustrate the distinction between row-level filtering
-- and aggregated-level filtering in analytical SQL.





-- GROUP BY Challenge tasks

-- How many payments did each staff member handle and who gets the bonus?
SELECT staff_id,
COUNT (payment_id) AS total_payment FROM payment
GROUP BY staff_id
ORDER BY staff_id DESC;


-- What is the average replacement cost per MPAA rating?
SELECT rating, 
ROUND(AVG (replacement_cost),2) as avg_replacement_cost
FROM film
GROUP BY rating
ORDER BY rating ASC;


-- What are the customer ids of the top 5 customers by total spend?
SELECT customer_id,
SUM(amount) AS total_spend
FROM payment
GROUP BY customer_id
ORDER BY SUM(amount) DESC
LIMIT 5;


-- HAVING Challenge tasks

-- We are launching a platinum service for our most loyal customers. We will assign platinum status to customers that have had 40 or more transaction payments. 
-- What customer_ids are eligible for platinum status?
SELECT customer_id,
COUNT(payment_id) AS total_payment
FROM payment
GROUP BY customer_id
HAVING COUNT(payment_id)>=40;


-- What are the customer ids of customers who have spent more than $100 in payment transactions with our staff_id member 2?
SELECT customer_id,
SUM(amount) AS total_spend,
staff_id
FROM payment
WHERE staff_id = 2
GROUP BY customer_id, staff_id
HAVING SUM(amount) > 100;





