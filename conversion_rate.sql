USE ab_testing;
SELECT COUNT(*) FROM sessions;
SELECT 
    experiment_group,
    COUNT(*) AS users,
    SUM(converted) AS conversions,
    ROUND(AVG(converted), 4) AS conversion_rate
FROM sessions
GROUP BY experiment_group;


