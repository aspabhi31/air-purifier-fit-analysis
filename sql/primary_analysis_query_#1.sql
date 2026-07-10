WITH avg_aqi AS (
    SELECT area, AVG(aqi_value) AS avg_aqi
    FROM aqibydayandstate
    WHERE date BETWEEN '2024-12-01' AND '2025-05-31'
    GROUP BY area)
(SELECT area, ROUND(avg_aqi, 2) AS average_aqi, 'Highest' AS category
FROM avg_aqi
ORDER BY avg_aqi DESC
LIMIT 5)
UNION ALL
(SELECT area, ROUND(avg_aqi, 2) AS average_aqi, 'Lowest' AS category
FROM avg_aqi
ORDER BY avg_aqi ASC
LIMIT 5);
