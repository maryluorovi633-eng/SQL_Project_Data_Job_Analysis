# Introduction
Dive into the data job market! Focusing on data and business analyst roles, this project explores top-paying jobs, in-demand skills, and where high demand meets high salary in data analytics.

SQL queries? Check them out here: [project_sql folder](/project_sql/)

# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others' work to find optimal jobs.

Data hails from the [SQL Course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.

### The questions I wanted to answer through these SQL queries were:
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn? 

# Tools I Used
For this deep dive into the data and business analyst job market, I harnessed the power of several key tools:

- **SQL:** The backbone of this analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL:** The chosen database management system, ideal for handling the job postings data.
- **Visual Studio Code:** My go-to for database management and executing SQL queries.
- **Git & GitHub:** Essential for version control and sharing these SQL scripts and analysis, ensuring collaboration and project tracking.
# The Analysis
Each query for this project aimed at investigating specific aspects of the data and business analyst job market. Here's how I approached each question:
 
### 1. Top Paying Data and Business Analyst Jobs
To identify the highest-paying roles, I filtered data and business analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high-paying opportunities in the field.

```sql
SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    (job_title_short = 'Data Analyst' OR
    job_title_short = 'Business Analyst') AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
```
Here's the breakdown of the top data and 
- **Salaries vary enormously at the top of the market** — from a $650K outlier at Mantys down to $200K for standard "Analyst" roles at Multicoin Capital, a more than 3x spread across the top 10.
- **Leadership and specialized titles dominate the upper tier** — Director of Analytics (Meta, $336.5K), Associate Director of Data Insights (AT&T, $255.8K), and Lead Business Intelligence Engineer (Noom, $220K) all outpace standard analyst pay, showing that scope and seniority drive compensation more than the "Data Analyst" title alone.
- **Big tech and consumer platforms lead on pay** — Meta, Uber, and Pinterest all appear among the top 10 remote postings, reinforcing that large tech companies remain the most lucrative employers for analyst talent even in fully remote roles.

![Top Paying Roles](assets\1_top_paying_roles.png)
*Bar graph visualizing the salary for the top 10 salaries for data and business analysts; Claude generated this graph from my SQL query results*

### 2. Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
WITH top_paying_jobs AS (

    SELECT
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        (job_title_short = 'Data Analyst' OR
        job_title_short = 'Business Analyst') AND 
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC
```
Here's the breakdown of the most demanded skills for the top 10 highest-paying data and business jobs in 2023:

- **SQL, Python, and Tableau form the essential trio**, each appearing in 5 of the 6 top-paying postings analyzed — confirming that querying, scripting, and visualization are the baseline for high-paying analyst roles.
- **Excel remains relevant even at senior levels**, appearing in half the postings, proving spreadsheet fluency hasn't been fully replaced by advanced BI tooling.
- **Cloud and big-data skills (AWS, Azure, Databricks, Snowflake) appear but aren't universal** — each shows up in only one posting, making them differentiators rather than baseline requirements.

![Top Skills for Analyst Jobs 2023](assets\2_top_skills_analyst_jobs.png)
*Bar graph visualizing the most in-demand skills for the top-paying jobs for data and business analysts; Claude generated this graph from my SQL query results*
### 3. In-Demand Skills for Data and Business Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.

```sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    (job_title_short = 'Data Analyst' OR
        job_title_short = 'Business Analyst') AND
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5
```

Here's the breakdown of the most demanded skills for data and business analysts in 2023:

- **SQL dominates the market by a wide margin, appearing in 8,557 postings** — over 1.5x more requested than the next closest skill — confirming it as the single most essential skill for analysts.
- **Excel still outranks Python in raw demand (5,594 vs. 4,876 postings)**, suggesting spreadsheet skills remain more broadly required than programming across the job market.
- **Visualization tools split the remaining demand: Tableau (4,473) and Power BI (3,164) round out the top five**, showing employers value turning data into visual insights almost as much as querying it.

![Overall Skill Demand 2023](assets\3_overall_skill_demand.png)
*Bar graph visualizing the most in-demand skills for data and business analysts; Claude generated this graph from my SQL query results*

### 4. Skills Based on Salary
This query explored the average salaries associated with different skills and revealed which skills are the highest-paying.

```sql
SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    (job_title_short = 'Data Analyst' OR
        job_title_short = 'Business Analyst') 
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25
```

Here's the breakdown of the results for top-paying skills for Data and Business Analysts in 2023:
- **Niche and specialized tools command the biggest premiums** — SVN ($246,586) and Solidity ($179,000) top the list by a large margin, suggesting that rare or blockchain-adjacent skills pay well precisely because few analysts have them, not because they're core to the role.
- **AI/ML frameworks form a consistent mid-to-high tier** — DataRobot, Keras, PyTorch, Hugging Face, and TensorFlow all land between $120K–$155K, showing that machine learning proficiency is a reliable way to boost analyst earning potential.
- **Data engineering and infrastructure skills round out the top 25** — Kafka, Airflow, Terraform, Cassandra, and PySpark ($113K–$126K) indicate that analysts who can handle data pipelines and infrastructure, not just analysis, are rewarded with higher pay.

| Rank | Skill        | Avg. Annual Salary |
|------|--------------|--------------------:|
| 1    | SVN          | $246,586             |
| 2    | Solidity     | $179,000             |
| 3    | Couchbase    | $160,515             |
| 4    | DataRobot    | $155,486             |
| 5    | Golang       | $155,000             |
| 6    | Dplyr        | $147,633             |
| 7    | VMware       | $147,500             |
| 8    | Twilio       | $138,500             |
| 9    | MXNet        | $136,000             |
| 10   | Puppet       | $129,820             |

*Table of the average salary for the top 10 paying skills for data and business analysts*

### 5. Most Optimal Skills to Learn
Combining insights from demand and salary data; it aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    (job_title_short = 'Data Analyst' OR
    job_title_short = 'Business Analyst') 
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25
```
Here's the breakdown of the most optimal skills for Data and Business Analysts in 2023:
- **Python and Tableau are the clear strategic sweet spot** — with 256 and 257 job postings respectively (by far the highest demand in this set) and still solid salaries (~$100K–$103K), they offer the best combination of employability and pay, making them the safest high-ROI skills to prioritize.
- **R and SAS deliver strong demand at competitive pay** — R appears in 156 postings at $101K, while SAS shows up 70 times at $99K, positioning them as solid secondary skills for analysts who already have SQL/Python covered and want to stand out further.
- **Cloud and data-warehouse skills offer a niche premium** — Databricks ($139K), Snowflake ($113K), and Azure ($111K) all pay above the group average despite lower demand (11–38 postings each), making them worthwhile specializations for analysts aiming to move into data engineering–adjacent, higher-paying roles.

| Skill       | Demand Count | Avg. Annual Salary |
|-------------|-------------:|--------------------:|
| Databricks  | 11           | $139,006             |
| Snowflake   | 38           | $112,989             |
| Hadoop      | 25           | $111,849             |
| Go          | 30           | $111,121             |
| BigQuery    | 16           | $110,813             |
| Azure       | 35           | $110,804             |
| Confluence  | 14           | $108,415             |
| AWS         | 32           | $108,317             |
| SSIS        | 12           | $106,683             |
| Looker      | 54           | $106,259             |
| Oracle      | 43           | $103,877             |
| Jira        | 22           | $103,403             |
| NoSQL       | 15           | $102,624             |
| Python      | 256          | $102,578             |
| DAX         | 11           | $102,500             |
| Java        | 21           | $102,258             |
| R           | 156          | $101,223             |
| Qlik        | 15           | $101,037             |
| SSRS        | 15           | $99,993              |
| Tableau     | 257          | $99,807              |
| Redshift    | 17           | $99,558              |
| SAS         | 70           | $98,908               |
| C++         | 12           | $97,795               |
| Visio       | 12           | $97,576               |

*Table of the most optimal skills for data and business analyst sorted by salary*

# What I Learned

Through this course, I've learned about a new SQL toolkit with some seriously amazing features:

- **Complex Query Development**: Enhanced my understanding of advanced SQL, expertly merging tables and utilizing WITH clauses for complex temporary table operations.
- **Data Aggregation**: Gained confidence in using GROUP BY and made aggregate functions like COUNT() and AVG() my essential tools for data summarization.
- **Analytical Expertise**: Enhanced my practical experience with SQL by solving questions through queries and transforming these inquiries into actionable, insightful SQL statements.

# Conclusions

### Insights
From the analysis, several insights emerged:

1. **Compensation at higher levels is largely determined by seniority rather than the "analyst" title alone**. Leadership and specialized roles, such as Director of Analytics, Associate Director, and Lead BI Engineer, at major tech and consumer platforms like Meta, Uber, and Pinterest, offer salaries well above typical analyst pay. The highest salaries in these roles range significantly, from $200K to $650K.

2. **Proficiency in SQL, Python, and Tableau is essential, as these skills dominate the job market**. For example, SQL is prominently featured in 8,557 job postings and is crucial for securing well-paying analyst positions.

3. **Surprisingly, Excel continues to hold its ground**; it ranks higher than Python in overall market demand and appears in half of the highest-paying job listings. This indicates that spreadsheet expertise remains important, even at more advanced levels.

4. **The highest salaries reward specialization beyond the core analytical tools**. Niche skills, such as SVN and Solidity, as well as AI/ML frameworks like PyTorch, TensorFlow, and Keras, and data engineering/cloud tools such as Kafka, Airflow, Databricks, and Snowflake, can command significant pay increases, ranging from $110K to $250K. However, these skills generally have lower demand, indicating that they are key differentiators rather than basic requirements.

5. **An effective skill-building strategy combines broad knowledge with selective specialization**. Skills in Python, Tableau, R, and SAS provide a strong general foundation, while acquiring proficiency in a cloud or data-warehouse tool like Databricks, Snowflake, or Azure can lead to higher-paying, data-engineering-related roles.

### Closing Thoughts
This project enhanced and refreshed my knowledge of SQL while also providing a real-world application of these skills. It offered valuable insights into the data and business analyst job market. The findings from this analysis serve as a guide for prioritizing skill development and job search efforts. This exercise emphasized the importance of continuous learning and adapting to emerging trends in data analytics. I also noticed that if you're starting out or transitioning to this field, it may be more beneficial to begin with a general position, even if it's lower-paying, and work your way up to a more specialized and better-paying role over time.
