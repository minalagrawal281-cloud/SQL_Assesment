-- SECTION A 

 /* Question 1 . SCENARIO You are a data analyst at a food delivery platform. The operations team needs a report showing which restaurant partners earned more than Rs 1,00,000 in total revenue last month — but only for restaurants that received at least 50 orders. 
Question: Explain how you would use GROUP BY and HAVING together to produce this report. Why is HAVING more appropriate than WHERE for filtering on aggregated values? What would break in your query if you replaced HAVING with WHERE?

	I would use GROUP BY to group all orders by restaurant and calculate total orders and total revenue. Then I would use HAVING to keep only restaurants with 50 or more orders and revenue above ₹1,00,000. */

-- Query:
SELECT restaurant_id, 
COUNT(order_id) AS total_orders, 
SUM(order_amount) AS total_revenue 
FROM orders 
GROUP BY restaurant_id 
HAVING COUNT(order_id) >= 50 
AND SUM(order_amount) > 100000;

-- 	Why HAVING? HAVING is used for conditions on grouped values like COUNT() and SUM().
-- 	Why not WHERE? WHERE works before grouping, so aggregate functions cannot be used there. If we replace HAVING with WHERE, the query will give an error.
-- Question 2.
-- SCENARIO You are building a customer insights report for a food delivery app. The marketing team needs a list of every registered customer and their most recent order details — even for customers who have never placed an order.
--  Question: Which type of JOIN would you use to ensure all customers appear in the result, including those with no orders? Justify your choice by comparing it with INNER JOIN, and explain specifically what data would be lost if INNER JOIN were used instead.
-- I would use a LEFT JOIN.
-- 	LEFT JOIN shows all customers from the Customers table and their latest order details if an order exists.
-- 	Customers who never ordered will still appear, and their order columns will show NULL.

-- Query:
SELECT c.customer_id, c.name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- 	Why not INNER JOIN? INNER JOIN shows only customers who have matching orders.
-- 	If INNER JOIN is used, customers with no orders will be missing from the report, so the marketing team cannot identify inactive or new customers.
-- Question 3.
-- SCENARIO You are designing a delivery performance dashboard. The business wants to identify delivery agents whose average delivery time is faster than the overall platform average, without using a temporary table or creating a new view. 

-- Question: Describe how you would write a subquery to find these agents. What type of subquery is most appropriate here — scalar, row, or table — and why? What would happen if you tried to place this subquery in the SELECT clause instead of the WHERE clause?

-- 	Use a subquery in the WHERE clause to compare each agent’s average delivery time with the overall average.
-- 	Query
SELECT agent_id, AVG(delivery_time) AS avg_time
FROM deliveries
GROUP BY agent_id
HAVING AVG(delivery_time) < (
    SELECT AVG(delivery_time)
    FROM deliveries
);
-- 	Type: Scalar subquery because it returns one value (overall average).
-- 	If placed in the SELECT clause, it would only display the overall average for every row and would not filter faster agents.
-- Question 4.
-- SCENARIO You are analysing order data for a food delivery company. The product team wants to rank the top 3 highest-revenue restaurants within each city. Two restaurants in Surat have the exact same revenue figure and you must decide how to number them. 
-- Question: Compare RANK() and DENSE_RANK() window functions for this use case. Which would you choose and why? Provide a brief example showing how each function would number three restaurants where two share the same revenue, and explain the practical impact of that difference on the product team's report.
/* 	I would choose DENSE_RANK() because the business wants the top 3 restaurants in each city.
Example revenues: 10000, 10000, 8000
Restaurant	Revenue	RANK()	DENSE_RANK()
A	10000	1	1
B	10000	1	1
C	8000	3	2
•	RANK() skips rank 2.
•	DENSE_RANK() does not skip numbers.
Practical impact: with DENSE_RANK(), the report gets a cleaner continuous top-3 list. */

/*Question 5.
SCENARIO You are writing a CRM query for a food delivery startup. The customer success team wants each customer labelled as 'Platinum', 'Gold', or 'Standard' based on total lifetime spend — above Rs 5,000, between Rs 2,000 and Rs 5,000, and below Rs 2,000 respectively — directly in the query output without creating a new table. 
Question: Explain how you would use CASE WHEN to generate this classification column. If a customer's total spend is exactly Rs 5,000, which tier will they fall into, and how does the order of your WHEN conditions control that outcome?
	I use CASE WHEN to create the customer tier directly in the query.
	Query : */
