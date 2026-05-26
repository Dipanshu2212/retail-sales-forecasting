-- Query 7: Cumulative Revenue (Running Total)
-- Business question: How is revenue accumulating across the year?
-- Skills: Window functions, SUM OVER, CTE

WITH monthly_revenue AS (
    SELECT
        TO_CHAR(invoice_date, 'YYYY-MM')                     AS month,
        ROUND(SUM(quantity * unit_price)::NUMERIC, 2)        AS revenue
    FROM transactions
    WHERE quantity   > 0
      AND unit_price > 0
    GROUP BY TO_CHAR(invoice_date, 'YYYY-MM')
)
SELECT
    month,
    revenue,
    ROUND(SUM(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ), 2)                                                     AS cumulative_revenue,
    ROUND(SUM(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) / SUM(revenue) OVER () * 100, 1)                       AS pct_of_annual
FROM monthly_revenue
ORDER BY month;