-- Subquery
SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
)
LIMIT 10;