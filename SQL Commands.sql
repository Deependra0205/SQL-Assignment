CREATE DATABASE mavenmovies;
USE mavenmovies;

/*
Q1) Identify the primary keys and foreign keys in the Maven Movies database.
*/

-- Show primary keys
SELECT 
    TABLE_NAME, 
    COLUMN_NAME, 
    CONSTRAINT_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'mavenmovies'
    AND CONSTRAINT_NAME = 'PRIMARY';

-- Show foreign keys
SELECT 
    TABLE_NAME, 
    COLUMN_NAME, 
    CONSTRAINT_NAME, 
    REFERENCED_TABLE_NAME, 
    REFERENCED_COLUMN_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'mavenmovies'
    AND REFERENCED_TABLE_NAME IS NOT NULL;
    
    
    /*
Q2) List all details of all actors from the Maven Movies database.
*/

USE mavenmovies;

SELECT *
FROM actor;


/*
Q3) List all customer details from the Maven Movies database.
*/

SELECT *
FROM customer;


/*
Q4) List the different film rating categories from the Maven Movies database.
*/
SELECT DISTINCT rating
FROM film;

/*
Q5) List the distinct film rental rates from the Maven Movies database.
*/

SELECT DISTINCT rental_rate
FROM film;


/*
Q6) Display the first 10 records from the customer table in the Maven Movies database.
*/

SELECT *
FROM customer
LIMIT 10;

/*
Q7) List the first 10 records from the film table in the Maven Movies database.
*/

SELECT *
FROM film
LIMIT 10;


/*
Q8) Display the first 10 records from the rental table in the Maven Movies database.
*/
SELECT *
FROM rental
LIMIT 10;

/*
Q9) Find all films from the Maven Movies database with a rental rate of 0.99.
*/

SELECT *
FROM film
WHERE rental_rate = 0.99;

/*
Q10) Find all films from the Maven Movies database that have a rating of 'G'.
*/
SELECT *
FROM film
WHERE rating = 'G';

/*
Q11) Find all films with a rating of 'G' and a rental rate of 2.99 in the Maven Movies database.
*/
SELECT *
FROM film
WHERE rating = 'G'
  AND rental_rate = 2.99;
  
/*
Q12) Find all films from the Maven Movies database that have a length of more than 120 minutes.
*/

SELECT *
FROM film
WHERE length > 120;

/*
Q13) List all films from the Maven Movies database in descending order of rental_rate.
*/

SELECT *
FROM film
ORDER BY rental_rate DESC;


/*
Q14) List all films from the Maven Movies database in ascending order of their titles.
*/

SELECT *
FROM film
ORDER BY title ASC;

/*
Q15) Find the total number of films in the Maven Movies database.
*/
SELECT COUNT(*) AS total_films
FROM film;

/*
Q16) Find the total number of films with a rating of 'R' in the Maven Movies database.
*/
SELECT COUNT(*) AS total_films_R
FROM film
WHERE rating = 'R';

/*
Q17) Find the total number of films in the Maven Movies database with a rental rate of 0.99.
*/
SELECT COUNT(*) AS total_films_099
FROM film
WHERE rental_rate = 0.99;

/*
Q18) Find the total number of customers in the Maven Movies database.
*/
SELECT COUNT(*) AS total_customers
FROM customer;


/*
Q19) Display the first 5 customers from the Maven Movies database.
*/
SELECT *
FROM customer
LIMIT 5;

/*
Q20) Display the first 5 customers whose first_name starts with 'A'.
*/
SELECT *
FROM customer
WHERE first_name LIKE 'A%'
LIMIT 5;

/*
Q21) Display all customers whose first_name ends with 'A'.
*/
SELECT *
FROM customer
WHERE first_name LIKE '%A';

/*
Q22) Display all customers whose first_name contains 'NI'.
*/
SELECT *
FROM customer
WHERE first_name LIKE '%NI%';

/*
Q23) Display all customers whose first_name has 'R' as the second letter.
*/
SELECT *
FROM customer
WHERE first_name LIKE '_R%';


