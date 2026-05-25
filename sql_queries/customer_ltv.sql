
SELECT 
    user_id,
    COUNT(DISTINCT order_id) as orders,
    ROUND(SUM(price_usd), 2) as lifetime_value
FROM orders
GROUP BY user_id
ORDER BY lifetime_value DESC
