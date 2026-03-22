DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales(
index_id INT,
order_id VARCHAR(50),
cust_id INT,
gender VARCHAR(10),
age INT,
order_date DATE,
status VARCHAR(20),
channel VARCHAR(20),
sku VARCHAR(100),
category VARCHAR(50),
size VARCHAR(10),
qty VARCHAR(10),
currency VARCHAR(10),
amount NUMERIC(10,2),
ship_city VARCHAR(50),
ship_state VARCHAR(50),
ship_postal_code INT,
ship_country VARCHAR(10),
b2b BOOLEAN
);

SELECT * FROM retail_sales
LIMIT 10;

--REPLACE QTY VALUE
UPDATE retail_sales
SET qty = '1'
WHERE LOWER(qty) = 'one';

--REPLACE GENDER VALUE
UPDATE retail_sales
SET gender = 'Women'
WHERE gender = 'W';

UPDATE retail_sales
SET gender = 'Men'
WHERE gender = 'M';

--REMOVE DUPLICAT VALUE
DELETE FROM retail_sales
WHERE order_id IN (
    SELECT order_id
    FROM retail_sales
    GROUP BY order_id
    HAVING COUNT(*) > 1
);

--CREATE NEW COLUMN
ALTER TABLE retail_sales
ADD COLUMN age_group VARCHAR(20);

--NEW COLUMN UPDATE
UPDATE retail_sales
SET age_group =
CASE
    WHEN age <= 18 THEN 'Teenger'
    WHEN age BETWEEN 19 AND 30 THEN 'Young Adult'
    WHEN age BETWEEN 31 AND 45 THEN 'Adult'
    WHEN age BETWEEN 46 AND 60 THEN 'Senior Adult'
    ELSE 'Elder'
END;

--NEW MONTH COLUMN CREATE
ALTER TABLE retail_sales
ADD COLUMN month_name VARCHAR(20);

UPDATE retail_sales
SET month_name = TO_CHAR(order_date, 'Month');

--NEW WEEKDAY COLUMN CREATE
ALTER TABLE retail_sales
ADD COLUMN week_day VARCHAR(20);

UPDATE retail_sales
SET week_day = TO_CHAR(order_date, 'Day');

--HENDLE MISSING VALUE
DELETE FROM retail_sales
WHERE order_id IS NULL;

--QTY COLUMN UPDET
UPDATE retail_sales
SET qty = CASE
    WHEN qty = 'One' THEN '1'
    WHEN qty = 'Two' THEN '2'
    WHEN qty = 'Three' THEN '3'
    ELSE qty
END;

ALTER TABLE retail_sales
ALTER COLUMN qty TYPE INTEGER
USING qty::INTEGER;

--TOTAL REVENUE
SELECT SUM(amount) AS total_revenue
FROM retail_sales;

--TOTAL ORDER
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales;

--TOTAL CUSTOMER
SELECT COUNT(DISTINCT cust_id) AS total_customers
FROM retail_sales;

--SALES BY CATEGORY
SELECT category,
SUM(amount) AS total_revenue
FROM retail_sales
GROUP BY category
ORDER BY total_revenue DESC;

--TOP 10 STATE BY SALES
SELECT ship_state,
SUM(amount) AS revenue
FROM retail_sales
GROUP BY ship_state
ORDER BY revenue DESC
LIMIT 10;

--SALES BY GENDER
SELECT gender,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY gender;

--AVERAGE ORDER VALUE
SELECT 
SUM(amount) / COUNT(DISTINCT order_id) AS avg_order_value
FROM retail_sales;

--MONTHLY SALES TREND
SELECT 
month_name,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY month_name
ORDER BY total_sales DESC;

--WEEKDAY SALES TREND
SELECT 
week_day,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY week_day
ORDER BY total_sales DESC;

--ORDER BY CHANNEL
SELECT channel,
COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY channel
ORDER BY total_orders DESC;

--CATEGORY WISE QTY & SALES
SELECT 
category,
SUM(qty) AS total_quantity,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

--TOP 3 MONTHLY TREND
SELECT 
month_name,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY month_name
ORDER BY total_sales DESC
LIMIT 3;

--CHANNEL WISE PERFORMENCE
SELECT 
channel,
COUNT(order_id) AS total_orders,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY channel
ORDER BY total_sales DESC;

--AGE GROUP WISE SALES
SELECT 
age_group,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY age_group
ORDER BY total_sales DESC;

--AGE DISTIBUTION RATIO
SELECT 
age,
COUNT(*) AS total_customers
FROM retail_sales
GROUP BY age
ORDER BY age;

--STATE WISE SALES PERFORMENCE
SELECT 
ship_state,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY ship_state
ORDER BY total_sales DESC;

--SALES BY GENDER
SELECT 
gender,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY gender;

--TOP 3 PRODUCT SALES
SELECT 
category,
SUM(amount) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC
LIMIT 3;

