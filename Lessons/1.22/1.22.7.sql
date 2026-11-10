/*
Task

Create a SQL file in the Lesson folder named 1.22.7.sql.
Use the company_jobs database.
Write a SQL statement that removes all rows from the uk_jobs_archive table (Question 1.22.1).
Ensure the command used is the most efficient way to empty a table without deleting the table definition itself.
Verify the table was properly cleared.
Hint
While a DELETE statement without a WHERE clause works, there is a specific DDL command designed to "empty" a table more efficiently by deallocating the data pages.
*/

-- .read Lessons/1.22/1.22.7.sql
USE company_jobs;

TRUNCATE TABLE dev.uk_jobs_archive;

SELECT *
FROM dev.uk_jobs_archive;

/*
┌────────┬────────────┬─────────────────┬───┬─────────────────┬─────────────────┐
│ job_id │ company_id │ job_title_short │ … │ salary_year_avg │ salary_hour_avg │
│ int32  │   int32    │     varchar     │ … │     double      │     double      │
└────────┴────────────┴─────────────────┴───┴─────────────────┴─────────────────┘
                                     0 rows  
*/