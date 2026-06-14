SELECT
    category,
    COUNT(*)                         AS total_sales,
    CAST(SUM(amount) AS DECIMAL(10,2))  AS total_revenue,
    ROUND(AVG(discount), 2)          AS avg_discount
FROM sales
GROUP BY category
ORDER BY total_revenue DESC, category ASC;