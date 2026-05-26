-- Query 4: Average Order Value by Month
-- Business question: Is the average basket size growing over time?
-- Skills: Subquery, AVG, GROUP BY

SELECT
    month,
    ROUND(AVG(order_value)::NUMERIC, 2)                  AS avg_order_value,
    ROUND(MIN(order_value)::NUMERIC, 2)                  AS min_order_value,
    ROUND(MAX(order_value)::NUMERIC, 2)                  AS max_order_value
FROM (
    SELECT
        TO_CHAR(invoice_date, 'YYYY-MM')                 AS month,
        invoice_no,
        SUM(quantity * unit_price)                       AS order_value
    FROM transactions
    WHERE quantity   > 0
      AND unit_price > 0
    GROUP BY TO_CHAR(invoice_date, 'YYYY-MM'), invoice_no
) AS order_totals
GROUP BY month
ORDER BY month;