/*
https://sql-ex.ru/learn_exercises.php?LN=28
Using Product table, find out the number of makers who produce only one model.
*/

SELECT COUNT(*) AS single_model_makers
FROM (
    SELECT maker
    FROM product
    GROUP BY maker
    HAVING COUNT(model) = 1
) AS single_model_maker_rows;