WITH top_states AS (
    SELECT
        state
    FROM aqibydayandstate
    GROUP BY state
    ORDER BY COUNT(DISTINCT area) DESC
    LIMIT 10
)

SELECT
    monthname(date) AS month,
    EXTRACT(MONTH FROM date) AS month_no,
    ROUND(AVG(aqi_value), 2) AS avg_aqi
FROM aqibydayandstate
WHERE state IN (SELECT state FROM top_states)
GROUP BY
    monthname(date),
    EXTRACT(MONTH FROM date)
ORDER BY avg_aqi DESC;