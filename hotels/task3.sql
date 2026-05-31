-- Задание 3
WITH HotelCat AS (
    SELECT h.ID_hotel, h.name,
           CASE WHEN AVG(r.price) < 175 THEN 'Дешевый'
                WHEN AVG(r.price) <= 300 THEN 'Средний'
                ELSE 'Дорогой' END AS cat_name,
           CASE WHEN AVG(r.price) < 175 THEN 1
                WHEN AVG(r.price) <= 300 THEN 2
                ELSE 3 END AS cat_rank
    FROM Hotel h JOIN Room r ON h.ID_hotel = r.ID_hotel
    GROUP BY h.ID_hotel, h.name
)
SELECT c.ID_customer, c.name,
       CASE MAX(hc.cat_rank)
           WHEN 3 THEN 'Дорогой'
           WHEN 2 THEN 'Средний'
           ELSE 'Дешевый'
       END AS preferred_hotel_type,
       GROUP_CONCAT(DISTINCT hc.name ORDER BY hc.name SEPARATOR ',') AS visited_hotels
FROM Customer c
JOIN Booking b ON c.ID_customer = b.ID_customer
JOIN Room r ON b.ID_room = r.ID_room
JOIN HotelCat hc ON r.ID_hotel = hc.ID_hotel
GROUP BY c.ID_customer, c.name
ORDER BY FIELD(MAX(hc.cat_rank), 1, 2, 3);
