
SELECT 
    year_month,
    COUNT(DISTINCT order_id) as orders,
    COUNT(DISTINCT user_id) as customers,
    ROUND(SUM(price_usd), 2) as revenue
FROM orders
GROUP BY year_month
ORDER BY year_month
