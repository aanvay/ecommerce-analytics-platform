
SELECT 
    p.product_name,
    COUNT(DISTINCT o.order_id) as total_orders,
    SUM(o.items_purchased) as total_items,
    ROUND(SUM(o.price_usd), 2) as total_revenue,
    ROUND(AVG(o.price_usd), 2) as avg_order_value
FROM orders o
JOIN products p ON o.primary_product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
