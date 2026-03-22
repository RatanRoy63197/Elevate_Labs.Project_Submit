DROP TABLE IF EXISTS e_commerce_Sales;

CREATE TABLE e_commerce_sales(
row_id INT,
order_id VARCHAR(50),
order_date DATE,
ship_date DATE,
ship_mode VARCHAR(50),
customer_id VARCHAR(50),
customer_name VARCHAR(50),
segment VARCHAR(50),
country VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
postal_code INT,
region VARCHAR(50),
product_id VARCHAR(50),
category VARCHAR(50),
sub_category VARCHAR(50),
product_name VARCHAR(180),
sales DECIMAL
);

SELECT * FROM e_commerce_sales
LIMIT 10;

--NEW MONTH COLUMN CREATE
ALTER TABLE e_commerce_sales
ADD COLUMN month_name VARCHAR(20);

UPDATE e_commerce_sales
SET month_name = TO_CHAR(order_date, 'Month');

--NEW WEEKDAY COLUMN CREATE
ALTER TABLE e_commerce_sales
ADD COLUMN weekday VARCHAR(20);

UPDATE e_commerce_sales
SET weekday = TO_CHAR(order_date, 'Day');

--NEW SHIPING DAYS COLUMN CREATE
ALTER TABLE e_commerce_sales
ADD COLUMN shipping_days INT;

UPDATE e_commerce_sales
SET shipping_days = ship_date - order_date;

SELECT * FROM e_commerce_sales
LIMIT 5;

--HENDLE MISSING VALUE
DELETE FROM e_commerce_sales
WHERE order_id IS NULL;

--TOTAL REVENUE
SELECT SUM(sales) AS total_revenue
FROM e_commerce_sales;

--TOTAL ORDER
SELECT COUNT(DISTINCT order_id) AS total_order
FROM e_commerce_sales;

--TOTAL CUSTOMER
SELECT COUNT(DISTINCT customer_id) AS total_customer
FROM e_commerce_sales;

--SALES BY CATEGORY ANALYSIS
SELECT category,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY category
ORDER BY total_revenue DESC;

--SALES BY SUB-CATEGORY ANALYSIS
SELECT sub_category,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY sub_category
ORDER BY total_revenue DESC;

--MONTHLY SALES TREND
SELECT month_name,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY month_name
ORDER BY total_revenue DESC;

--WEEKDAY SALES ANALYSIS
SELECT weekday,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY weekday
ORDER BY total_revenue DESC;

--ORDER BY SEGMENT
SELECT segment,
COUNT(order_id) AS total_order
FROM e_commerce_sales
GROUP BY segment
ORDER BY total_order DESC;

--ORDER BY SHIP MODE
SELECT ship_mode,
COUNT(order_id) AS total_order
FROM e_commerce_sales
GROUP BY ship_mode
ORDER BY total_order DESC;

--CATEGORY WISE ORDER & SALES
SELECT category,
COUNT(order_id) AS total_order,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY category
ORDER BY total_revenue DESC;

--SUB-CATEGORY WISE ORDER & SALES
SELECT sub_category,
COUNT(order_id) AS total_order,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY sub_category
ORDER BY total_revenue DESC;

--TOP 3 MONTHLY TREND
SELECT month_name,
COUNT(order_id) AS total_order,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY month_name
ORDER BY total_revenue DESC
LIMIT 3;

--SHIPING DAYS DISTIBUTION RATIO
SELECT shipping_days,
COUNT(*) AS total_customer
FROM e_commerce_sales
GROUP BY shipping_days
ORDER BY shipping_days;

--STATE WISE SALES PERFORMENCE
SELECT state,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY state
ORDER BY total_revenue DESC;

--TOP 5 PRODUCT SALES
SELECT product_name,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;

--TOP 10 CITY WISE SALES
SELECT city,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 10;

--WEEKDAY WISE ORDER ANALYSIS
SELECT weekday,
COUNT(order_id) AS total_order
FROM e_commerce_sales
GROUP BY weekday
ORDER BY total_order DESC;

--SEGMENT WISE SALES PERFORMENCE
SELECT segment,
COUNT(order_id) AS total_order,
SUM(sales) AS total_revenue
FROM e_commerce_sales
GROUP BY segment
ORDER BY total_revenue DESC;