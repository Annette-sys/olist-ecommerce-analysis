SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS order_count,
    ROUND(
        100.0 * COUNT(DISTINCT order_id) / SUM(COUNT(DISTINCT order_id)) OVER (),
        2
    ) AS pct_of_orders,
    ROUND(AVG(payment_value), 2) AS avg_payment_value
FROM order_payments
WHERE payment_type IS NOT NULL
  AND payment_type != 'not_defined'
GROUP BY payment_type
ORDER BY order_count DESC;