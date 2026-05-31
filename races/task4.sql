-- Задание 4
WITH CarStats AS (
    SELECT c.name, c.class, cl.country,
           AVG(r.position) AS avg_pos, COUNT(r.position) AS race_count
    FROM Cars c JOIN Results r ON c.name = r.car
    JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, c.class, cl.country
),
ClassAvg AS (
    SELECT class, AVG(avg_pos) AS class_avg_pos, COUNT(*) AS car_count
    FROM CarStats
    GROUP BY class
)
SELECT cs.name AS car_name, cs.class AS car_class, cs.avg_pos AS average_position, 
       cs.race_count, cs.country AS car_country
FROM CarStats cs
JOIN ClassAvg ca ON cs.class = ca.class
WHERE ca.car_count >= 2 AND cs.avg_pos < ca.class_avg_pos
ORDER BY cs.class, cs.avg_pos;

