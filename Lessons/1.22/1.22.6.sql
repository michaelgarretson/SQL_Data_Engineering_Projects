/*
Task

Create a SQL file in the Lesson folder named 1.22.6.sql.
Use the company_jobs database.
Write a statement to create a temporary table named top_hiring_companies_temp based on the results of a query.
Perform an INNER JOIN between data_jobs.company_dim and data_jobs.job_postings_fact using the company_id column.
Select the company_id, the company name (aliased as company_name), and the count of job_id (aliased as posting_count).
Group the results by both the company ID and the company name.
Filter the aggregated results to include only those companies that have more than 10 job postings.
Query the temporary table to verify it was created properly.
Hint
Remember that temporary tables are only available during your current DuckDB session; if you close the terminal, the table will need to be recreated.
When filtering on an aggregate result like a COUNT(), you must use a specific clause that is processed after the GROUP BY.
*/
-- .read Lessons/1.22/1.22.6.sql
USE company_jobs;

CREATE OR REPLACE TEMPORARY TABLE
    top_hiring_companies_temp
AS
SELECT
    c.company_id, c.name company_name,
    COUNT(job_id) posting_count
FROM 
    data_jobs_bonus.company_dim c
INNER JOIN
    data_jobs_bonus.job_postings_fact jpf on c.company_id = jpf.company_id
GROUP BY
    c.company_id, c.name
HAVING posting_count > 10;

SELECT
    *
FROM top_hiring_companies_temp
order by posting_count desc
LIMIT 10;

/*
┌────────────┬─────────────────────┬───────────────┐
│ company_id │    company_name     │ posting_count │
│   int32    │       varchar       │     int64     │
├────────────┼─────────────────────┼───────────────┤
│    1357469 │ beBee Careers       │         28452 │
│    1357420 │ beBeeData           │          9439 │
│    1109627 │ Jobs via Dice       │          9061 │
│        237 │ Capital One         │          8513 │
│        838 │ Amazon              │          7192 │
│     207870 │ Emprego             │          6669 │
│       4570 │ Dice                │          6579 │
│        275 │ Harnham             │          5621 │
│       1477 │ Insight Global      │          5582 │
│       1481 │ Booz Allen Hamilton │          5210 │
└────────────┴─────────────────────┴───────────────┘
  10 rows                                3 columns
*/