SELECT customer_id,
       total_spend,
       CASE
           WHEN total_spend > 5000 THEN 'Platinum'
           WHEN total_spend >= 2000 THEN 'Gold'
           ELSE 'Standard'
       END AS customer_tier
FROM customers;
/* 	If total spend is ₹5,000, the customer becomes Gold because the first condition is > 5000.
	The order matters: SQL checks conditions from top to bottom and stops at the first true condition. */


-- Question 6.
-- SCENARIO You are optimising a slow-running analytics query for a food delivery platform. The query joins four large tables and applies a GROUP BY across 10 million rows, taking over 30 seconds. A colleague suggests adding an index on the JOIN column used most frequently. 
-- Question: Explain what a database index does at the engine level and why it would speed up this specific query. Are there scenarios where adding an index could actually hurt performance? What trade-off must you evaluate before indexing every column in a large table?
-- 	An index stores column values in a sorted structure with pointers to table rows, so the database can find matching rows quickly instead of scanning the whole table.
-- 	For a query joining large tables, an index on the frequently used JOIN column reduces row searching and speeds up joins and grouping.
-- 	Indexes can hurt performance because every INSERT, UPDATE, and DELETE must also update the index.
-- 	Trade-off: better read/query speed vs. extra storage and slower write operations, so we should index only columns frequently used in joins, filters, or sorting.





 
-- SECTION B 

-- SQL Assignment – Food Delivery Analytics

-- Task 1: Menu & Order Explorer
-- CREATE TABLE food_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    restaurant_name VARCHAR(50),
    item_ordered VARCHAR(50),
    quantity INT,
    price_per_item DECIMAL(10,2),
    order_date DATE,
    city VARCHAR(30)
);

-- Insert sample data
INSERT INTO food_orders VALUES
(1, 'Amit', 'Spice Hub', 'Paneer Tikka', 2, 250, '2026-08-01', 'Mumbai'),
(2, 'Riya', 'Pizza World', 'Margherita Pizza', 1, 450, '2026-08-02', 'Mumbai'),
(3, 'Karan', 'Burger Town', 'Veg Burger', 3, 180, '2026-08-02', 'Delhi'),
(4, 'Sneha', 'Spice Hub', 'Biryani', 1, 320, '2026-08-03', 'Mumbai'),
(5, 'Rahul', 'Sushi House', 'Sushi Combo', 2, 650, '2026-08-03', 'Bengaluru'),
(6, 'Pooja', 'Burger Town', 'French Fries', 2, 120, '2026-08-04', 'Delhi'),
(7, 'Vikas', 'Pizza World', 'Farmhouse Pizza', 1, 550, '2026-08-05', 'Mumbai'),
(8, 'Neha', 'South Delight', 'Masala Dosa', 2, 150, '2026-08-05', 'Bengaluru');

-- Query 1: Mumbai orders sorted by price

SELECT *
FROM food_orders
WHERE city = 'Mumbai'
ORDER BY price_per_item DESC;

-- Query 2: Distinct restaurant names

SELECT DISTINCT restaurant_name
FROM food_orders;

-- Query 3: Top 5 most expensive individual orders

SELECT *
FROM food_orders
ORDER BY price_per_item DESC
LIMIT 5;


-- Task 2: Restaurant Revenue Summary

-- Create table
CREATE TABLE delivery_orders (
    order_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    city VARCHAR(30),
    total_amount DECIMAL(10,2),
    order_status VARCHAR(20),
    order_date DATE
);

-- Insert sample data

