/*
====================================================
Customer Analysis
Project: E-Commerce Business Performance Analysis
====================================================
*/


-- Total Customers

SELECT
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM master_ecommerce;


-- Repeat Purchase Rate

WITH customer_orders AS
(
    SELECT
        customer_unique_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM master_ecommerce
    GROUP BY customer_unique_id
)

SELECT
    ROUND(
        100.0 *
        COUNT(
            CASE
                WHEN total_orders > 1
                THEN 1
            END
        )
        /
        COUNT(*),
        2
    ) AS repeat_purchase_rate
FROM customer_orders;


-- Top Customer States

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS customers
FROM master_ecommerce
GROUP BY customer_state
ORDER BY customers DESC
LIMIT 10;


-- Customer Contribution By State

SELECT
    customer_state,

    COUNT(DISTINCT customer_unique_id) AS customers,

    ROUND(
        100.0 *
        COUNT(DISTINCT customer_unique_id)
        /
        SUM(
            COUNT(DISTINCT customer_unique_id)
        ) OVER (),
        2
    ) AS customer_share_pct

FROM master_ecommerce

GROUP BY customer_state

ORDER BY customers DESC;



-- Top 3 Customer States

SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS customers
FROM master_ecommerce
GROUP BY customer_state
ORDER BY customers DESC
LIMIT 3;


