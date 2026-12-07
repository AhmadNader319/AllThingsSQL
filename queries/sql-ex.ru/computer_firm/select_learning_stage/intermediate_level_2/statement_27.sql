/*
https://sql-ex.ru/learn_exercises.php?LN=27
Find out the average hard disk drive capacity of PCs
produced by makers who also manufacture printers.

*/

SELECT
    p.maker,
    AVG(pc.hd) AS avg_hd
FROM product AS p
INNER JOIN pc
    ON p.model = pc.model
WHERE p.maker IN (
    SELECT maker
    FROM product
    WHERE type = 'PC'

    INTERSECT

    SELECT maker
    FROM product
    WHERE type = 'Printer'
)
GROUP BY p.maker
