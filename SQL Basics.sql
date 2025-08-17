/* 
Q1) Create a table called employees with the given constraints
- emp_id: INT, NOT NULL, PRIMARY KEY
- emp_name: VARCHAR, NOT NULL
- age: INT, CHECK age >= 18
- email: UNIQUE
- salary: DECIMAL, default 30000.00
*/

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT NOT NULL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 18),
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2) DEFAULT 30000.00
);

/* 
Q2) Explain the purpose of constraints and how they help maintain data integrity in a database. Provide 
examples of common types of constraints.

Constraints are rules that enforce data integrity and consistency in a table.

Examples:
- PRIMARY KEY: Ensures unique identity (e.g., emp_id)
- NOT NULL: Prevents missing values (e.g., emp_name)
- UNIQUE: Avoids duplicate values (e.g., email)
- CHECK: Validates data (e.g., age >= 18)
- DEFAULT: Assigns automatic values (e.g., salary = 30000)
- FOREIGN KEY: Links data between tables (e.g., dept_id references departments)
*/

/*
Q3) Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify 
your answer.

- NOT NULL ensures important fields are always filled.
- A PRIMARY KEY cannot contain NULL because it must uniquely identify each row.
*/

/*
Q4) Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an 
example for both adding and removing a constraint.
*/

-- Add CHECK constraint
ALTER TABLE employees
ADD CONSTRAINT chk_salary CHECK (salary >= 10000);

-- Remove CHECK constraint (if constraint name known; MySQL auto-generates names unless specified)
-- Example (You may need to check the name via SHOW CREATE TABLE or INFORMATION_SCHEMA)
-- ALTER TABLE employees DROP CHECK chk_salary;

/*
Q5) Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. 
Provide an example of an error message that might occur when violating a constraint.

If a user tries to enter data that violates a constraint, the database returns an error and cancels the action.

Example:
INSERT INTO employees (emp_id, emp_name, age, email) VALUES (1, 'John', 16, 'john@email.com');

-- Error: CHECK constraint fails: 'age >= 18'
*/


/*
Q6) You created a products table without constraints as follows:
*/

-- First, create products table without constraints
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2)
);

-- Now, add constraints
ALTER TABLE products
ADD CONSTRAINT pk_product PRIMARY KEY (product_id);

ALTER TABLE products
ALTER COLUMN price SET DEFAULT 50.00;

/*
Q7) You have two tables:

students(student_id, student_name, class_id)
classes(class_id, class_name)

Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
*/

-- Drop tables if they already exist
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS classes;

-- Create the classes table
CREATE TABLE classes (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50)
);

-- Create the students table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

-- Insert sample data into classes
INSERT INTO classes (class_id, class_name) VALUES
(101, 'Math'),
(102, 'Science'),
(103, 'History');

-- Insert sample data into students
INSERT INTO students (student_id, student_name, class_id) VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 101);

-- Run the INNER JOIN query
SELECT 
    students.student_name, 
    classes.class_name
FROM 
    students
INNER JOIN classes 
    ON students.class_id = classes.class_id;


/*
Q8) Display all products with order_id and customer_name,
even if the product is not associated with an order.
Renamed tables to: orders_q8, customers_q8, products_q8
*/

-- Drop tables if they exist (no FK conflicts because they're unique)
DROP TABLE IF EXISTS orders_q8;
DROP TABLE IF EXISTS customers_q8;
DROP TABLE IF EXISTS products_q8;

-- Create Customers table
CREATE TABLE customers_q8 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- Create Orders table
CREATE TABLE orders_q8 (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers_q8(customer_id)
);

-- Create Products table
CREATE TABLE products_q8 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    order_id INT
);

-- Insert data into Customers
INSERT INTO customers_q8 (customer_id, customer_name) VALUES
(101, 'Alice'),
(102, 'Bob');

-- Insert data into Orders
INSERT INTO orders_q8 (order_id, order_date, customer_id) VALUES
(1, '2024-01-01', 101),
(2, '2024-01-03', 102);

-- Insert data into Products (Phone has NULL order_id to show LEFT JOIN effect)
INSERT INTO products_q8 (product_id, product_name, order_id) VALUES
(1, 'Laptop', 1),
(2, 'Phone', NULL);

-- LEFT JOIN query to list all products, including those without orders
SELECT 
    p.product_name,
    o.order_id,
    c.customer_name
FROM 
    products_q8 p
LEFT JOIN orders_q8 o 
    ON p.order_id = o.order_id
LEFT JOIN customers_q8 c 
    ON o.customer_id = c.customer_id;


/*
Q9) Calculate total sales amount for each product
Formula: total_sales = price × quantity
Tables: orders_q9, products_q9
*/

-- Drop tables if they exist
DROP TABLE IF EXISTS orders_q9;
DROP TABLE IF EXISTS products_q9;

-- Create products table
CREATE TABLE products_q9 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

-- Create orders table
CREATE TABLE orders_q9 (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES products_q9(product_id)
);

-- Insert data into products
INSERT INTO products_q9 (product_id, product_name, price) VALUES
(1, 'Laptop', 50000),
(2, 'Phone', 20000),
(3, 'Headphones', 3000);

-- Insert data into orders
INSERT INTO orders_q9 (order_id, product_id, quantity) VALUES
(101, 1, 2),
(102, 2, 3),
(103, 3, 5),
(104, 1, 1);

-- INNER JOIN with SUM to get total sales per product
SELECT 
    p.product_name,
    SUM(o.quantity * p.price) AS total_sales
FROM 
    orders_q9 o
INNER JOIN products_q9 p 
    ON o.product_id = p.product_id
GROUP BY 
    p.product_name;


/*
Q10) Calculate total amount spent by each customer
Formula: total_spent = price × quantity
Tables: customers_q10, orders_q10, products_q10
*/

-- 🧹 Drop any old Q10 tables to avoid conflicts
DROP TABLE IF EXISTS orders_q10;
DROP TABLE IF EXISTS customers_q10;
DROP TABLE IF EXISTS products_q10;

-- Create Customers table
CREATE TABLE customers_q10 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

-- Create Products table
CREATE TABLE products_q10 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);

-- Create Orders table (links customers and products)
CREATE TABLE orders_q10 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES customers_q10(customer_id),
    FOREIGN KEY (product_id) REFERENCES products_q10(product_id)
);

-- Insert data into Customers
INSERT INTO customers_q10 (customer_id, customer_name) VALUES
(101, 'Alice'),
(102, 'Bob'),
(103, 'Charlie');

-- Insert data into Products
INSERT INTO products_q10 (product_id, product_name, price) VALUES
(1, 'Laptop', 50000),
(2, 'Phone', 20000),
(3, 'Headphones', 3000);

-- Insert data into Orders
INSERT INTO orders_q10 (order_id, customer_id, product_id, quantity) VALUES
(201, 101, 1, 1), -- Alice buys 1 Laptop
(202, 101, 3, 2), -- Alice buys 2 Headphones
(203, 102, 2, 1), -- Bob buys 1 Phone
(204, 103, 3, 4); -- Charlie buys 4 Headphones

-- Query: Total spent by each customer
SELECT 
    c.customer_name,
    SUM(o.quantity * p.price) AS total_spent
FROM 
    orders_q10 o
INNER JOIN customers_q10 c 
    ON o.customer_id = c.customer_id
INNER JOIN products_q10 p 
    ON o.product_id = p.product_id
GROUP BY 
    c.customer_name;


