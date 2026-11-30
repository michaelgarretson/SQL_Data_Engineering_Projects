/*
Task

Create a SQL file in the Lesson folder named 1.23.7.sql.
Write a query that retrieves the job_id and job_title_short columns from the job_postings_fact table.
Filter the results to include only those records where the job_title_short is exactly 'Data Engineer'.
Use an EXISTS clause to further filter for job postings that have a corresponding entry in the skills tables.
Within the subquery, join skills_job_dim with skills_dim to verify that the skills column contains the value 'python'.
Hint
Recall that the EXISTS operator is used to check for the existence of any record in a subquery; it returns TRUE as soon as a single match is found.
Make sure to correlate the subquery to the outer query by matching the job_id from both tables to ensure you are checking skills for the correct job posting.
*/
-- .read Lessons/1.23/1.23.8.sql
USE company_jobs;

SELECT
    job_id, job_title_short
FROM
    data_jobs_bonus.job_postings_fact jpf
WHERE 
    job_title_short = 'Data Engineer'
AND EXISTS
(SELECT 
    s.skill_id
FROM
    data_jobs_bonus.skills_job_dim sjd
INNER JOIN 
    data_jobs_bonus.skills_dim s on sjd.skill_id = s.skill_id
WHERE
    jpf.job_id = sjd.job_id
AND
    skills = 'python'
    
);




/*
*/