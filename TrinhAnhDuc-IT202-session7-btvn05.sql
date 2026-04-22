SELECT 
    c.title,
    c.price,
    c.price - avg_table.avg_price AS Price_Difference
FROM Courses c
CROSS JOIN (
    SELECT AVG(price) AS avg_price 
    FROM Courses
) avg_table;