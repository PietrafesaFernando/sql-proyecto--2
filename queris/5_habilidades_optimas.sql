/* 
5.¿Cuáles son las habilidades más óptimas para aprender? *óptima= muy demandada+pago alto*
-Identificar las habilidades con alta demanda y asociadas con un salario promedio alto para el rol de analista de datos.
 */

WITH skills_demandadas AS (
    SELECT 
        sd.skill_id, 
        sd.skills,
        COUNT(s.job_id) AS demanda
    FROM job_postings_fact j 
    INNER JOIN skills_job_dim s ON j.job_id=s.job_id
    INNER JOIN skills_dim sd ON s.skill_id=sd.skill_id
    WHERE job_title_short = 'Data Analyst'
          AND salary_year_avg IS NOT NULL
    GROUP BY sd.skill_id
), skills_salario_prom AS (
    SELECT
        sd.skill_id,
        sd.skills,
        ROUND(AVG(j.salary_year_avg),0) AS salario_promedio
    FROM job_postings_fact j
    INNER JOIN skills_job_dim s ON j.job_id=s.job_id
    INNER JOIN skills_dim sd ON s.skill_id=sd.skill_id
    WHERE 
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
    GROUP BY sd.skill_id
)

SELECT
    skills_demandadas.skill_id,
    skills_demandadas.skills,
    demanda,
    salario_promedio
FROM
    skills_demandadas
INNER JOIN skills_salario_prom ON skills_demandadas.skill_id=skills_salario_prom.skill_id
WHERE demanda > 15
ORDER BY 
    salario_promedio DESC,
    demanda DESC
LIMIT 20;


/*
Para responder esto utilicé dos CTEs:
- skills_demandadas: reutiliza la lógica de la query 3, cuenta cuántas veces 
  aparece cada skill en ofertas de Data Analyst con salario especificado.
- skills_salario_prom: reutiliza la lógica de la query 4, calcula el salario 
  promedio asociado a cada skill.

Luego combiné ambos CTEs con un INNER JOIN por skill_id, filtré skills con 
más de 15 apariciones para eliminar outliers, y ordené por salario promedio DESC.
*/