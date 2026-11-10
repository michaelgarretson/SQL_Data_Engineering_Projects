/*
Task

Create a SQL file in the Lesson folder named 1.22.9.sql.
Use the company_jobs database.
Create a new table named jan_2023_cleanup_copy by selecting all columns and records from the job_postings_fact table in the data_jobs database.
Delete all records from your new jan_2023_cleanup_copy table where the job_posted_date occurs before '2023-01-01'.
Verify that the contents of the table were deleted properly.
Hint
Remember that CTAS (Create Table As Select) is the most efficient way to duplicate an existing table structure and its data in one step.
When using the DELETE statement, ensure your WHERE clause uses a comparison operator (like <) to target dates prior to your cutoff point.
*/

-- .read Lessons/1.22/1.22.9.sql
USE company_jobs;

DROP TABLE dev.jan_2023_cleanup_copy;

CREATE TABLE IF NOT EXISTS
    dev.jan_2023_cleanup_copy
AS
SELECT
    *
FROM
    data_jobs.job_postings_fact;

DELETE FROM 
    dev.jan_2023_cleanup_copy
WHERE
    job_posted_date < '2023-01-01';

SELECT MIN(job_posted_date)
FROM
    dev.jan_2023_cleanup_copy;

SELECT MIN(job_posted_date)
FROM
    data_jobs.job_postings_fact;


/*
*/