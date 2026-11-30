/*
Task

Create a SQL file in the Lesson folder named 1.23.2.sql.
Create a Common Table Expression (CTE) named invalid_salaries.
Inside the CTE, select job_id, job_title_short, job_location columns from the job_postings_fact table.
Filter the results to include only rows where both salary_year_avg and salary_hour_avg are NULL.
Finally, select all columns from the invalid_salaries CTE and output the results.
Hint
Use the IS NULL operator to check for missing values.
Remember to use the AND operator to ensure the row is only selected if both salary fields are empty.
*/
-- .read Lessons/1.23/1.23.2.sql
USE company_jobs;

WITH invalid_salaries
AS
(SELECT
    job_id, job_title_short, job_location, salary_year_avg, salary_hour_avg
FROM 
    data_jobs.job_postings_fact
WHERE
    salary_year_avg IS NULL
AND
    salary_hour_avg IS NULL
)
SELECT
    *
FROM
    invalid_salaries;


/*
*/