INSERT INTO delivery_orders VALUES
(101, 'Spice Hub', 'Mumbai', 1200, 'Delivered', '2026-08-01'),
(102, 'Pizza World', 'Mumbai', 1800, 'Delivered', '2026-08-01'),
(103, 'Burger Town', 'Delhi', 900, 'Delivered', '2026-08-02'),
(104, 'Sushi House', 'Bengaluru', 2500, 'Delivered', '2026-08-02'),
(105, 'Spice Hub', 'Mumbai', 2200, 'Delivered', '2026-08-03'),
(106, 'Pizza World', 'Mumbai', 3100, 'Delivered', '2026-08-03'),
(107, 'Burger Town', 'Delhi', 1500, 'Delivered', '2026-08-04'),
(108, 'Sushi House', 'Bengaluru', 4200, 'Delivered', '2026-08-04'),
(109, 'South Delight', 'Bengaluru', 1300, 'Delivered', '2026-08-05'),
(110, 'Pizza World', 'Mumbai', 5400, 'Delivered', '2026-08-05');

-- Revenue summary with aggregates :

SELECT restaurant_name,
       SUM(total_amount) AS total_revenue,
       COUNT(order_id) AS total_orders,
       AVG(total_amount) AS avg_order_value
FROM delivery_orders
GROUP BY restaurant_name;

-- Revenue above Rs 5,000  :

SELECT restaurant_name,
       SUM(total_amount) AS total_revenue,
       COUNT(order_id) AS total_orders,
       AVG(total_amount) AS avg_order_value
FROM delivery_orders
GROUP BY restaurant_name
HAVING SUM(total_amount) > 5000;



-- Revenue label using CASE WHEN :

SELECT restaurant_name,
       SUM(total_amount) AS total_revenue,
       COUNT(order_id) AS total_orders,
       AVG(total_amount) AS avg_order_value,
       CASE
           WHEN SUM(total_amount) > 10000 THEN 'High Revenue'
           ELSE 'Moderate Revenue'
       END AS revenue_label
FROM delivery_orders
GROUP BY restaurant_name
HAVING SUM(total_amount) > 5000;


-- Task 3: Customer–Order–Restaurant Joined Report

 -- Create tables :

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(30),
    phone VARCHAR(15)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50),
    cuisine_type VARCHAR(30),
    city VARCHAR(30)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    amount DECIMAL(10,2),
    order_date DATE
);


INSERT INTO customers VALUES
(1, 'Amit', 'Mumbai', '9876543210'),
(2, 'Riya', 'Mumbai', '9876543211'),
(3, 'Karan', 'Delhi', '9876543212'),
(4, 'Sneha', 'Mumbai', '9876543213'),
(5, 'Rahul', 'Bengaluru', '9876543214'),
(6, 'Pooja', 'Delhi', '9876543215');

-- Insert restaurants :

INSERT INTO restaurants VALUES
(11, 'Spice Hub', 'Indian', 'Mumbai'),
(12, 'Pizza World', 'Italian', 'Mumbai'),
(13, 'Burger Town', 'Fast Food', 'Delhi'),
(14, 'Sushi House', 'Japanese', 'Bengaluru'),
(15, 'South Delight', 'South Indian', 'Bengaluru'),
(16, 'Royal Biryani', 'Indian', 'Delhi');

 --- Insert orders :

INSERT INTO orders VALUES
(201, 1, 11, 1200, '2026-08-01'),
(202, 2, 12, 1800, '2026-08-02'),
(203, 3, 13, 900, '2026-08-02'),
(204, 5, 14, 2500, '2026-08-03'),
(205, 1, 12, 1500, '2026-08-04'),
(206, 4, 11, 2200, '2026-08-05');

-- Customers 6 and another customer without orders can be considered as having no orders.

-- INNER JOIN report :

SELECT o.order_id,
       c.name AS customer_name,
       r.name AS restaurant_name,
       o.amount,
       o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id;

-- LEFT JOIN all customers :

SELECT c.customer_id,
       c.name,
       o.order_id,
       o.amount,
       o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;




-- Same-city customer and restaurant orders :

SELECT o.order_id,
       c.name AS customer_name,
       r.name AS restaurant_name,
       c.city
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE c.city = r.city;


-- Task 4: Delivery Agent Performance Ranking

-- Create table

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    agent_name VARCHAR(50),
    restaurant_name VARCHAR(50),
    delivery_time_mins INT,
    order_date DATE
);

-- Insert sample data

