-- Query 3: Revenue by Country
-- Business question: Which regions drive the most revenue?
-- Skills: GROUP BY, SUM, COUNT, ROUND

SELECT
    country,
    COUNT(DISTINCT invoice_no)                            AS total_orders,
    COUNT(DISTINCT customer_id)                           AS unique_customers,
    ROUND(SUM(quantity * unit_price)::NUMERIC, 2)        AS total_revenue,
    ROUND(SUM(quantity * unit_price)::NUMERIC * 100.0 /
          SUM(SUM(quantity * unit_price)::NUMERIC) 
          OVER(), 2)                                      AS revenue_pct
FROM transactions
WHERE quantity   > 0
  AND unit_price > 0
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;