-- Typical questions a travel agency manager asks the database.
-- "Today" is fixed so that the results match the sample data.
-- For live use replace it with: SET @today = CURDATE();

USE tour_firm;
SET @today = '2023-12-21';

-- 1. Tours that cost no more than the client's budget
SELECT *
FROM tour
WHERE price <= 3300;

-- 2. What is available in a given country within given dates
SELECT t.id, t.title AS tour_title, c.name AS country_name, s.city,
       e.name AS event_name, e.description AS event_description,
       e.time_start, e.time_end
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN event AS e ON s.id = e.station_id
JOIN country AS c ON s.country_id = c.id
WHERE c.name = 'France'
  AND e.time_start >= '2023-05-15'
  AND e.time_end <= '2023-05-19';

-- 3. Visa cost for a chosen tour, standard and fast processing.
--    Whitelisted countries need no visa, so they cost 0.
SELECT t.id AS tour_id, t.title AS tour_title,
       SUM(CASE WHEN vc.country_whitelisted = 1 THEN 0
                ELSE vc.price_standard END) AS standard_visa_cost,
       SUM(CASE WHEN vc.country_whitelisted = 1 THEN 0
                ELSE vc.price_fast END) AS fast_visa_cost
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN country AS c ON s.country_id = c.id
JOIN visa_country AS vc ON c.id = vc.country_id
WHERE t.id = 5
GROUP BY t.id, t.title;

-- 4. Tours within given dates that involve no flights at all
SELECT DISTINCT t.id AS tour_id, t.title AS tour_title
FROM tour AS t
JOIN station AS s ON t.id = s.tour_id
JOIN event AS e ON s.id = e.station_id
WHERE e.time_start >= '2023-05-15'
  AND e.time_end <= '2025-05-18'
  AND NOT EXISTS (
      SELECT 1
      FROM station AS p
      WHERE p.tour_id = t.id
        AND p.transport_arrival = 'plane'
  );

-- 5. Last-minute tours: departure within the next 5 days
SELECT *
FROM tour
WHERE date_start BETWEEN @today AND DATE_ADD(@today, INTERVAL 5 DAY);

-- 6. Available discount levels
SELECT *
FROM discount;

-- 7. The most expensive tour that has not started yet
SELECT *
FROM tour
WHERE date_start >= @today
ORDER BY price DESC
LIMIT 1;

-- 8. Tours ranked by the number of sales
SELECT t.id, t.title, COUNT(tc.tour_id) AS popularity
FROM tour AS t
LEFT JOIN tour_card AS tc ON t.id = tc.tour_id
GROUP BY t.id, t.title
ORDER BY popularity DESC;
