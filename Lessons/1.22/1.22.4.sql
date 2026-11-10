/*
Task

Create a SQL file in the Lesson folder named 1.22.4.sql.
Use the company_jobs database.
Write a statement to CREATE VIEW named cloud_engineering_roles_view.
Inside the view, select the job_title, the company name (aliased as company_name), and the skills (aliased as skill_name).
Perform an INNER JOIN between job_postings_fact and company_dim.
Link the skills data by joining skills_job_dim and skills_dim to the job postings.
Filter the results to only include roles where the job_title_short is 'Data Engineer'.
Add a condition to only include records where the skills are either 'aws' or 'gcp'.
Verify that the view was created properly.
Hint
When combining an AND operator with an OR operator in a WHERE clause, use parentheses to group the OR conditions. This ensures the filter for the job title is applied correctly alongside the choice of cloud providers.
*/

-- .read Lessons/1.22/1.22.4.sql

use company_jobs;

CREATE OR REPLACE VIEW dev.cloud_engineering_roles_view
AS
SELECT
    job_title, name company_name, skills skill_name
FROM
    data_jobs_bonus.job_postings_fact jpf
INNER JOIN
    data_jobs_bonus.company_dim cd on jpf.company_id = cd.company_id
INNER JOIN
    data_jobs_bonus.skills_job_dim sj on jpf.job_id = sj.job_id
INNER JOIN
    data_jobs_bonus.skills_dim sd on sj.skill_id = sd.skill_id
WHERE 
    job_title_short = 'Data Engineer'
AND
    skills in ('aws', 'gcp');

SELECT
    job_title, company_name, skill_name
FROM 
    dev.cloud_engineering_roles_view
ORDER BY
    company_name, job_title;


/*
┌─────────────────────────────────────────┬─────────────────────────────────────┬────────────┐
│                job_title                │            company_name             │ skill_name │
│                 varchar                 │               varchar               │  varchar   │
├─────────────────────────────────────────┼─────────────────────────────────────┼────────────┤
│ Data Engineer                           │ "Burq, Inc."                        │ aws        │
│ Data Engineer                           │ "Burq, Inc."                        │ gcp        │
│ Data Engineering (Lead) - Remote        │ "Dbank"                             │ aws        │
│ Senior Staff Data Engineer              │ #Equalstrue                         │ aws        │
│ Lead Data Engineer                      │ #TeamGoHealth                       │ aws        │
│ Data Engineer with Oil                  │ $$high pay$$ ESR irfan              │ aws        │
│ Cloud Data Engineer bij Algorhythm      │ &Work                               │ aws        │
│ Cloud Data Engineer bij Algorhythm      │ &Work                               │ aws        │
│ Data Engineer bij Sc.Tiger              │ &Work                               │ aws        │
│ Data Engineer bij Sc.Tiger              │ &Work                               │ aws        │
│ Data Engineer bij Sc.Tiger              │ &Work                               │ aws        │
│ Data Engineer bij Smartworkz            │ &Work                               │ aws        │
│ Data Engineer bij Smartworkz            │ &Work                               │ gcp        │
│ Data Engineer bij Xplore Group          │ &Work                               │ aws        │
│ Data Engineer bij ilionx                │ &Work                               │ aws        │
│ Data Engineer: Big Data-AWS             │ (0063) IBM India Private Limited    │ aws        │
│ Data Engineer: Data Platforms           │ (0063) IBM India Private Limited    │ aws        │
│ Data Engineer: Data Platforms           │ (0063) IBM India Private Limited    │ aws        │
│ Data Engineer: Data Platforms-Google    │ (0063) IBM India Private Limited    │ gcp        │
│ Data Engineer: Data Platforms-Google    │ (0063) IBM India Private Limited    │ gcp        │
│                 ·                       │          ·                          │  ·         │
│                 ·                       │          ·                          │  ·         │
│                 ·                       │          ·                          │  ·         │
│ [DATA&AI] Data Engineer(Back-end)       │ 주식회사 베이글코드                 │ aws        │
│ Data Engineer                           │ 카카오페이증권(Kakaopay Securities) │ aws        │
│ Data Engineer (유관 실무 경험 3년 이상… │ 코어포인트                          │ aws        │
│ Data Engineer (유관경력 3년 이상), 리…  │ 코어포인트                          │ aws        │
│ Data Engineer(유관경력 3년 이상), 리딩… │ 코어포인트                          │ aws        │
│ Data Engineer(유관경력 3년 이상), 리딩… │ 코어포인트                          │ aws        │
│ Data Engineer                           │ 통신대안평가준비법인(주)            │ aws        │
│ [1500억↑투자] Junior Data Engineer      │ 트릿지                              │ aws        │
│ Data Engineer                           │ 티맵모빌리티                        │ aws        │
│ Data Engineer                           │ 티맵모빌리티                        │ aws        │
│ Engineer (BE/CE/FE/Data/DBA/MLOps)      │ 티맵모빌리티 (TMAP MOBILITY)        │ aws        │
│ Data Engineer                           │ 페이히어｜Payhere Inc.              │ gcp        │
│ Data Engineer                           │ 페이히어｜Payhere Inc.              │ aws        │
│ 긴급) 업계 최고 대기업 - Data Engineer… │ 휴머레인컨설팅                      │ aws        │
│ Data Engineer                           │ 𝐊𝐞𝐲 𝐓𝐚𝐥𝐞𝐧𝐭𝐬                         │ gcp        │
│ Data Engineer                           │ 𝐊𝐞𝐲 𝐓𝐚𝐥𝐞𝐧𝐭𝐬                         │ aws        │
│ AWS Data Engineer                       │ NULL                                │ aws        │
│ Lead Data Engineer (Java, Python, Spar… │ NULL                                │ aws        │
│ Lead Data Engineer (Python, AWS, Snowf… │ NULL                                │ aws        │
│ Lead Data Engineer (Python, SQL, AWS)   │ NULL                                │ aws        │
└─────────────────────────────────────────┴─────────────────────────────────────┴────────────┘
  220922 rows (40 shown)              use .last to show entire result              3 columns
*/