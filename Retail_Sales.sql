SELECT * FROM retail_sales

1. What is the total revenue?

SELECT
    SUM(Sales) AS Total_Revenue
FROM retail_sales;

2. Which 5 product generate the most revenue?

SELECT
    Product,
    SUM(Sales) AS Total_Revenue
FROM retail_sales
GROUP BY Product
ORDER BY Total_Revenue DESC
LIMIT 5;

3. Which regions are most profitable?


SELECT
    Region,
    SUM(Profit) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;

4. What are the monthly sales trend?

SELECT
    EXTRACT(YEAR FROM Order_Date) AS Sales_Year,
    EXTRACT(MONTH FROM Order_Date) AS Sales_Month,
    SUM(Sales) AS Monthly_Revenue
FROM retail_sales
GROUP BY
    Sales_Year,
   	Sales_Month
ORDER BY Sales_Year, Sales_Month;

5. Label rows as valid, Return or Incomplete?

SELECT order_id, quantity,
  CASE
    WHEN quantity < 0 THEN 'Return'
    WHEN quantity IS NULL THEN 'Incomplete'
    ELSE 'Valid'
  END AS status
FROM retail_sales;

6. Find the best product per region?

SELECT region, product, SUM(sales) AS total_sales,
  DENSE_RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rank
FROM retail_sales
WHERE quantity > 0
GROUP BY region, product;

7. Find customers who placed more than one order.

WITH counts AS (
  SELECT customer_id, COUNT(*) AS orders
  FROM retail_sales
  WHERE customer_id IS NOT NULL
  GROUP BY customer_id
)
SELECT * FROM counts WHERE orders > 1 ORDER BY orders DESC;


