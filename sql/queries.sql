USE tour_firm;

-- 1. Путівки за ціною, що не перевищує вказану клієнтом
SELECT *
FROM `tour`
WHERE `price` <= 3300;

-- 2. Всі варіанти відпочинку в зазначеній країні в зазначені терміни
SELECT t.id, t.title AS tour_title, c.name AS country_name, s.city, e.name AS event_name, e.description AS event_description, e.time_start, e.time_end
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN event AS e ON s.id = e.station_id
JOIN country AS c ON s.country_id = c.id
WHERE c.name = 'France'
AND e.time_start >= '2023-05-15'
AND e.time_end <= '2023-05-19';

-- 3. Скільки буде коштувати оформлення візи за умови покупки зазначеної путівки
SELECT t.id AS tour_id, t.title AS tour_title,
    SUM(CASE
            WHEN vc.country_whitelisted = 1 THEN 0
            ELSE vc.price_standard
        END) AS standard_visa_cost,
    SUM(CASE
            WHEN vc.country_whitelisted = 1 THEN 0
            ELSE vc.price_fast
        END) AS fast_visa_cost
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN country AS c ON s.country_id = c.id
JOIN visa_country AS vc ON c.id = vc.country_id
WHERE t.id = 5
GROUP BY t.id, t.title;

-- 4. Які путівки дозволяють відпочити в зазначені терміни і не припускають використання літака як засобу переміщення
SELECT t.id AS tour_id, t.title AS tour_title
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN event AS e ON s.id = e.station_id
WHERE e.time_start >= '2023-05-15'
  AND e.time_end <= '2025-05-18'
  AND s.transport_arrival != 'plane';

-- 5. «Палаючі» путівки
SELECT *
FROM tour
WHERE DATE_ADD(date_start, INTERVAL 5 DAY) >= CURDATE();

-- 6. Доступні знижки
SELECT *
FROM discount;

-- 7. Найдорожча путівка, наявна на поточний день
SELECT *
FROM tour
WHERE date_start <= CURDATE()
ORDER BY price DESC
LIMIT 1;

-- 8. Путівки, що користуються найбільшим попитом
SELECT t.id, t.title, COUNT(tc.tour_id) AS popularity
FROM tour AS t
LEFT JOIN tour_card AS tc ON t.id = tc.tour_id
GROUP BY t.id, t.title
ORDER BY popularity DESC;
