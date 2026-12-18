-- Array Intro
SELECT ['python', 'sql', 'r'] AS skill_array;

WITH skills AS (
    SELECT 'python' AS skill
    UNION ALL
    SELECT 'sql'
    UNION ALL
    SELECT 'r'
)
SELECT ARRAY_AGG(skill) AS skill_array
FROM skills;