/*
Task

Create a SQL file in the Lesson folder named 1.23.6.sql.
Create a Common Table Expression (CTE) named core_skills to filter the skills_dim table.
Inside the CTE, select skill_id and type (aliased as skill_type), keeping only rows where the type is 'programming' or 'databases'.
In the main query, perform an INNER JOIN between skills_job_dim and your core_skills CTE on the skill_id column.
Select the skill_type and calculate the total number of unique jobs (using job_id) associated with each type.
Group the results by skill_type and order them by the job count in descending order.
Hint
Use the IN operator within your CTE to efficiently filter for multiple skill types.
Remember to use DISTINCT when counting jobs, as a single job posting might list multiple skills within the same category (e.g., Python and Java).

*/
-- .read Lessons/1.23/1.23.6.sql
USE company_jobs;

WITH core_skills AS
(
    SELECT 
        skill_id, type skill_type
    FROM data_jobs_bonus.skills_dim
    WHERE
        type in ('programming','databases')
)
SELECT job_title_short,skill_type, count(distinct(sjd.job_id)) 
FROM data_jobs_bonus.skills_job_dim sjd
INNER JOIN core_skills cs on sjd.skill_id = cs.skill_id
INNER JOIN data_jobs_bonus.job_postings_fact jpf on sjd.job_id = jpf.job_id
GROUP BY job_title_short,skill_type
ORDER BY job_title_short
;


/*
*/