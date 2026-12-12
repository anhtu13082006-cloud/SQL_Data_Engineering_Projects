SELECT 
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'job_postings_fact';

DESCRIBE 
SELECT job_title_short,
    salary_year_avg
FROM job_postings_fact;

SELECT job_id::VARCHAR, company_id::VARCHAR                   -- ép thành chuỗi
FROM job_postings_fact
LIMIT 10;

SELECT CAST(job_id AS VARCHAR), CAST(company_id AS VARCHAR)   -- ép thành chuỗi
FROM job_postings_fact
LIMIT 10;

SELECT (job_id::VARCHAR || '-' || company_id::VARCHAR) AS job_company_id
FROM job_postings_fact
LIMIT 10;

SELECT CAST(job_id AS VARCHAR) || '-' || CAST(company_id AS VARCHAR) AS job_company_id
FROM job_postings_fact
LIMIT 10;
