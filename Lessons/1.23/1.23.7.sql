/*
Task

Create a SQL file in the Lesson folder named 1.23.7.sql.
Write a query to select the name column from the company_dim table.
Use an EXISTS clause to filter for companies that have a matching company_id within the job_postings_fact table.
Ensure the subquery specifically links the company_id from the fact table to the company_id in the dimension table.
Hint
Recall that the EXISTS operator evaluates to TRUE if the subquery returns at least one row, making it an efficient way to check for related records without duplicates.
When using a correlated subquery, remember to alias your tables to clearly define the relationship between the outer query and the inner filter.
*/

-- .read Lessons/1.23/1.23.7.sql
USE company_jobs;

SELECT
    name company_name
FROM
    data_jobs_bonus.company_dim c
WHERE EXISTS (SELECT DISTINCT(company_id)
FROM data_jobs_bonus.job_postings_fact jpf WHERE jpf.company_id = c.company_id)
;

/*

*/