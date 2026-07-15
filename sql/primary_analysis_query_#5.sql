-- Primary Analysis
-- 5. For the city of Bengaluru, how many days fell under each air quality category (e.g., Good, Moderate, Poor, etc.) between March 
-- and May 2025?
SELECT
    air_quality_status,
    COUNT(*) AS total_days
FROM aqibydayandstate
WHERE area = 'Bengaluru'
  AND date BETWEEN DATE '2025-03-01' AND DATE '2025-05-31'
GROUP BY air_quality_status
ORDER BY CASE air_quality_status
    WHEN 'Good' THEN 1
    WHEN 'Satisfactory' THEN 2
    WHEN 'Moderate' THEN 3
    WHEN 'Poor' THEN 4
    WHEN 'Very Poor' THEN 5
    WHEN 'Severe' THEN 6
END;