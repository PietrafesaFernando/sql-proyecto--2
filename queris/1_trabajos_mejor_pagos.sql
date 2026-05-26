/* 
1.¿Cuáles son los trabajos de analista de datos mejor pagos?
- Identificar el top 10 de los empleos de analista de datos mejor pagos en remoto.
- Identificar el top 10 de los empleos de analista de datos mejor pagos en Argentina.
 */


--Trabajos en remoto
 SELECT
    j.job_id,
    c.name AS company_name,
    j.job_title,
    j.job_location,
    j.job_schedule_type,
    j.salary_year_avg,
    j.job_posted_date
FROM 
    job_postings_fact j
LEFT JOIN company_dim c ON j.company_id=c.company_id
WHERE
    j.job_title_short = 'Data Analyst' AND
    j.job_location = 'Anywhere' AND
    j.job_work_from_home = TRUE AND
    j.salary_year_avg IS NOT NULL
ORDER BY j.salary_year_avg DESC
LIMIT 10;

--Trabajos en Argentina
 SELECT
    j.job_id,
    c.name AS company_name,
    j.job_title,
    j.job_location,
    j.job_schedule_type,
    j.salary_year_avg,
    j.job_posted_date
FROM 
    job_postings_fact j
LEFT JOIN company_dim c ON j.company_id=c.company_id
WHERE
    j.job_title_short = 'Data Analyst' AND
    j.job_country = 'Argentina'  AND
    j.salary_year_avg IS NOT NULL 
ORDER BY j.salary_year_avg DESC
LIMIT 10;