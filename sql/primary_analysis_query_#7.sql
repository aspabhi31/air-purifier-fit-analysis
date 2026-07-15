-- Primary Analysis
-- 7. List the top 5 states with high EV adoption and analyse if their average AQI is significantly better compared to states with
-- lower EV adoption
WITH ev_adoption AS (
    SELECT
        state,
        SUM(CAST(value AS BIGINT)) AS total_ev
    FROM vehiclesbystate
    WHERE fuel IN ('ELECTRIC', 'PURE EV')
    GROUP BY state
),

top5_states AS (
    SELECT state
    FROM ev_adoption
    ORDER BY total_ev DESC
    LIMIT 5
),

avg_aqi AS (
    SELECT
        state,
        ROUND(AVG(aqi_value),2) AS avg_aqi
    FROM aqibydayandstate
    GROUP BY state
)
-- SELECT *
-- FROM top5_states;
SELECT
    CASE
        WHEN a.state IN (SELECT state FROM top5_states)
        THEN 'Top 5 EV Adoption'
        ELSE 'Other States'
    END AS state_group,

    COUNT(*) AS number_of_states,
    ROUND(AVG(avg_aqi),2) AS average_aqi
FROM avg_aqi a
GROUP BY state_group;
