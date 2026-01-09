-- Calculate total inventory value
SELECT 
    category,
    SUM(stock_quantity) AS total_units,
    SUM(stock_quantity * price) AS inventory_value
FROM Products
GROUP BY category
UNION ALL
SELECT 
    'TOTAL' AS category,
    SUM(stock_quantity),
    SUM(stock_quantity * price)
FROM Products;