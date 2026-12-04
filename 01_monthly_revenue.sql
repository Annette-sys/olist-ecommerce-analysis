WITH order_payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS order_total_payment
    FROM order_payments
    GROUP BY order_id
)
SELECT
    strftime('%Y-%m', o.order_purchase_timestamp) AS order_month,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(SUM(opt.order_total_payment), 2) AS total_revenue,
    ROUND(AVG(opt.order_total_payment), 2) AS avg_order_value
FROM orders o
JOIN order_payment_totals opt
    ON o.order_id = opt.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL
GROUP BY order_month
ORDER BY order_month;