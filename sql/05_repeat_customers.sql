-- Query 5: Repeat Customer Analysis
-- Business question: Which customers buy most frequently?
-- Skills: GROUP BY, COUNT, HAVING, ORDER BY

SELECT
    customer_id,
    COUNT(DISTINCT invoice_no)                            AS total_orders,
    ROUND(SUM(quantity * unit_price)::NUMERIC, 2)        AS total_spent,
    ROUND(AVG(quantity * unit_price)::NUMERIC, 2)        AS avg_order_value,
    MIN(TO_CHAR(invoice_date, 'YYYY-MM-DD'))              AS first_order,
    MAX(TO_CHAR(invoice_date, 'YYYY-MM-DD'))              AS last_order
FROM transactions
WHERE quantity    > 0
  AND unit_price  > 0
  AND customer_id != 'Guest'
GROUP BY customer_id
HAVING COUNT(DISTINCT invoice_no) > 5
ORDER BY total_orders DESC
LIMIT 10;