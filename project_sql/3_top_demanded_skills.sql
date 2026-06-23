/*
Question: What are the most in-demand skills for data analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a data analyst.
- Focus on all job postings.
- Why? Retrieves the top 5 skills with the highest demand in the job market, 
    providing insights into the most valuable skills for job seekers.
*/

SELECT
    sd.skills as Skill_Name,
    COUNT(sjd.skill_id) as Demand_count
FROM
    job_postings_fact AS jpf
Inner JOIN
    skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
INNER JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Analyst'
    AND jpf.job_location = 'Anywhere'
GROUP BY
    sd.skills
ORDER BY
    Demand_count DESC
LIMIT 5
  


/*
Here's the breakdown of the most demanded skills for data analysts in 2023
SQL and Excel remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
Programming and Visualization Tools like Python, Tableau, and Power BI are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.


  [
  {
    "skill_name": "sql",
    "demand_count": "7291"
  },
  {
    "skill_name": "excel",
    "demand_count": "4611"
  },
  {
    "skill_name": "python",
    "demand_count": "4330"
  },
  {
    "skill_name": "tableau",
    "demand_count": "3745"
  },
  {
    "skill_name": "power bi",
    "demand_count": "2609"
  }
]
*/