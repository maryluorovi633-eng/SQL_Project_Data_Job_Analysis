/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data and Business Analyst positions
- Focuses on roles with specified salaries, regadless of location
- Why? It reveals how different skills impact salary levels for Data and Business Analyst and 
    helps identify the most financially rewarding skills to acquire or improve.
*/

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

/*
Here's a breakdown of the results for top paying skills for Data and Business Analyst roles
    - High-paying data roles are highly specialized: The top skills cluster around AI/ML (PyTorch, TensorFlow, Hugging Face), data engineering (Kafka, Airflow, PySpark), and cloud/DevOps (Terraform, VMware).
    - Specialization drives salary: These skills are less common and more technically demanding than traditional analyst skills like Excel, SQL, Power BI, and Tableau, suggesting a premium for deeper technical expertise.
    - Don't confuse salary correlation with causation: A skill appearing with a high average salary doesn't mean learning that skill guarantees a high-paying job. Some results, like SVN at $246K, may be driven by a small number of highly paid postings.
[
  {
    "skills": "svn",
    "avg_salary": "246586"
  },
  {
    "skills": "solidity",
    "avg_salary": "179000"
  },
  {
    "skills": "couchbase",
    "avg_salary": "160515"
  },
  {
    "skills": "datarobot",
    "avg_salary": "155486"
  },
  {
    "skills": "golang",
    "avg_salary": "155000"
  },
  {
    "skills": "dplyr",
    "avg_salary": "147633"
  },
  {
    "skills": "vmware",
    "avg_salary": "147500"
  },
  {
    "skills": "twilio",
    "avg_salary": "138500"
  },
  {
    "skills": "mxnet",
    "avg_salary": "136000"
  },
  {
    "skills": "puppet",
    "avg_salary": "129820"
  },
  {
    "skills": "keras",
    "avg_salary": "127013"
  },
  {
    "skills": "kafka",
    "avg_salary": "126035"
  },
  {
    "skills": "pytorch",
    "avg_salary": "124588"
  },
  {
    "skills": "hugging face",
    "avg_salary": "123950"
  },
  {
    "skills": "gitlab",
    "avg_salary": "123554"
  },
  {
    "skills": "perl",
    "avg_salary": "122520"
  },
  {
    "skills": "tensorflow",
    "avg_salary": "120612"
  },
  {
    "skills": "phoenix",
    "avg_salary": "119921"
  },
  {
    "skills": "airflow",
    "avg_salary": "117870"
  },
  {
    "skills": "electron",
    "avg_salary": "117783"
  },
  {
    "skills": "terraform",
    "avg_salary": "117550"
  },
  {
    "skills": "cassandra",
    "avg_salary": "116881"
  },
  {
    "skills": "scala",
    "avg_salary": "114367"
  },
  {
    "skills": "mongodb",
    "avg_salary": "114131"
  },
  {
    "skills": "pyspark",
    "avg_salary": "113883"
  }
]
*/