-- Задание 1
WITH CarStats AS (
    SELECT c.name AS car_name, c.class AS car_class,
           AVG(r.position) AS average_position, COUNT(r.position) AS race_count
    FROM Cars c JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
Ranked AS (
    SELECT *, RANK() OVER(PARTITION BY car_class ORDER BY average_position) as rnk
    FROM CarStats
)
SELECT car_name, car_class, average_position, race_count
FROM Ranked
WHERE rnk = 1
ORDER BY average_position;

