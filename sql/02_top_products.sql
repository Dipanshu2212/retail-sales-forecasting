-- Query 2: Top 10 Products by Revenue
-- Business question: Which products generate the most revenue?
-- Skills: GROUP BY, SUM, ORDER BY, LIMIT

SELECT
    stock_code,
    description,
    COUNT(DISTINCT invoice_no)                            AS times_ordered,
    SUM(quantity)                                         AS total_units_sold,
    ROUND(SUM(quantity * unit_price)::NUMERIC, 2)        AS total_revenue
FROM transactions
WHERE quantity   > 0
  AND unit_price > 0
GROUP BY stock_code, description
ORDER BY total_revenue DESC
LIMIT 10;