INSERT INTO deliveries VALUES
(1, 'Arjun', 'Spice Hub', 25, '2026-08-01'),
(2, 'Arjun', 'Pizza World', 30, '2026-08-02'),
(3, 'Meera', 'Burger Town', 18, '2026-08-01'),
(4, 'Meera', 'Royal Biryani', 22, '2026-08-03'),
(5, 'Rohit', 'Sushi House', 40, '2026-08-02'),
(6, 'Rohit', 'South Delight', 35, '2026-08-04'),
(7, 'Kavya', 'Spice Hub', 20, '2026-08-01'),
(8, 'Kavya', 'Pizza World', 24, '2026-08-05'),
(9, 'Arjun', 'South Delight', 28, '2026-08-05'),
(10, 'Rohit', 'Burger Town', 38, '2026-08-05');

-- CTE + RANK + Scalar Subquery :

WITH agent_stats AS (
    SELECT agent_name,
           AVG(delivery_time_mins) AS avg_delivery_time
    FROM deliveries
    GROUP BY agent_name
)
SELECT agent_name,
       ROUND(avg_delivery_time, 2) AS avg_delivery_time,
       RANK() OVER (ORDER BY avg_delivery_time ASC) AS speed_rank,
       (SELECT AVG(delivery_time_mins) FROM deliveries) AS platform_avg,
       CASE
           WHEN avg_delivery_time <= (SELECT AVG(delivery_time_mins) FROM deliveries)
                THEN 'On Track'
           ELSE 'Needs Improvement'
       END AS performance_status
FROM agent_stats
ORDER BY speed_rank;

-- This query ranks agents from fastest to slowest and compares each agent’s average delivery time against the overall platform average.
 
-- SECTION C

-- Mini Capstone Project: Food Delivery Analytics — SQL Backend
-- 1. Create Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE delivery_agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    agent_id INT,
    order_amount DECIMAL(10,2),
    delivery_time_mins INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);


-- 2. Insert Sample Data


INSERT INTO customers VALUES
(1,'Amit','Mumbai'),
(2,'Riya','Mumbai'),
(3,'Karan','Delhi'),
(4,'Sneha','Delhi'),
(5,'Rahul','Bengaluru'),
(6,'Pooja','Bengaluru'),
(7,'Neha','Mumbai'),
(8,'Vikas','Delhi'),
(9,'Anita','Bengaluru'),
(10,'Rohan','Mumbai');

-- Restaurants
INSERT INTO restaurants VALUES
(101,'Spice Hub','Mumbai'),
(102,'Pizza World','Mumbai'),
(103,'Burger Town','Delhi'),
(104,'Royal Biryani','Delhi'),
(105,'Sushi House','Bengaluru'),
(106,'South Delight','Bengaluru'),
(107,'Food Palace','Mumbai'),
(108,'Tandoori Treat','Delhi'),
(109,'Dosa Corner','Bengaluru'),
(110,'Cafe Express','Mumbai');

-- Delivery Agents
INSERT INTO delivery_agents VALUES
(201,'Arjun','Mumbai'),
(202,'Meera','Mumbai'),
(203,'Rohit','Delhi'),
(204,'Kavya','Delhi'),
(205,'Aman','Bengaluru'),
(206,'Nisha','Bengaluru'),
(207,'Vijay','Mumbai'),
(208,'Priya','Delhi'),
(209,'Manoj','Bengaluru'),
(210,'Isha','Mumbai');

-- Orders
INSERT INTO orders VALUES
(1,1,101,201,1200,25,'2026-08-02'),
(2,2,102,202,1800,30,'2026-08-03'),
(3,3,103,203,900,20,'2026-08-03'),
(4,4,104,204,2200,28,'2026-08-04'),
(5,5,105,205,3500,35,'2026-08-04'),
(6,6,106,206,1500,22,'2026-08-05'),
(7,1,102,201,2700,26,'2026-08-05'),
(8,7,101,207,1600,24,'2026-08-06'),
(9,8,103,208,1400,18,'2026-08-06'),
(10,9,105,209,2600,32,'2026-08-07'),
(11,10,107,210,1900,27,'2026-08-07'),
(12,2,102,202,2100,29,'2026-08-08');




-- 3. Revenue Report
SELECT r.restaurant_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.order_amount) AS total_revenue,
       AVG(o.order_amount) AS avg_order_value
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
HAVING COUNT(o.order_id) > 3;


