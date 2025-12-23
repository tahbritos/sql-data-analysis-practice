# SQL Data Analysis Practice

This repository contains a curated set of SQL queries focused on **data analysis**.
The objective is to demonstrate the ability to translate business questions into
clear, correct, and well-structured SQL queries using relational databases.

The exercises are based on the course **The Complete SQL Bootcamp: Go from Zero to Hero**
and were reorganized, documented, and structured to reflect a professional
data analysis workflow.

The queries progress from basic exploratory analysis to more advanced aggregations
and business-oriented logic.

---

## Database Context

The exercises use a relational database commonly adopted in SQL training environments,
containing tables related to:
- customers and members
- payments and bookings
- facilities and films

All queries are written using **PostgreSQL-compatible syntax**.

---

## Skills Demonstrated

- Exploratory data analysis using SQL
- Filtering data with `WHERE`, `LIKE`, `BETWEEN`, and `IN`
- Aggregations using `COUNT`, `SUM`, and `AVG`
- Grouping data with `GROUP BY`
- Applying business rules with `HAVING`
- Sorting and limiting results
- Joining multiple tables with `INNER JOIN` and `LEFT JOIN`
- Working with date and time functions
- Translating business requirements into SQL logic

---

## Repository Structure

The files are ordered to reflect a natural progression of SQL skills:

### 01_exploratory_counts_and_basic_filters.sql
Foundational exploratory queries using counts, distinct values, and basic filters.
Typical first-step analysis when exploring a new dataset.

### 02_basic_aggregations_and_filtering.sql
Introduction to aggregations combined with filtering, ordering, and result limits.

### 03_relational_filtering_and_joins.sql
Queries involving multiple related tables, demonstrating relational filtering and joins.

### 04_joins_and_date_functions.sql
Use of joins together with date and time functions for temporal analysis.

### 05_aggregations_and_having_logic.sql
Advanced aggregation logic focused on business rules, customer segmentation,
and post-aggregation filtering with `HAVING`.

---

## How to Read This Repository

Each SQL file contains a header explaining:
- the objective of the queries
- the business context
- the SQL concepts applied

The original exercises were adapted and documented to reflect how SQL is used
in real-world analytical scenarios, prioritizing clarity, correctness, and reasoning.

---

## About

This repository is part of my ongoing development in **data analysis**, with a focus
on building strong SQL foundations for analytical and business-oriented roles.
