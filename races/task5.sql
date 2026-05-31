-- Задание 5
WITH CarStats AS (
    SELECT c.name, c.class, cl.country,
           AVG(r.position) AS avg_pos, COUNT(r.position) AS race_count
    FROM Cars c JOIN Results r ON c.name = r.car
    JOIN Classes cl ON c.class = cl.class
    GROUP BY c.name, c.class, cl.country
),
ClassCounts AS (
    SELECT class, COUNT(*) AS low_position_count
    FROM CarStats
    WHERE avg_pos > 3.0
    GROUP BY class
),
MaxLowCount AS (
    SELECT MAX(low_position_count) as max_cnt
    FROM ClassCounts
),
ClassTotal AS (
    SELECT class, COUNT(DISTINCT r.race) AS total_races
    FROM Cars c JOIN Results r ON c.name = r.car
    GROUP BY c.class
)
SELECT cs.name AS car_name, cs.class AS car_class, cs.avg_pos AS average_position, 
       cs.race_count, cs.country AS car_country, ct.total_races, cc.low_position_count
FROM CarStats cs
JOIN ClassCounts cc ON cs.class = cc.class
JOIN ClassTotal ct ON cs.class = ct.class
JOIN MaxLowCount ml ON cc.low_position_count = ml.max_cnt
WHERE cs.avg_pos > 3.0
ORDER BY cc.low_position_count DESC, cs.class, cs.name;
