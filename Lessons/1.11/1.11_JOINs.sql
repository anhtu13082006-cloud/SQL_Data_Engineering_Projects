SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LIMIT 10;S