-- Secondary Analysis
-- 3. What is the relationship between a city’s population size and its average AQI — do larger cities always suffer from worse 
-- air quality? (Consider 2024 population and AQI data for this)
WITH avg_aqi AS (
    SELECT
        area,
        ROUND(AVG(aqi_value), 2) AS average_aqi
    FROM aqibydayandstate
    WHERE YEAR(date) = 2024
    GROUP BY area
)

SELECT
    p.city,
    p.population,
    a.average_aqi
FROM citypopulation2024 p
JOIN avg_aqi a
    ON LOWER(TRIM(p.city)) = LOWER(TRIM(a.area))
ORDER BY p.population DESC;