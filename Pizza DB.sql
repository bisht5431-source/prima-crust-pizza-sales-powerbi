Drop Table if exists pizza_order_details;

CREATE TABLE pizza_sales (
    pizza_id           VARCHAR(50) Primary key,
    order_id           INTEGER         NOT NULL,
    pizza_name_id      VARCHAR(50),
    quantity           INTEGER,
    order_date         DATE,
    order_time         TIME,
    unit_price         NUMERIC(10, 2),
    total_price        NUMERIC(10, 2),
    pizza_size         VARCHAR(20),
    pizza_category     VARCHAR(50),
    pizza_ingredients  TEXT,
    pizza_name         VARCHAR(150)
);


Select * From pizza_sales;

---A. KPI’s
--1 Total Revenue:
Select Sum(total_price) As Total_Revenue
From pizza_sales;

--2 Average Order Value
Select Sum(total_price) / Count(Distinct order_id) As Avg_order_value
From pizza_sales;

--3 Total Pizzas Sold
SELECT SUM(quantity) AS Total_pizza_sold 
FROM pizza_sales

--4 Total orders
Select Count(Distinct order_id) As Total_orders
From pizza_sales;


--5 Average Pizzas Per Order
Select Cast(Cast(sum(quantity) As Decimal(10,2)) / 
Cast(Count(Distinct order_id) As Decimal(10,2)) As Decimal(10,2)) As Avg_pizzas_per_order
From pizza_sales;


----B. Daily Trend for Total Orders
SELECT 
    TO_CHAR(order_date, 'Day') AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Day');


---C. Monthly Trend for Orders
SELECT 
    TO_CHAR(order_date, 'Month') AS month_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY TO_CHAR(order_date, 'Month')
Order By total_orders Desc;


---D. % of Sales by Pizza Category
SELECT 
    pizza_category,
    SUM(total_price) AS total_sales,
    ROUND(
        SUM(total_price) * 100.0 / 
        (SELECT SUM(total_price) 
         FROM pizza_sales 
         WHERE EXTRACT(MONTH FROM order_date) = 1),
    2) AS percentage
FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) = 1
GROUP BY pizza_category;

---E. % of Sales by Pizza Size
SELECT 
    pizza_size,
    SUM(total_price) AS total_sales,
    ROUND(
        SUM(total_price) * 100.0 / 
        (SELECT SUM(total_price) 
         FROM pizza_sales 
         WHERE EXTRACT(MONTH FROM order_date) = 1),
    2) AS percentage
FROM pizza_sales
WHERE EXTRACT(MONTH FROM order_date) = 1
GROUP BY pizza_size;

--F. Total Pizzas Sold by Pizza Category
Select pizza_name,
	Sum(total_price) As Total_revenue 
From pizza_sales
Group By pizza_name
Order By total_revenue Desc

--G. Top 5 Pizzas by Revenue
Select pizza_name,
	Sum(total_price) As Total_revenue 
From pizza_sales
Group By pizza_name
Order By total_revenue Desc
Limit 5;


--H. Bottom 5 Pizzas by Revenue
Select pizza_name,
	Sum(total_price) As Total_revenue 
From pizza_sales
Group By pizza_name
Order By total_revenue ASC
Limit 5;


--I. Top 5 Pizzas by Quantity
Select Pizza_name,
	Sum(quantity) As Total_Pizza_Sold
From pizza_sales
Group By pizza_name
Order By Total_pizza_Sold Desc
Limit 5;


--J. Bottom 5 Pizzas by Quantity
Select Pizza_name,
	Sum(quantity) As Total_Pizza_Sold
From pizza_sales
Group By pizza_name
Order By Total_pizza_Sold Asc
Limit 5;

--K. Top 5 Pizzas by Total Orders
Select pizza_name,
	Count(Distinct order_id) As Total_orders
From pizza_sales
Group By pizza_name
Order By Total_orders Desc
Limit 5;

--L. Bottom 5 Pizzas by Total Orders
Select pizza_name,
	Count(Distinct order_id) As Total_orders
From pizza_sales
Group By pizza_name
Order By Total_orders Asc
Limit 5;