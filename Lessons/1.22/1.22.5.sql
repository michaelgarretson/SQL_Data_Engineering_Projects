/*
Task

Create a SQL file in the Lesson folder named 1.22.5.sql.
Use the company_jobs database.
Write a query to create a TEMPORARY TABLE named ds_skills_count_temp.
Join the data_jobs.skills_dim table with data_jobs.skills_job_dim and data_jobs.job_postings_fact to associate skill names with specific job postings.
Filter the dataset to include only records where the job_title_short is 'Data Scientist'.
Group the results by the skills column to aggregate the data by individual skill names.
Select the skills column and the COUNT of job_id, assigning the alias skill_count to the result.
Verify the table was created properly by querying it.
Hint
Recall that a TEMPORARY TABLE exists only for the duration of your current database session and is useful for storing intermediate results without modifying the permanent schema.
Make sure to use INNER JOIN logic so that you only include skills that are associated with a job posting and vice-versa.
*/

-- .read Lessons/1.22/1.22.5.sql
USE company_jobs;

CREATE OR REPLACE TEMPORARY TABLE ds_skills_count_temp
AS
SELECT 
    skills, count(sj.job_id) skill_count
FROM 
    data_jobs_bonus.skills_dim s
INNER JOIN
    data_jobs_bonus.skills_job_dim sj on s.skill_id = sj.skill_id
INNER JOIN data_jobs_bonus.job_postings_fact jpf on sj.job_id = jpf.job_id
WHERE
    job_title_short = 'Data Scientist'
GROUP BY
    skills
ORDER BY skill_count DESC
LIMIT 10;

SELECT
    *
FROM
   ds_skills_count_temp;





/*
*/