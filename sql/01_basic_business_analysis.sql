-- 1. Show the top 10 highest-value sales transactions.

SELECT
    order_id,
    customer_name,
    product_name,
    sales,
    profit
FROM superstore
ORDER BY sales DESC
LIMIT 10;

-- 2. Find all transactions with negative profit.

SELECT
    order_id,
    product_name,
    sales,
    profit
FROM superstore
WHERE profit < 0
ORDER BY profit ASC;

-- 3. Find furniture sales in the west region.

SELECT *
FROM superstore
WHERE category = 'Furniture'
AND region = 'West';

-- 4. Calculate total sales and total profit by category.

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- 5. Calculate regional performance.

SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Find sub-categories generating negative profit.

SELECT
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- 7. Calculate yearly and monthly sales.

 SELECT
    EXTRACT(YEAR FROM order_date) AS sales_year,
    EXTRACT(MONTH FROM order_date) AS sales_month,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY sales_year, sales_month;

-- 8. Find the best performing month by revenue.

SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS sales_month,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY total_sales DESC
LIMIT 1;

-- 9. Calculate profit margin by category.

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM superstore
GROUP BY category
ORDER BY profit_margin_percentage DESC;
