-- .read Lessons/1.21/1.21_DDL_DML_Pt1.sql

CREATE DATABASE IF NOT EXISTS jobs_mart;

-- xem danh sách các cơ sở dữ liệu
SHOW DATABASES;

--xóa cơ sở dữ liệu nếu tồn tại
DROP DATABASE IF EXISTS jobs_mart;

-- xem danh sách các bảng trong cơ sở dữ liệu hiện tại
SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

-- xem schema, table, column, data type, ... trong cơ sở dữ liệu hiện tại
SELECT *
FROM information_schema.schemata;

-- tạo schema mới
CREATE SCHEMA IF NOT EXISTS jobs_mart.staging;

-- sử dụng schema staging để tạo bảng tạm thời
USE jobs_mart;

CREATE TABLE IF NOT EXISTS preferred_roles(
    role_id INTEGER,
    role_name VARCHAR
);

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';





CREATE TABLE IF NOT EXISTS staging.preferred_roles(
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

INSERT INTO staging.preferred_roles(role_id, role_name)
VALUES 
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer');

INSERT INTO staging.preferred_roles(role_id, role_name)
VALUES 
    (3, 'Software Engineer');

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_roles BOOLEAN;

SELECT *
From staging.priority_roles;

UPDATE staging.priority_roles
SET preferred_roles = 1
WHERE role_id = 4;

DROP TABLE IF EXISTS staging.preferred_roles;

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'job_postings_fact';
DESCRIBE job_postings_fact;