-- 4. Customer Segmentation
SELECT c.customer_name,
       SUM(o.order_amount) AS total_spend,
       CASE
           WHEN SUM(o.order_amount) > 5000 THEN 'Platinum'
           WHEN SUM(o.order_amount) BETWEEN 2000 AND 5000 THEN 'Gold'
           ELSE 'Standard'
       END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_spend DESC;


-- 5. Top 3 Restaurants in Each City
WITH city_revenue AS (
    SELECT r.city,
           r.restaurant_name,
           SUM(o.order_amount) AS total_revenue
    FROM orders o
    JOIN restaurants r ON o.restaurant_id = r.restaurant_id
    GROUP BY r.city, r.restaurant_name
)
SELECT *
FROM (
    SELECT city,
           restaurant_name,
           total_revenue,
           DENSE_RANK() OVER (
               PARTITION BY city
               ORDER BY total_revenue DESC
           ) AS city_rank
    FROM city_revenue
) t
WHERE city_rank <= 3;


-- 6. Most Recent Order of Each Customer
SELECT *
FROM (
    SELECT c.customer_name,
           o.order_id,
           o.order_date,
           o.order_amount,
           ROW_NUMBER() OVER (
               PARTITION BY c.customer_id
               ORDER BY o.order_date DESC
           ) AS rn
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
) x
WHERE rn = 1;


-- 7. Create View
CREATE VIEW vw_daily_order_summary AS
SELECT o.order_date,
       c.customer_name,
       r.restaurant_name,
       d.agent_name,
       o.order_amount,
       o.delivery_time_mins
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
JOIN delivery_agents d ON o.agent_id = d.agent_id;


-- 8. Query the View (Last 7 Days)
SELECT *
FROM vw_daily_order_summary
WHERE order_date >= CURDATE() - INTERVAL 7 DAY;


-- Section D — AI-Augmented Learning

# STEP 1 · BUILD WITH AI

## 1. Exact Prompt Given to AI

-- "Write a SQL query for a food delivery platform that finds the top 3 delivery agents per city, ranked by the number of completed orders, using window functions. Include a column showing each agent's average delivery time alongside their rank. Filter the result to include only agents who have completed more than 5 orders in that city. Return the final output sorted by city name alphabetically and then by rank ascending. Assume the table is named `deliveries` and contains the columns `city`, `agent_id`, `order_id`, `order_status`, and `delivery_time`."

---

# STEP 2 · TEST & DEBUG

## 2. AI's Original Query


SELECT city,
       agent_id,
       completed_orders,
       avg_delivery_time,
       rank
FROM (
    SELECT city,
           agent_id,
           COUNT(order_id) AS completed_orders,
           AVG(delivery_time) AS avg_delivery_time,
           RANK() OVER (
               PARTITION BY city
               ORDER BY COUNT(order_id) DESC
           ) AS rank
    FROM deliveries
    WHERE order_status = 'Completed'
    GROUP BY city, agent_id
) AS ranked_agents
WHERE completed_orders > 5
  AND rank <= 3
ORDER BY city ASC, rank ASC;
```

-- Corrected Query

WITH agent_stats AS (
    SELECT
        city,
        agent_id,
        COUNT(order_id) AS completed_orders,
        AVG(delivery_time) AS avg_delivery_time
    FROM deliveries
    WHERE order_status = 'Completed'
    GROUP BY city, agent_id
    HAVING COUNT(order_id) > 5
),
ranked_agents AS (
    SELECT
        city,
        agent_id,
        completed_orders,
        avg_delivery_time,
        RANK() OVER (
            PARTITION BY city
            ORDER BY completed_orders DESC
        ) AS rank
    FROM agent_stats
)
SELECT
    city,
    agent_id,
    completed_orders,
    avg_delivery_time,
    rank
FROM ranked_agents
WHERE rank <= 3
ORDER BY city ASC, rank ASC;
```

-- STEP 3 · What I Changed and Why

-- The AI's original query applied the `completed_orders > 5` filter after calculating the rank. This could produce incorrect rankings because agents with 5 or fewer completed orders were included while ranking. I moved the condition to the `HAVING` clause so that only eligible agents are ranked. I also used separate CTEs for aggregation and ranking, which makes the query easier to understand and debug.
