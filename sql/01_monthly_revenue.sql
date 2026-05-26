sql-- Query 1: Monthly Revenue Trend
-- Business question: Which months generate the most revenue?
-- Skills: GROUP BY, SUM, ORDER BY

SELECT
    TO_CHAR(invoice_date, 'YYYY-MM')                       AS month,
    COUNT(DISTINCT invoice_no)                             AS total_orders,
    ROUND(SUM(quantity * unit_price)::NUMERIC, 2)         AS total_revenue,
    ROUND(AVG(quantity * unit_price)::NUMERIC, 2)         AS avg_order_value
FROM transactions
WHERE quantity   > 0
  AND unit_price > 0
GROUP BY TO_CHAR(invoice_date, 'YYYY-MM')
ORDER BY month;