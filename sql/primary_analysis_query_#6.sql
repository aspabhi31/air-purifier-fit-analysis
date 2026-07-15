-- Primary Analysis
-- 6. List the top two most reported disease illnesses in each state over the past three years, along with the corresponding 
-- average Air Quality Index (AQI) for that period. 
WITH latest_date AS (
    SELECT MAX(date) AS max_date
    FROM aqibydayandstate
),

disease_summary AS (
    SELECT
        state,
        disease_illness_name,
        SUM(cases) AS total_cases
    FROM diseasesanddeaths
    WHERE outbreak_starting_date >= (
        SELECT max_date - INTERVAL '3 years'
        FROM latest_date
    )
    GROUP BY state, disease_illness_name
),

ranked_diseases AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY state
               ORDER BY total_cases DESC
           ) AS disease_rank
    FROM disease_summary
),

aqi_summary AS (
    SELECT
        state,
        ROUND(AVG(aqi_value), 2) AS avg_aqi
    FROM aqibydayandstate
    WHERE date >= (
        SELECT max_date - INTERVAL '3 years'
        FROM latest_date
    )
    GROUP BY state
)

SELECT
    r.state,
    r.disease_illness_name,
    r.total_cases,
    a.avg_aqi
FROM ranked_diseases r
JOIN aqi_summary a
    ON r.state = a.state
WHERE disease_rank <= 2
ORDER BY
    r.state,
    disease_rank;