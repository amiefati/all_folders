with top_paying_job as (

    Select
        job_id,
        job_title,
        salary_year_avg,
        name as company_name
    From job_postings_fact
    left join company_dim ON job_postings_fact.company_id = company_dim.company_id
    where job_title_short = 'Data Analyst' and
        job_location = 'Anywhere'  and salary_year_avg IS NOT NULL
    order by salary_year_avg desc
    limit 10
)
 SELECT
    top_paying_job.*,
    skills
 from top_paying_job
 inner join skills_job_dim on top_paying_job.job_id = skills_job_dim.job_id
 inner join skills_dim on skills_job_dim.skill_id = skills_dim.skill_id
order by salary_year_avg desc;