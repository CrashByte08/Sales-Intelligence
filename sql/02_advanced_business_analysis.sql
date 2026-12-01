-- 1. Find customers whose total sales are above the average customer sales.

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
HAVING SUM(sales) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT
            customer_id,
            SUM(sales) AS customer_total
        FROM superstore
        GROUP BY customer_id
    ) AS customer_averages
)
ORDER BY total_sales DESC;

-- 2. Find products with above-average total sales.

SELECT
    product_id,
    product_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY product_id, product_name
HAVING SUM(sales) > (
    SELECT AVG(product_sales)
    FROM (
        SELECT
            product_id,
            SUM(sales) AS product_sales
        FROM superstore
        GROUP BY product_id
    ) AS product_averages
)
ORDER BY total_sales DESC;

-- 3. Find customers who purchased both Furniture and Technology.

WITH furniture_customers AS (
    SELECT
        customer_id,
        SUM(sales) AS furniture_sales
    FROM superstore
    WHERE category = 'Furniture'
    GROUP BY customer_id
),
technology_customers AS (
    SELECT
        customer_id,
        SUM(sales) AS technology_sales
    FROM superstore
    WHERE category = 'Technology'
    GROUP BY customer_id
)
SELECT
    f.customer_id,
    f.furniture_sales,
    t.technology_sales,
    f.furniture_sales + t.technology_sales AS combined_sales
FROM furniture_customers f
INNER JOIN technology_customers t
    ON f.customer_id = t.customer_id
ORDER BY combined_sales DESC;

-- 4. Compare customer sales and profit.

WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY customer_id
),
customer_profits AS (
    SELECT
        customer_id,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY customer_id
)
SELECT
    cs.customer_id,
    cs.total_sales,
    cp.total_profit
FROM customer_sales cs
INNER JOIN customer_profits cp
    ON cs.customer_id = cp.customer_id
ORDER BY cs.total_sales DESC;

-- 5. Rank sub-categories by sales within each category.

SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(sales) DESC
    ) AS category_sales_rank
FROM superstore
GROUP BY category, sub_category
ORDER BY category, category_sales_rank;

-- 6. Calculate a monthly running sales total.

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date)::date AS sales_month,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT
    sales_month,
    total_sales,
    SUM(total_sales) OVER (
        ORDER BY sales_month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total_sales
FROM monthly_sales
ORDER BY sales_month;

-- 7. Rank the top 3 products by profit within each category.

WITH product_ranking AS (
    SELECT
        category,
        product_name,
        SUM(profit) AS total_profit,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY SUM(profit) DESC
        ) AS product_rank
    FROM superstore
    GROUP BY category, product_name
)
SELECT *
FROM product_ranking
WHERE product_rank <= 3
ORDER BY category, product_rank;

-- 8. Calculate profitability across discount groups.

SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.10 THEN '1-10%'
        WHEN discount <= 0.20 THEN '10-20%'
        WHEN discount <= 0.30 THEN '20-30%'
        WHEN discount <= 0.50 THEN '30-50%'
        ELSE 'Above 50%'
    END AS discount_group,

    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,

    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage

FROM superstore
GROUP BY discount_group
ORDER BY MIN(discount);

-- 9. Find the biggest loss-making sub-categories

SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

-- 10. Subcategory Profitability Analysis

SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM superstore
GROUP BY
    category,
    sub_category
ORDER BY
    total_profit DESC;

-- 11. Top 10 products by sales.

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC
LIMIT 10;
