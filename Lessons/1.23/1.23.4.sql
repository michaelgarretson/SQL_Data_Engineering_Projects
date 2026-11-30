/*
Task

Create a SQL file named 1.23.4.sql in the Lesson folder.

Use the company_jobs database.

Create a Common Table Expression (CTE) named company_averages.

Inside the CTE, query data_jobs.job_postings_fact to select company_id and the average of salary_year_avg (aliased as avg_company_salary), grouped by company_id.

In your main query, perform an INNER JOIN between data_jobs.job_postings_fact and your company_averages CTE using company_id.

Select job_id, job_title_short, company_id, salary_year_avg, and avg_company_salary.

Filter the results to only include jobs where salary_year_avg is greater than avg_company_salary.

Hint
Start your CTE with the WITH keyword, wrap the internal query in parentheses, and treat the CTE name just like a physical table in your JOIN clause.
*/

-- .read Lessons/1.23/1.23.4.sql
USE company_jobs;

WITH company_averages
AS
(SELECT
    jpf.company_id, c.name company_name, AVG(salary_year_avg) avg_company_salary
FROM
    data_jobs_bonus.job_postings_fact jpf
INNER JOIN data_jobs_bonus.company_dim c on jpf.company_id = c.company_id
GROUP BY jpf.company_id, c.name)
SELECT 
    job_id, job_title_short, jpf.company_id, company_name,
    salary_year_avg, avg_company_salary
FROM 
    data_jobs_bonus.job_postings_fact jpf
INNER JOIN
    company_averages ca on jpf.company_id = ca.company_id
WHERE
    salary_year_avg > avg_company_salary
;
    

/*
*/