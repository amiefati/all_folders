with skills_demand as (
  SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    count(skills_job_dim.job_id) as demand_count
FROM job_postings_fact
inner join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where
    job_title_short = 'Data Analyst' AND
     salary_year_avg IS NOT NULL AND
    job_work_from_home = TRUE
group by
    skills_dim.skill_id
), average_salary as (
 SELECT
    skills_job_dim.skill_id,
    Round(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
inner join skills_job_dim on job_postings_fact.job_id = skills_job_dim.job_id
inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
where
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
group by
    skills_job_dim.skill_id
)
select
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
from skills_demand
inner join average_salary on skills_demand.skill_id = average_salary.skill_id
where
    demand_count > 10

ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25
