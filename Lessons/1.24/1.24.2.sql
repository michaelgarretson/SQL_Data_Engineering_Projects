/*
You have access to the shared company_jobs MotherDuck catalog, which includes a staging.priority_skills table listing skill IDs your company has flagged as high priority.

Your task is to build a curated table in the main schema that pairs job postings with their associated skills — but only for skills that appear on the priority list.

Specifically, you need to:

Connect to the company_jobs database from your terminal
Create a table called job_skill_priorities with the appropriate columns
Populate it with job and skill pairs from data_jobs.skills_job_dim, filtered to only priority skills
Mark every inserted row with a status of 'ACTIVE'
Verify the table was created and populated correctly
Hint
Use CREATE TABLE IF NOT EXISTS to define your destination table structure before inserting any data
Use an INSERT INTO ... SELECT pattern to populate the table from existing sources
Think about which join type will filter results down to only skills that exist in both tables
A hardcoded string value can be included directly in your SELECT to assign the same value to every row
*/

-- .read Lessons/1.24/1.24.2.sql
USE company_jobs;

CREATE OR REPLACE TABLE 
    main.job_skill_priorities
(   
    job_id INT,
    skill_id INT, 
    skill_name VARCHAR,
    priority_lvl INT,
    status VARCHAR,
    PRIMARY KEY (job_id,skill_id)
);

INSERT INTO main.job_skill_priorities
    (
        skill_id, skill_name,job_id, priority_lvl,status
    )
SELECT 
    sjd.skill_id, skill_name,job_id, priority_lvl, 'ACTIVE'
FROM 
    data_jobs_bonus.skills_job_dim sjd
INNER JOIN 
    staging.priority_skills ps on sjd.skill_id = ps.skill_id
INNER JOIN
    data_jobs_bonus.skills_dim s on sjd.skill_id = s.skill_id
;

SELECT 
    *
FROM
    main.job_skill_priorities;