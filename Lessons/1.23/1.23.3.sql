/*
Task

Create a SQL file in the Lesson folder named 1.23.3.sql.
Write a query to select the job_id, job_title_short, and job_location from the job_postings_fact table.
Filter the results to include only those records where the company_id matches the result of a subquery.
The subquery should select the company_id from the company_dim table where the company name is 'Google'.
Add a second condition to the filter to ensure the salary_year_avg is greater than 100000.
Hint
Use the AND operator in your WHERE clause to combine the subquery filter with the salary condition.
*/
-- .read Lessons/1.23/1.23.3.sql
USE company_jobs;

SELECT
    job_id, job_title_short, job_location, company_name
FROM
    (SELECT 
        company_id, name company_name
    FROM 
        data_jobs_bonus.company_dim
    WHERE name = 'Google'
    ) c
INNER JOIN 
    data_jobs_bonus.job_postings_fact jpf  on c.company_id = jpf.company_id;




/*
*/