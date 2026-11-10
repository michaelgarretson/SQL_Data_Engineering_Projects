/*
Task

Create a SQL file in the Lesson folder named 1.22.10.sql.
Use the company_jobs database.
Create a new table named job_postings_fact_year_salary by selecting data from the existing data_jobs.job_postings_fact table.
Select the following columns for the new table: job_id, job_title_short, job_posted_date, job_location, and salary_year_avg.
Filter the initial table creation so that only records with a non-null salary_year_avg are included.
Write a subsequent statement to DELETE any rows from your new job_postings_fact_year_salary table where the job_location is NULL.
Hint
Using CREATE TABLE ... AS (CTAS) is a powerful way to snapshot a subset of data into a new table for faster local processing.
When using DELETE, ensure your WHERE clause correctly identifies the NULL values to avoid removing the wrong data.
*/
-- .read Lessons/1.22/1.22.10.sql
USE company_jobs;

CREATE OR REPLACE TABLE
    dev.job_postings_fact_year_salary
AS
SELECT
    job_id, job_title_short, job_posted_date, job_location, salary_year_avg
FROM
    data_jobs_bonus.job_postings_fact
WHERE
    salary_year_avg is NOT NULL;

/*
*/