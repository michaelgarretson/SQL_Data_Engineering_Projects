/*
*/
-- .read Lessons/1.23/1.23.9.sql
USE company_jobs;

SELECT
    skills
FROM
    data_jobs_bonus.skills_dim s 
WHERE NOT EXISTS
(SELECT skill_id
FROM
    data_jobs_bonus.skills_job_dim sj 
INNER JOIN data_jobs_bonus.job_postings_fact jpf on sj.job_id = jpf.job_id
WHERE job_title_short = 'Senior Data Engineer' 
AND sj.skill_id = s.skill_id);

/*
*/