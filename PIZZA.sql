DROP TABLE IF EXISTS PIZZA

CREATE TABLE PIZZA(
pizza_id	INT,
order_id	INT,
pizza_name_id VARCHAR(100),
quantity	INT,
order_date	DATE,
order_time	TIME,
unit_price	NUMERIC(10,2),
total_price	NUMERIC(10,2),
pizza_size	VARCHAR(50),
pizza_category	VARCHAR(100),
pizza_ingredients	VARCHAR(100),
pizza_name	VARCHAR(100)
);

SELECT * FROM PIZZA;

COPY PIZZA
FROM 'D:\\pizza\\pizza_sales.csv'
DELIMITER ','
CSV HEADER;

-- 1. Total Revenue:

SELECT SUM(total_price)AS TOTAL_PRICE FROM PIZZA;

-- 2. Average Order Value
SELECT COUNT(DISTINCT order_id ),ROUND(SUM(total_price)/COUNT(DISTINCT order_id ),2)
AS Average_Order_Value FROM PIZZA;

-- 3. Total Pizzas Sold
SELECT SUM(quantity)AS TOTAL_PIZZA_SOLD FROM PIZZA;

-- 4. Total Orders
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM PIZZA;

-- Average Pizzas Per Order
SELECT ROUND(SUM(quantity)::NUMERIC / COUNT(DISTINCT order_id),2) AS avg_pizzas_per_order FROM pizza;


-- Daily Trend for Total Orders
SELECT TO_CHAR(order_date,'DAY'),COUNT(DISTINCT order_id) FROM PIZZA 
GROUP BY TO_CHAR(order_date,'DAY');

-- Monthly Trend for Orders
SELECT TO_CHAR(order_date,'MONTH'),COUNT(DISTINCT order_id) FROM PIZZA GROUP BY TO_CHAR(order_date,'MONTH');

-- % of Sales by Pizza Category
SELECT pizza_category,SUM(total_price) AS PRICE_BY_CATEGORY,
ROUND((SUM(total_price)/(SELECT SUM(total_price)FROM PIZZA )*100),2) AS PCT_BY_CATEGORY 
FROM PIZZA GROUP BY pizza_category;

-- % of Sales by Pizza Size
SELECT pizza_size,SUM(total_price) AS PRICE_BY_Size,
ROUND((SUM(total_price)/(SELECT SUM(total_price)FROM PIZZA )*100),2) AS PCT_BY_Size
FROM PIZZA GROUP BY pizza_size;

SELECT * FROM PIZZA;
-- Total Pizzas Sold by Pizza Category

SELECT pizza_category,SUM(quantity)AS QUANTITY FROM PIZZA GROUP BY pizza_category;

-- G. Top 5 Pizzas by Revenue
SELECT pizza_name ,SUM(total_price) AS REVENUE FROM PIZZA GROUP BY pizza_name ORDER BY REVENUE  DESC LIMIT 5 ;

-- . Bottom 5 Pizzas by Revenue
SELECT pizza_name ,SUM(total_price) AS REVENUE FROM PIZZA GROUP BY pizza_name ORDER BY REVENUE  ASC LIMIT 5 ;

 -- Top 5 Pizzas by Quantity
SELECT pizza_name ,SUM(quantity) AS REVENUE FROM PIZZA GROUP BY pizza_name ORDER BY REVENUE  DESC LIMIT 5;

-- . Bottom 5 Pizzas by Quantity
SELECT pizza_name ,SUM(quantity) AS REVENUE FROM PIZZA GROUP BY pizza_name ORDER BY REVENUE  ASC LIMIT 5;

-- Top 5 Pizzas by Total Orders
SELECT pizza_name,COUNT(DISTINCT order_id) AS Total_Orders FROM PIZZA GROUP BY pizza_name ORDER BY Total_Orders  DESC LIMIT 5;

-- . Borrom 5 Pizzas by Total Orders
SELECT pizza_name,COUNT(DISTINCT order_id) AS Total_Orders FROM PIZZA GROUP BY pizza_name 
ORDER BY Total_Orders  ASC LIMIT 5;





