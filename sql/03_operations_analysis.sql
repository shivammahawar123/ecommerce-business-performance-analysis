/*
====================================================
Operations Analysis
Project: E-Commerce Business Performance Analysis
====================================================
*/


-- Average Delivery Time

SELECT
    ROUND(
        AVG(delivery_days)::numeric,
        2
    ) AS avg_delivery_days
FROM master_ecommerce;


-- Delayed Order Rate

SELECT
    ROUND(
        100.0 *
        COUNT(
            CASE
                WHEN is_delayed = TRUE
                THEN 1
            END
        )
        /
        COUNT(*),
        2
    ) AS delayed_order_rate
FROM master_ecommerce;


-- Rating Impact Of Delivery Delays

SELECT
    is_delayed,

    ROUND(
        AVG(review_score)::numeric,
        2
    ) AS avg_rating

FROM master_ecommerce

GROUP BY is_delayed;


-- Slowest Delivery States

SELECT
    customer_state,

    ROUND(
        AVG(delivery_days)::numeric,
        2
    ) AS avg_delivery_days

FROM master_ecommerce

GROUP BY customer_state

ORDER BY avg_delivery_days DESC

LIMIT 10;



-- Delivery Status Distribution

SELECT
    is_delayed,
    COUNT(*) AS orders
FROM master_ecommerce
GROUP BY is_delayed;


-- Delivery Share By Status

SELECT
    is_delayed,

    COUNT(*) AS orders,

    ROUND(
        (
            100.0 * COUNT(*)
            / SUM(COUNT(*)) OVER ()
        )::numeric,
        2
    ) AS order_share_pct

FROM master_ecommerce

GROUP BY is_delayed;

