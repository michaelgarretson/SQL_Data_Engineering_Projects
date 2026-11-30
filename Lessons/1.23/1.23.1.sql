/*
Task

Create a SQL file in the Lesson folder (e.g., 1.23.1.sql).
Construct a subquery that selects job_id, job_title_short, and salary_year_avg from the job_postings_fact table.
Filter the subquery to only include rows where job_work_from_home is TRUE.
In the outer query, select all columns (*) from the result of the subquery.
Hint
Start by writing the inner query first to ensure it returns the correct remote jobs, then wrap it in parentheses for the FROM clause.
*/

-- .read Lessons/1.23/1.23.1.sql
USE company_jobs;

SELECT 
    a.*
FROM
(SELECT
    job_id, job_title_short, salary_year_avg
FROM
    data_jobs_bonus.job_postings_fact
WHERE 
    job_work_from_home = TRUE
AND salary_year_avg IS NOT NULL) a;

/*
*/