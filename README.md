# 📊 SQL Data Analyst Job Market Analysis


## 📌 Project Overview

This project analyzes the Data Analyst job market using SQL to discover:

- Highest paying Data Analyst jobs
- Skills required for top salary roles
- Most demanded skills
- Skills associated with higher salaries
- Best skills to learn based on demand and salary


The goal is to use SQL for real-world data analysis and generate insights that help understand hiring trends.


---

## 🛠 Tools Used

- PostgreSQL
- SQL
- pgAdmin
- VS Code
- Git & GitHub


---

# 🗄 Database Design


The project uses a relational database design with fact and dimension tables.


![Database Schema](images/database_schema.png)


### Tables

### job_postings_fact

Stores job information:

- Job title
- Company
- Location
- Salary
- Posting date


### company_dim

Stores company information.


### skills_dim

Stores unique skills.


### skills_job_dim

Bridge table connecting jobs and skills.

It creates a many-to-many relationship:

```
One Job → Many Skills

One Skill → Many Jobs
```

---

# Database Relationship


```
company_dim
      |
      |
job_postings_fact
      |
      |
skills_job_dim
      |
      |
skills_dim

```


---

# 🔎 Analysis Questions


## 1. What are the top paying Data Analyst jobs?


### Objective

Find remote Data Analyst jobs with the highest salaries.


### SQL Concepts Used

- SELECT
- WHERE
- ORDER BY
- LIMIT
- LEFT JOIN


### Key Insight

Top Data Analyst roles offer salaries above $180K+ yearly.


![Top Paying Jobs](images/top_paying_jobs.png)


---

# 2. What skills are required for the highest paying jobs?


### Objective

Analyze skills attached to top salary jobs.


SQL concepts:

- CTE
- INNER JOIN
- Many-to-many relationship


Example:

```sql
WITH top_jobs AS (

SELECT *
FROM job_postings_fact

)

SELECT *
FROM top_jobs;

```


Insight:

High paying jobs commonly require:

- SQL
- Python
- Cloud technologies
- BI tools


---

# 3. Most demanded Data Analyst skills


### Objective

Find skills appearing most frequently in job postings.


Concepts:

- COUNT()
- GROUP BY
- JOIN
- Aggregation


Example:

```sql
SELECT
    skills,
    COUNT(*) AS demand_count

FROM skills_dim

GROUP BY skills

ORDER BY demand_count DESC;

```


![Most Demanded Skills](images/demanded_skills.png)


Key Findings:

Most demanded skills:

1. SQL
2. Excel
3. Python
4. Tableau
5. Power BI


---

# 4. Highest paying skills


### Objective

Find skills with highest average salary.


Concepts:

- AVG()
- ROUND()
- GROUP BY


Formula:

```
Average salary per skill
=
Total salary of jobs having skill
/
Number of jobs
```


![Skill Salary](images/skill_salary.png)


---

# 5. Most Optimal Skills To Learn


### Objective

Find skills that have:

✔ High Demand  
✔ High Average Salary


Concepts:

- GROUP BY
- HAVING
- Multiple ORDER BY


```sql
HAVING COUNT(skill_id)>10

ORDER BY
average_salary DESC,
demand_count DESC;

```


![Optimal Skills](images/optimal_skills.png)


---

# 📚 SQL Skills Practiced


## Querying

✔ SELECT  
✔ WHERE  
✔ ORDER BY  
✔ LIMIT  


## Joins

✔ INNER JOIN  
✔ LEFT JOIN  


## Advanced SQL

✔ CTE  
✔ Subqueries  
✔ Aggregate Functions  
✔ GROUP BY  
✔ HAVING  
✔ Data Cleaning  


---

# 📈 Final Insights


### For Data Analyst career growth:

Important foundation:

- SQL
- Excel
- Python


High earning skills:

- Big Data tools
- Cloud platforms
- Advanced analytics tools


The best career strategy is learning skills that balance:

```
High Demand + High Salary
```


---

# Author

**Pramod Behera**

Data Analytics | SQL | Power BI | Excel
