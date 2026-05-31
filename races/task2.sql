-- Задание 2
WITH CarStats AS (
    SELECT c.name AS car_name, c.class AS car_class, cl.country AS car_country,
           AVG(r.position) AS average_position, COUNT(r.position) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, c.class, cl.country
)
SELECT car_name, car_class, average_position, race_count, car_country
FROM CarStats
ORDER BY average_position ASC, car_name ASC
LIMIT 1;