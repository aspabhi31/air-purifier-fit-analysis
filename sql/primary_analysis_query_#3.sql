-- Primary Analysis
-- 3. Does AQI improve on weekends vs weekdays in Indian metro cities (Delhi, Mumbai, Chennai, Kolkata, Bengaluru, Hyderabad, 
-- Ahmedabad, Pune)? (Consider data from last 1 year)
WITH metro_aqi AS (
    SELECT
        area,
        CASE
            WHEN dayofweek(date) IN (0, 6) THEN 'Weekend'
            ELSE 'Weekday'
        END AS day_type,
        AVG(aqi_value) AS avg_aqi
    FROM aqibydayandstate
    WHERE date >= (SELECT MAX(date) AS latest_date
FROM aqibydayandstate) - INTERVAL '1 year'
      AND area IN (
            'Delhi',
            'Mumbai',
            'Chennai',
            'Kolkata',
            'Bengaluru',
            'Hyderabad',
            'Ahmedabad',
            'Pune'
      )
    GROUP BY area, day_type
)

SELECT
    area,
    ROUND(MAX(CASE WHEN day_type='Weekday' THEN avg_aqi END),2) AS weekday_avg_aqi,
    ROUND(MAX(CASE WHEN day_type='Weekend' THEN avg_aqi END),2) AS weekend_avg_aqi,
    ROUND(
        MAX(CASE WHEN day_type='Weekday' THEN avg_aqi END) -
        MAX(CASE WHEN day_type='Weekend' THEN avg_aqi END),
        2
    ) AS improvement,
    CASE
        WHEN MAX(CASE WHEN day_type='Weekend' THEN avg_aqi END) <
             MAX(CASE WHEN day_type='Weekday' THEN avg_aqi END)
        THEN 'Improved'
        ELSE 'Not Improved'
    END AS weekend_effect
FROM metro_aqi
GROUP BY area
ORDER BY improvement DESC;
