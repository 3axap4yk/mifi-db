-- Задание 3

WITH car_avg AS (
    SELECT
        r.car                        AS car_name,
        ca.class                     AS car_class,
        AVG(r.position)              AS average_position,
        COUNT(r.race)                AS race_count
    FROM Results r
    JOIN Cars ca ON r.car = ca.name
    GROUP BY r.car, ca.class
),
class_avg AS (
    SELECT car_class, AVG(average_position) AS class_avg_position
    FROM car_avg
    GROUP BY car_class
),
best_classes AS (
    SELECT car_class
    FROM class_avg
    WHERE class_avg_position = (SELECT MIN(class_avg_position) FROM class_avg)
),
class_total_races AS (
    SELECT ca.class AS car_class, COUNT(r.race) AS total_races
    FROM Results r
    JOIN Cars ca ON r.car = ca.name
    WHERE ca.class IN (SELECT car_class FROM best_classes)
    GROUP BY ca.class
)
SELECT
    ca.car_name,
    ca.car_class,
    ca.average_position,
    ca.race_count,
    cl.country                       AS car_country,
    ctr.total_races
FROM car_avg ca
JOIN best_classes bc ON ca.car_class = bc.car_class
JOIN Classes cl      ON ca.car_class = cl.class
JOIN class_total_races ctr ON ca.car_class = ctr.car_class
ORDER BY ca.car_name;
