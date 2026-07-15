-- Primary Analysis
-- 1. List the top 5 and bottom 5 areas with highest average AQI. (Consider areas which contains data from last 6 months: 
-- December 2024 to May 2025)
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
