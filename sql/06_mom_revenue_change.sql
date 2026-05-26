-- Query 6: Month over Month Revenue Change
-- Business question: Is revenue growing or shrinking each month?
-- Skills: Window functions, LAG, CTE

WITH monthly_revenue AS (
    SELECT
        TO_CHAR(invoice_date, 'YYYY-MM')                 AS month,
        ROUND(SUM(quantity * unit_price)::NUMERIC, 2)    AS revenue
    FROM transactions
    WHERE quantity   > 0
      AND unit_price > 0
    GROUP BY TO_CHAR(invoice_date, 'YYYY-MM')
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)                   AS prev_month_revenue,
    ROUND(revenue - LAG(revenue) 
          OVER (ORDER BY month), 2)                      AS change,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY month))
          / LAG(revenue) OVER (ORDER BY month) * 100, 1) AS change_pct
FROM monthly_revenue
ORDER BY month;