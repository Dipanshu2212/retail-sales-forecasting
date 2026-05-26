-- Query 8: Data Quality Audit
-- Business question: How clean is the raw data?
-- Skills: WHERE, IS NULL, CASE, COUNT

SELECT
    'Total Rows'                                          AS metric,
    COUNT(*)::TEXT                                        AS value
FROM transactions

UNION ALL

SELECT
    'Missing Customer ID',
    COUNT(*)::TEXT
FROM transactions
WHERE customer_id IS NULL

UNION ALL

SELECT
    'Missing Description',
    COUNT(*)::TEXT
FROM transactions
WHERE description IS NULL

UNION ALL

SELECT
    'Cancelled Orders (negative quantity)',
    COUNT(*)::TEXT
FROM transactions
WHERE quantity < 0

UNION ALL

SELECT
    'Negative Prices',
    COUNT(*)::TEXT
FROM transactions
WHERE unit_price < 0

UNION ALL

SELECT
    'Zero Price Items',
    COUNT(*)::TEXT
FROM transactions
WHERE unit_price = 0

UNION ALL

SELECT
    'Clean Rows (after all filters)',
    COUNT(*)::TEXT
FROM transactions
WHERE quantity    > 0
  AND unit_price  > 0
  AND description IS NOT NULL;