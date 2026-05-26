/* 
4.¿Cuáles son las principales habilidades basadas en el salario para mi puesto?
-Buscar cuál es el salario promedio más alto asociado a una hábilidad.
 */


 SELECT
    sd.skills,
    ROUND(AVG(j.salary_year_avg),0) AS salario_promedio
 FROM job_postings_fact j
 INNER JOIN skills_job_dim s ON j.job_id=s.job_id
 INNER JOIN skills_dim sd ON s.skill_id=sd.skill_id
 WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
 GROUP BY sd.skills
 ORDER BY salario_promedio DESC
 LIMIT 10;

/* Las skills más pagas no son las más conocidas,
son herramientas de nicho muy específicas (blockchain, ML avanzado, DevOps)
que pagan bien precisamente porque poca gente las domina.
Esta query sola puede engañar ya que una skill puede pagar mucho, pero ser muy poco
demandada. */