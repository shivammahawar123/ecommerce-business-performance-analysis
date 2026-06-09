/*
====================================================
Revenue Analysis
Project: E-Commerce Business Performance Analysis
====================================================

Business Questions

1. What is the total marketplace revenue?

2. What is the average order value?

3. Which categories generate the most revenue?

4. Which states generate the most revenue?

5. Which sellers generate the most revenue?

====================================================
*/



-- Total Marketplace Revenue

SELECT
    ROUND(SUM(order_value), 2) AS total_revenue
FROM master_ecommerce;



-- Average Order Value

SELECT
    ROUND(
        SUM(order_value) /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM master_ecommerce;



-- Top 10 Revenue Categories

SELECT
    product_category_name_english,
    ROUND(SUM(order_value), 2) AS revenue
FROM master_ecommerce
GROUP BY product_category_name_english
ORDER BY revenue DESC
LIMIT 10;



-- Top 10 Revenue States

SELECT
    customer_state,
    ROUND(SUM(order_value), 2) AS revenue
FROM master_ecommerce
GROUP BY customer_state
ORDER BY revenue DESC
LIMIT 10;



-- Top 10 Revenue Sellers

SELECT
    seller_id,
    ROUND(SUM(order_value), 2) AS revenue
FROM master_ecommerce
GROUP BY seller_id
ORDER BY revenue DESC
LIMIT 10;



-- Revenue Contribution By State

SELECT
    customer_state,
    ROUND(
        SUM(order_value),
        2
    ) AS revenue,

    ROUND(
        100.0 * SUM(order_value)
        / SUM(SUM(order_value)) OVER (),
        2
    ) AS revenue_share_pct

FROM master_ecommerce

GROUP BY customer_state

ORDER BY revenue DESC;



-- Revenue Share By Category

SELECT
    product_category_name_english,

    ROUND(
        SUM(order_value),
        2
    ) AS revenue,

    ROUND(
        100.0 * SUM(order_value)
        / SUM(SUM(order_value)) OVER (),
        2
    ) AS revenue_share_pct

FROM master_ecommerce

GROUP BY product_category_name_english

ORDER BY revenue DESC

LIMIT 10;



-- Seller Revenue Ranking

SELECT
    seller_id,

    ROUND(
        SUM(order_value),
        2
    ) AS revenue,

    RANK() OVER (
        ORDER BY SUM(order_value) DESC
    ) AS revenue_rank

FROM master_ecommerce

WHERE seller_id IS NOT NULL

GROUP BY seller_id

ORDER BY revenue_rank

LIMIT 10;


-- Data Quality Check

SELECT
    COUNT(*) AS missing_seller_records
FROM master_ecommerce
WHERE seller_id IS NULL;

