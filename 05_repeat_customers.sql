WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
),
customer_segments AS (
    SELECT
        CASE
            WHEN total_orders > 1 THEN 'Repeat Customer (2+ orders)'
            ELSE 'One-Time Customer (1 order)'
        END AS customer_segment,
        customer_unique_id
    FROM customer_orders
)
SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_customers
FROM customer_segments
GROUP BY customer_segment
ORDER BY customer_count DESC;