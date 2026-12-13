/*
Task

Create a SQL file in the Lesson folder named 1.24.1.sql.
Use the company_jobs database.
Create a new schema called staging idempotently.
Define a new table within the staging schema named priority_skills.
Ensure the table includes three columns: skill_id (as an integer and the primary key), skill_name (a string up to 50 characters), and priority_lvl (an integer).
Write an INSERT statement to populate the table with three specific records:
Skill ID 1 for 'python' with a priority level of 1.
Skill ID 0 for 'sql' with a priority level of 1.
Skill ID 183 for 'tableau' with a priority level of 2.
As good practice, verify that the schema and tables are created properly as you go through this.
Hint
Remember that a PRIMARY KEY constraint automatically ensures that the skill_id is both unique and not null.
When inserting multiple rows in a single INSERT INTO statement, separate each set of values within parentheses using a comma.
*/
-- .read Lessons/1.24/1.24.1.sql
USE company_jobs;

--CREATE SCHEMA IF NOT EXISTS staging ;
 
CREATE OR REPLACE TABLE staging.priority_skills
    (
        skill_id INT PRIMARY KEY,
        skill_name VARCHAR(50),
        priority_lvl INT

    );

INSERT INTO staging.priority_skills
    (skill_id, skill_name, priority_lvl)
VALUES
    (1, 'python', 1),
    (0, 'sql', 1),
    (183, 'tableau', 2);


SELECT * FROM staging.priority_skills;


/*
*/