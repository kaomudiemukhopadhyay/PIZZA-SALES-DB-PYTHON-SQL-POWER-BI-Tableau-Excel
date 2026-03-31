
USE [Pizza Sales DB];
GO
Select * from pizza_sales

-- 1)Total Revenue-Sum of total price of all pizza orders

select sum(total_price) as Total_Revenue
from pizza_sales

--2)Average Order Value:The average amount spent per order,calculated by dividing the total  revenue by the total number of orders

select sum(total_price)/count(distinct order_id) as Avg_Order_Value  from pizza_sales

--3)Total pizza solds :sum of all the quantities of all pizza sold
select sum(quantity) as Total_pizza_sold from pizza_sales 

--4)Total Orders:Total number of orders placed
select count(Distinct order_id) as Total_Orders from pizza_sales

--5)Average pizzas per order:The average number of pizzas sold per order ,calculated by dividing the total number of pizzas sold by the total number of orders
-- KPI: Average Pizzas per Order
SELECT 
    CAST(
        CAST(SUM(quantity) AS DECIMAL(10,2)) -- convert total pizzas to decimal
        /
        COUNT(DISTINCT order_id)             -- count unique orders
    AS DECIMAL(10,2))                        -- format result to 2 decimal places
AS Avg_Pizzas_Per_Order
FROM pizza_sales;

--CHARTS Requirement
--1)Daily Trend for Total Orders:-- Purpose: Analyze daily order trend and identify peak business days
-- KPI: Daily Trend for Total Orders

SELECT 
    DATENAME(DW, order_date) AS order_day,      -- Extract day name (Mon, Tue...)
    COUNT(DISTINCT order_id) AS Total_Orders    -- Count unique orders
FROM pizza_sales
GROUP BY 
    DATENAME(DW, order_date),                  -- Group by day name
    DATEPART(WEEKDAY, order_date)              -- Needed for correct sorting
ORDER BY 
    DATEPART(WEEKDAY, order_date);             -- Sort in proper day order

    --2)KPI: Monthly Trend for Total Orders: Purpose: Analyze order trends across months to identify seasonality and peak periods

SELECT 
    DATENAME(MONTH, order_date) AS Month_Name,   -- Extract month name (Jan, Feb...)
    COUNT(DISTINCT order_id) AS Total_Orders      -- Count unique orders
FROM pizza_sales
GROUP BY 
    DATENAME(MONTH, order_date),                 -- Group by month name
    MONTH(order_date)                            -- Required for correct month sorting
ORDER BY 
    MONTH(order_date);                           -- Sort months Jan → Dec

    --3) Percentage of Sales by Pizza Category -- KPI: Percentage of Sales by Pizza Category
    -- Purpose: Identify contribution of each pizza category to total revenue
    -- KPI: Percentage of Sales by Pizza Category (January)
-- Purpose: Analyze category-wise revenue contribution for a specific month (Jan)

SELECT 
    pizza_category,                              -- Pizza category (Classic, Veggie, etc.)
    SUM(total_price) AS Total_Sales,             -- Total revenue per category (Jan)
    ROUND(
        SUM(total_price) * 100.0 /               -- Category revenue (Jan)
        (SELECT SUM(total_price) 
         FROM pizza_sales 
         WHERE MONTH(order_date) = 1),           -- Total revenue for Jan only
    2) AS PCT                                    -- Percentage contribution
FROM pizza_sales
WHERE MONTH(order_date) = 1                      -- Filter only January data
GROUP BY 
    pizza_category                               -- Group by category
ORDER BY 
    PCT DESC;                                    -- Sort highest contribution first

 -- 4)KPI: Percentage of Sales by Pizza Size
-- Purpose: Identify which pizza size contributes most to total revenue
SELECT 
    pizza_size,                                 -- Size of pizza (S, M, L, XL)
    SUM(total_price) AS Total_Sales,             -- Revenue per size
    ROUND(
        SUM(total_price) * 100.0 /               -- Size-wise revenue
        (SELECT SUM(total_price) FROM pizza_sales), -- Total revenue
    2) AS PCT                                   -- Percentage contribution
FROM pizza_sales
GROUP BY 
    pizza_size                                  -- Group by size
ORDER BY 
    PCT DESC;                                   -- Highest contribution first

 --5) KPI: Total Pizzas Sold by Category
-- Purpose: Compare total quantity sold across pizza categories

SELECT 
    pizza_category,                             -- Category (Classic, Veggie, etc.)
    SUM(quantity) AS Total_Pizzas_Sold          -- Total pizzas sold
FROM pizza_sales
GROUP BY 
    pizza_category                             -- Group by category
ORDER BY 
    Total_Pizzas_Sold DESC;                    -- Highest selling category first

    -- 6)KPI: Top 5 Best-Selling Pizzas
-- Purpose: Identify most popular pizzas based on quantity sold
SELECT TOP 5 pizza_name,                                 -- Pizza name
SUM(total_price) AS Total_Revenue                -- Total quantity sold
FROM pizza_sales
GROUP BY pizza_name                                 -- Group by pizza
ORDER BY Total_Revenue DESC;                           -- Highest selling first

-- 7)KPI: Bottom 5 Least-Selling Pizzas
-- Purpose: Identify underperforming pizzas for optimization
SELECT TOP 5
    pizza_name,                                -- Pizza name
    SUM(total_price) AS Total_Revenue                -- Total quantity sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC;                            -- Lowest selling first

--6) Top 5 Best Sellers (By Quantity)
-- KPI: Top 5 Best-Selling Pizzas
-- Purpose: Identify most popular pizzas based on quantity sold

SELECT TOP 5
    pizza_name,                                 -- Pizza name
    SUM(quantity) AS Total_Quantity              -- Total quantity sold
FROM pizza_sales
GROUP BY  pizza_name                                 -- Group by pizza
ORDER BY Total_Quantity DESC;                           -- Highest selling first

--7) Bottom 5 Worst Sellers
-- KPI: Bottom 5 Least-Selling Pizzas
-- Purpose: Identify underperforming pizzas for optimization
SELECT TOP 5
    pizza_name,                                -- Pizza name
    SUM(quantity) AS Total_Quantity              -- Total quantity sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity ASC;                            -- Lowest selling first

--8) Top 5 count-highest
SELECT TOP 5
    pizza_name,                                
    count(distinct order_id) AS Total_Orders              
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders Desc; 

--) Top 5 count-lowest
SELECT TOP 5
    pizza_name,                                
    count(distinct order_id) AS Total_Orders              
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ; 

