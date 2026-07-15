-- Primary Analysis
-- 2. List out top 2 and bottom 2 prominent pollutants for each state of southern India. (Consider data post covid: 2022 onwards)
WITH pollutant_avg AS (
    SELECT state, prominent_pollutants, ROUND(AVG(aqi_value), 2) AS avg_aqi
    FROM aqibydayandstate
    WHERE date >= '2022-01-01' AND state IN (
            'Andhra Pradesh',
            'Karnataka',
            'Kerala',
            'Tamil Nadu',
            'Telangana'
      ) AND prominent_pollutants IS NOT NULL
    GROUP BY state, prominent_pollutants
),
ranked AS (
    SELECT *, DENSE_RANK() OVER (
               PARTITION BY state
               ORDER BY avg_aqi DESC
           ) AS highest_rank, DENSE_RANK() OVER (
               PARTITION BY state
               ORDER BY avg_aqi ASC
           ) AS lowest_rank
    FROM pollutant_avg
)
SELECT state, prominent_pollutants, avg_aqi,
    CASE
        WHEN highest_rank <= 2 THEN 'Top 2'
        WHEN lowest_rank <= 2 THEN 'Bottom 2'
    END AS category
FROM ranked
WHERE highest_rank <= 2 OR lowest_rank <= 2
ORDER BY state, category DESC, avg_aqi DESC;