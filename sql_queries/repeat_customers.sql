
SELECT 
    user_id,
    COUNT(DISTINCT order_id) as purchase_count,
    ROUND(SUM(price_usd), 2) as total_spent,
    ROUND(AVG(price_usd), 2) as avg_order_value
FROM orders
GROUP BY user_id
HAVING purchase_count > 1
ORDER BY total_spent DESC
LIMIT 20
