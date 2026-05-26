/* 
2.¿Cuáles son las hábilidades requeridas para los trabajos mejor pagos de analista de datos?
-Voy a usar el top 10 de trabajos mejor pagados en remoto de la primer consulta.
-Agregar las hábilidades especificas requeridas para esos empleos. 
*/


--Trabajos en remoto

    WITH trabajos_mejor_pagos AS (
    SELECT
        j.job_id,
        c.name AS company_name,
        j.job_title,
        j.salary_year_avg
    FROM 
        job_postings_fact j
    LEFT JOIN company_dim c ON j.company_id=c.company_id
    WHERE
        j.job_title_short = 'Data Analyst' AND
        j.job_location = 'Anywhere' AND
        j.job_work_from_home = TRUE AND
        j.salary_year_avg IS NOT NULL
    ORDER BY j.salary_year_avg DESC
    LIMIT 10
    )
SELECT
    trabajos_mejor_pagos.*,
    sd.skills 
FROM trabajos_mejor_pagos 
INNER JOIN skills_job_dim s ON trabajos_mejor_pagos.job_id=s.job_id
INNER JOIN skills_dim sd ON s.skill_id=sd.skill_id
ORDER BY salary_year_avg DESC;

/* Aca lo que hice fue utilizando el top 10 de trabajos en remoto, con un CTEs.
Añadi ademas las tablas "skills_job_dim" y "skills_dim" con inner joins (uso el INNER JOIN,  ya que solo me interesan los trabajos que tienen skills asociadas)
para poder comparar o ver las hablidades requeridas en esos trabajos mejor pagos */

/* SQL y Python son innegociables → aparecen en 8 y 7 de los 10 jobs respectivamente. Si buscás trabajo como Data Analyst remoto bien pago, estas dos no son opcionales.
Tableau domina en visualización → presente en 6 jobs. Power BI aparece solo en 2, lo que sugiere que en el mercado remoto/internacional Tableau tiene más peso.
Los roles más senior piden un stack más amplio → el job de AT&T ($255k) requiere 13 skills distintas entre cloud, Python, BI y colaboración. A mayor seniority, más diversidad de herramientas.
Cloud es el diferenciador → AWS, Azure, Snowflake, Databricks aparecen en los roles de mayor salario. Son las skills que empujan el sueldo hacia arriba. */