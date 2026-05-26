/* 
3.¿Cuáles son las habilidades más demandadas para el puesto de analista de datos?
-Unir las tablas de "job_postings" similar a la query 2.
-Identificar el top 5 de habilidades más demandadas para un analista de datos.
-Enfocarse en todas las ofertas de trabajo (no solo remotas).
 */


SELECT 
    sd.skills,
    COUNT(s.job_id) AS demanda
FROM job_postings_fact j 
INNER JOIN skills_job_dim s ON j.job_id=s.job_id
INNER JOIN skills_dim sd ON s.skill_id=sd.skill_id
WHERE job_title_short = 'Data Analyst'
GROUP BY sd.skills
ORDER BY demanda DESC
LIMIT 5;

/* 
Sin dudas SQL es la habilidad mas requerida seguida por excel.
En el top 5 ademas, entran, python, tableau y power bi. */