/*
Task

Create a SQL file in the Lesson folder named 1.23.5.sql.
Write a query to select the job_id, job_title_short, and job_location columns from the job_postings_fact table.
Filter the results to include only those rows where the job_country belongs to a group of countries with high job volume.
To define "high job volume," use a subquery structure that:
Groups the data by job_country.
Filters these groups using a HAVING clause to keep only those where the count of jobs is greater than the global average job count per country.
Note: You will likely need a nested subquery to first calculate the counts per country, and then take the AVG of those counts to use as your comparison benchmark.
Order the final output by job_country and then job_id in ascending order.
Hint
Start by writing the innermost query to find the COUNT of jobs per country, then wrap that in a query to find the AVG count.
Use the result of that average calculation inside the HAVING clause of your subquery that filters for specific countries.
The main query should use the IN operator to filter the job_country against the list returned by your subquery.
*/
-- .read Lessons/1.23/1.23.5.sql
WITH country_job_counts
AS
(
    SELECT 
        job_country, COUNT(job_id) job_country_count
    FROM
        data_jobs_bonus.job_postings_fact
    GROUP BY job_country
),
average_count AS
(
    SELECT 
        AVG(job_country_count) average_country_count
    FROM
        country_job_counts
),
high_volume_countries AS
(SELECT job_country, job_country_count
FROM country_job_counts, average_count
WHERE job_country_count > average_country_count
)
SELECT
    job_id, job_title_short, job_location
FROM data_jobs_bonus.job_postings_fact jpf
INNER JOIN high_volume_countries hvc on jpf.job_country = hvc.job_country
;

/*
┌──────────────────────┬───────────────────┐
│     job_country      │ job_country_count │
│       varchar        │       int64       │
├──────────────────────┼───────────────────┤
│ United States        │            614802 │
│ India                │            150397 │
│ United Kingdom       │            135299 │
│ France               │             74693 │
│ Canada               │             63023 │
│ Germany              │             52717 │
│ Singapore            │             52070 │
│ Spain                │             48523 │
│ Philippines          │             39377 │
│ Ireland              │             38874 │
│ Netherlands          │             36736 │
│ South Africa         │             35845 │
│ Italy                │             33128 │
│ Sudan                │             32603 │
│ Mexico               │             30810 │
│ Portugal             │             30552 │
│ Poland               │             29486 │
│ Malaysia             │             28831 │
│ United Arab Emirates │             27750 │
│ Belgium              │             23507 │
│ Hong Kong            │             22346 │
│ Australia            │             21407 │
│ Switzerland          │             16398 │
│ Brazil               │             15545 │
│ Colombia             │             15464 │
│ Austria              │             14356 │
│ Argentina            │             13682 │
│ Costa Rica           │             12553 │
└──────────────────────┴───────────────────┘
  28 rows                        2 columns
*/