--Display all columns from the job_postings_fact,company_dim,skills_dim,skills_job_dim table.
SELECT * FROM job_postings_fact LIMIT 10;
SELECT * FROM company_dim LIMIT 10;
SELECT * FROM skills_dim LIMIT 10;  
SELECT * FROM skills_job_dim LIMIT 10;


-- Display only job_title_short, job_location and job_country
SELECT job_title_short, job_location, job_country FROM job_postings_fact LIMIT 10;


--	Find all unique job titles from the dataset.
SELECT DISTINCT job_title_short FROM job_postings_fact;

--Find all job postings located in India
SELECT * FROM job_postings_fact WHERE job_country = 'India';

--Find jobs that offer work-from-home opportunities 
SELECT * FROM job_postings_fact WHERE job_work_from_home =  True;


--Display jobs with an average yearly salary greater than $100,000.
SELECT * FROM job_postings_fact WHERE salary_year_avg > 100000;

--Find the 10 most recently posted jobs 
SELECT * FROM job_postings_fact ORDER BY job_posted_date DESC LIMIT 10;

--Count the total number of job postings
SELECT COUNT(*)AS TOTAL_NUMBER_JOBPOSTING  FROM job_postings_fact;

--Find the average yearly salary across all job postings.
SELECT job_title_short,ROUND(AVG(salary_year_avg),2) AS AVERAGE_YEARLY_SALARY FROM job_postings_fact GROUP BY job_title_short;

--Find the minimum and maximum yearly salary
SELECT min(salary_year_avg) AS MINIMUM_YEARLY_SALARY, max(salary_year_avg) AS MAXIMUM_YEARLY_SALARY FROM job_postings_fact;

--Find all job postings where the job title contains the word 'Data'.
SELECT job_title FROM job_postings_fact WHERE job_title like '%Data%';

--Find jobs located in India, USA or UK.
SELECT * FROM job_postings_fact WHERE job_location IN('India','United States','United Kingdom');

--Find jobs with yearly salaries between $50,000 and $100,000.
SELECT * FROM job_postings_fact WHERE salary_year_avg  BETWEEN 50000 AND 100000;

--	Find all job postings where yearly salary is NULL
SELECT * FROM job_postings_fact WHERE salary_year_avg IS NULL LIMIT 10;

--Find all job postings where yearly salary is NOT NULL
SELECT * FROM job_postings_fact WHERE salary_year_avg IS NOT NULL LIMIT 10;

--Display the top 20 highest-paying jobs based on yearly salary
SELECT job_title_short,salary_year_avg FROM job_postings_fact WHERE salary_year_avg IS NOT NULL ORDER BY salary_year_avg DESC LIMIT 20;

--Find the total number of remote and non-remote job postings separately.
SELECT
    CASE
        WHEN job_work_from_home = TRUE THEN 'Remote'
        ELSE 'Non-Remote'
    END AS job_type,
    COUNT(*) AS total_job_postings
FROM job_postings_fact
GROUP BY job_work_from_home
ORDER BY total_job_postings DESC;

--Find the average hourly salary.
SELECT ROUND(AVG(salary_hour_avg),2) AS average_hour_salary FROM job_postings_fact;

--Find all job titles containing the word 'Analyst'.
SELECT DISTINCT job_title_short FROM job_postings_fact WHERE job_title_short LIKE '%Analyst%';

--Display job titles and classify their yearly salaries into High (above $100,000), Medium ($50,000–$100,000) and Low (below $50,000).
SELECT
    salary_year_avg,
    CASE
        WHEN salary_year_avg > 100000 THEN 'HIGH'
        WHEN salary_year_avg BETWEEN 50000 AND 100000 THEN 'MEDIUM'
        WHEN salary_year_avg < 50000 THEN 'LOW'
        ELSE 'NOT AVAILABLE'
    END AS salary_classification
FROM job_postings_fact;