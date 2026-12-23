--Display job titles along with their company names
SELECT j.job_title_short,c.name FROM job_postings_fact j INNER JOIN company_dim c ON j.company_id = c.company_id LIMIT 10;

--Find the total number of jobs posted by each company
SELECT c.name,count(j.job_title_short) as TOTAL_JOB_POSTED FROM job_postings_fact j RIGHT JOIN company_dim c ON j.company_id = c.company_id GROUP BY c.name ORDER BY TOTAL_JOB_POSTED DESC; 

--Find the top 10 companies with the highest number of job postings
SELECT c.name,count(j.job_title_short) as TOTAL_JOB_POSTED FROM job_postings_fact j RIGHT JOIN company_dim c ON j.company_id = c.company_id GROUP BY c.name ORDER BY TOTAL_JOB_POSTED DESC LIMIT 10;

--Find the average yearly salary for each job title category
SELECT job_title_short,ROUND(AVG(salary_year_avg),2) AS AVERAGE_YEARLY_SALARY FROM job_postings_fact  GROUP BY job_title_short ORDER BY AVERAGE_YEARLY_SALARY DESC;

--Find the number of job postings for each country.
SELECT job_country,COUNT(job_title_short) AS TOTAL_JOB_POSTINGS FROM job_postings_fact GROUP BY job_country ORDER BY TOTAL_JOB_POSTINGS DESC;

--Find job titles that have an average yearly salary greater than $100,000.
select job_title_short,ROUND(AVG(salary_year_avg),2) AS AVERAGE_YEARLY_SALARY FROM job_postings_fact GROUP BY job_title_short HAVING AVG(salary_year_avg) > 100000 ORDER BY AVERAGE_YEARLY_SALARY DESC;

--	Display job titles along with their associated skills.
SELECT j.job_title,d.skills 
FROM job_postings_fact j JOIN skills_job_dim s ON j.job_id = s.job_id
JOIN skills_dim d ON s.skill_id = d.skill_id ;

--Display job titles along with their associated skills.
SELECT
    j.job_id,
    j.job_title,
    s.skills
FROM job_postings_fact AS j
INNER JOIN skills_job_dim AS sj
    ON j.job_id = sj.job_id
INNER JOIN skills_dim AS s
    ON sj.skill_id = s.skill_id LIMIT 10;


--Find companies that have posted more than 100 jobs.
SELECT c.name,count(j.job_title_short) as TOTAL_JOB_POSTED FROM company_dim c LEFT JOIN job_postings_fact j ON c.company_id = j.company_id GROUP BY c.name HAVING COUNT(j.job_title_short) > 100 ORDER BY TOTAL_JOB_POSTED DESC;

--Find job postings that offer both work-from-home opportunities and an average yearly salary above $100,000.
SELECT job_title_short,job_work_from_home,salary_year_avg FROM job_postings_fact WHERE job_work_from_home = True AND salary_year_avg > 100000 ORDER BY salary_year_avg DESC;    

--Find the top 10 companies with the highest average yearly salary.
SELECT name,ROUND(AVG(salary_year_avg),2)as AVERAGE_YEARLY_SALARY FROM company_dim c LEFT JOIN job_postings_fact j ON c.company_id = j.company_id WHERE salary_year_avg IS NOT NULL GROUP BY name ORDER BY AVERAGE_YEARLY_SALARY DESC LIMIT 10;

--Find the number of job postings for each job schedule type.
SELECT job_schedule_type,COUNT(*) AS total_jobs FROM job_postings_fact GROUP BY job_schedule_type;

--Find the top 10 skills most frequently associated with Data Analyst job
SELECT
    s.skills,
    COUNT(*) AS skill_count
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj
    ON j.job_id = sj.job_id
JOIN skills_dim AS s
    ON sj.skill_id = s.skill_id
WHERE j.job_title_short = 'Data Analyst'
GROUP BY s.skills
ORDER BY skill_count DESC
LIMIT 10;

--Find companies that have posted at least 50 remote jobs.
SELECT name,count(job_work_from_home)as TOTAL_REMOTE_JOB FROM company_dim c JOIN job_postings_fact j ON c.company_id = j.company_id WHERE job_work_from_home = True GROUP BY name HAVING count(job_work_from_home)>50 ;

--Find the average yearly salary for remote and non-remote jobs separately.
SELECT job_work_from_home,ROUND(AVG(salary_year_avg),2) FROM job_postings_fact GROUP BY job_work_from_home;

--Find job titles whose yearly salary is higher than the overall average yearly salary
SELECT job_title_short,salary_year_avg FROM job_postings_fact WHERE salary_year_avg>(SELECT AVG(salary_year_avg) FROM job_postings_fact) LIMIT 10;

/*
Quick insight
The dataset contains 9,924 job postings across 10 job categories. Machine Learning Engineers have the highest average annual salary at approximately $176,655, followed by Cloud Engineers at $174,737 and Software Engineers at $170,476.

Data Analyst roles have an average annual salary of approximately $152,288, while Senior Data Analyst roles average $153,081. This suggests that the salary difference between regular and senior Data Analyst roles is relatively small in this dataset.
Key findings
Job role	Average annual salary
Machine Learning Engineer	$176,655
Cloud Engineer	$174,737
Software Engineer	$170,476
Data Scientist	$169,297
Data Analyst	$152,288
Business Analyst	$147,786

[
  {
    "job_title_short": "Senior Data Engineer",
    "salary_year_avg": "233520.0"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "salary_year_avg": "213500.0"
  },
  {
    "job_title_short": "Software Engineer",
    "salary_year_avg": "150000.0"
  },
  {
    "job_title_short": "Data Scientist",
    "salary_year_avg": "137500.0"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "salary_year_avg": "147500.0"
  },
  {
    "job_title_short": "Data Engineer",
    "salary_year_avg": "135000.0"
  },
  {
    "job_title_short": "Data Engineer",
    "salary_year_avg": "125000.0"
  },
  {
    "job_title_short": "Data Engineer",
    "salary_year_avg": "156500.0"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "salary_year_avg": "160000.0"
  },
  {
    "job_title_short": "Data Engineer",
    "salary_year_avg": "147500.0"
  }

]
*/


