/*
Task

Create a SQL file in the Lesson folder named 1.22.8.sql.
Use the company_jobs database.
Write a statement that removes all data from the company_salary_stats table (Question 1.22.2).
Ensure the operation is performed efficiently without dropping the table structure itself.
Query the table to ensure the data was properly removed.
Hint
Think about the difference between DELETE and TRUNCATE; one is row-based and slower, while the other is a high-performance DDL operation designed for clearing tables.
Remember that this operation is permanent and cannot be undone once the table is emptied.
*/

-- .read Lessons/1.22/1.22.8.sql
USE company_jobs;

TRUNCATE TABLE dev.company_salary_stats;

SELECT
    *
FROM
    dev.company_salary_stats;


/*
*/