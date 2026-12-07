/*
https://sql-ex.ru/learn_exercises.php?LN=26
Find out the average price of PCs and laptops produced by maker A.

*/

WITH maker_a_models AS (
    SELECT DISTINCT model
    FROM product
    WHERE maker = 'A'
),
maker_a_prices AS (
    SELECT price
    FROM pc
    WHERE model IN (
        SELECT model
        FROM maker_a_models
    )

    UNION ALL

    SELECT price
    FROM laptop
    WHERE model IN (
        SELECT model
        FROM maker_a_models
    )
)
SELECT AVG(price) AS average_price
FROM maker_a_prices;