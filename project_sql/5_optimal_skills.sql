/*
Answer: What are the most optimal skills to learn (aka it’s in high demand and a high-paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Analyst roles
- Concentrates on remote positions with specified salaries
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries), 
    offering strategic insights for career development in data analysis
*/

SELECT
    sd.skills as Skill_Name,
    COUNT(sjd.skill_id) as Demand_count,
    ROUND(AVG(jpf.salary_year_avg), 0) as Average_Salary
FROM
    job_postings_fact AS jpf
Inner JOIN
    skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
INNER JOIN
    skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Analyst'
    AND jpf.job_location = 'Anywhere'
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
HAVING
    COUNT(sjd.skill_id) > 10
ORDER BY
    Average_Salary DESC,
    Demand_count DESC
limit 10


/*
Here's a breakdown of the most optimal skills for Data Analysts in 2023: 
High-Demand Programming Languages: Python and R stand out for their high demand, with demand counts of 236 and 148 respectively. Despite their high demand, their average salaries are around $101,397 for Python and $100,499 for R, indicating that proficiency in these languages is highly valued but also widely available.
Cloud Tools and Technologies: Skills in specialized technologies such as Snowflake, Azure, AWS, and BigQuery show significant demand with relatively high average salaries, pointing towards the growing importance of cloud platforms and big data technologies in data analysis.
Business Intelligence and Visualization Tools: Tableau and Looker, with demand counts of 230 and 49 respectively, and average salaries around $99,288 and $103,795, highlight the critical role of data visualization and business intelligence in deriving actionable insights from data.
Database Technologies: The demand for skills in traditional and NoSQL databases (Oracle, SQL Server, NoSQL) with average salaries ranging from $97,786 to $104,534, reflects the enduring need for data storage, retrieval, and management expertise.


[
  {
    "skill_name": "go",
    "demand_count": "27",
    "average_salary": "115320"
  },
  {
    "skill_name": "confluence",
    "demand_count": "11",
    "average_salary": "114210"
  },
  {
    "skill_name": "hadoop",
    "demand_count": "22",
    "average_salary": "113193"
  },
  {
    "skill_name": "snowflake",
    "demand_count": "37",
    "average_salary": "112948"
  },
  {
    "skill_name": "azure",
    "demand_count": "34",
    "average_salary": "111225"
  },
  {
    "skill_name": "bigquery",
    "demand_count": "13",
    "average_salary": "109654"
  },
  {
    "skill_name": "aws",
    "demand_count": "32",
    "average_salary": "108317"
  },
  {
    "skill_name": "java",
    "demand_count": "17",
    "average_salary": "106906"
  },
  {
    "skill_name": "ssis",
    "demand_count": "12",
    "average_salary": "106683"
  },
  {
    "skill_name": "jira",
    "demand_count": "20",
    "average_salary": "104918"
  },
  {
    "skill_name": "oracle",
    "demand_count": "37",
    "average_salary": "104534"
  },
  {
    "skill_name": "looker",
    "demand_count": "49",
    "average_salary": "103795"
  },
  {
    "skill_name": "nosql",
    "demand_count": "13",
    "average_salary": "101414"
  },
  {
    "skill_name": "python",
    "demand_count": "236",
    "average_salary": "101397"
  },
  {
    "skill_name": "r",
    "demand_count": "148",
    "average_salary": "100499"
  },
  {
    "skill_name": "redshift",
    "demand_count": "16",
    "average_salary": "99936"
  },
  {
    "skill_name": "qlik",
    "demand_count": "13",
    "average_salary": "99631"
  },
  {
    "skill_name": "tableau",
    "demand_count": "230",
    "average_salary": "99288"
  },
  {
    "skill_name": "ssrs",
    "demand_count": "14",
    "average_salary": "99171"
  },
  {
    "skill_name": "spark",
    "demand_count": "13",
    "average_salary": "99077"
  },
  {
    "skill_name": "c++",
    "demand_count": "11",
    "average_salary": "98958"
  },
  {
    "skill_name": "sas",
    "demand_count": "126",
    "average_salary": "98902"
  },
  {
    "skill_name": "sql server",
    "demand_count": "35",
    "average_salary": "97786"
  },
  {
    "skill_name": "javascript",
    "demand_count": "20",
    "average_salary": "97587"
  },
  {
    "skill_name": "power bi",
    "demand_count": "110",
    "average_salary": "97431"
  },
  {
    "skill_name": "sql",
    "demand_count": "398",
    "average_salary": "97237"
  },
  {
    "skill_name": "flow",
    "demand_count": "28",
    "average_salary": "97200"
  },
  {
    "skill_name": "alteryx",
    "demand_count": "17",
    "average_salary": "94145"
  },
  {
    "skill_name": "spss",
    "demand_count": "24",
    "average_salary": "92170"
  },
  {
    "skill_name": "outlook",
    "demand_count": "13",
    "average_salary": "90077"
  },
  {
    "skill_name": "vba",
    "demand_count": "24",
    "average_salary": "88783"
  },
  {
    "skill_name": "powerpoint",
    "demand_count": "58",
    "average_salary": "88701"
  },
  {
    "skill_name": "excel",
    "demand_count": "256",
    "average_salary": "87288"
  },
  {
    "skill_name": "sheets",
    "demand_count": "32",
    "average_salary": "86088"
  },
  {
    "skill_name": "word",
    "demand_count": "48",
    "average_salary": "82576"
  },
  {
    "skill_name": "sharepoint",
    "demand_count": "18",
    "average_salary": "81634"
  }
]
*/