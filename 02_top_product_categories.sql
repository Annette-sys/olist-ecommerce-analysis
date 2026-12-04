SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'uncategorized') AS category_name,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price), 2) AS total_item_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY category_name
ORDER BY total_item_revenue DESC
LIMIT 10;