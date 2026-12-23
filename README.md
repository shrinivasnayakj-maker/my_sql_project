## 1. Introduction

This project explores a job-postings dataset using PostgreSQL to understand the job market through SQL queries. The analysis focuses on job titles, company hiring activity, locations, work-from-home opportunities, salary information, and skills associated with different roles.

The project was built as a hands-on SQL learning exercise, progressing from basic queries to intermediate-level analysis. It demonstrates how relational tables can be connected and queried to extract useful insights from job-posting data.

## 2. Background

The project uses four related tables:

- **`job_postings_fact`** – contains job-posting details such as job titles, locations, posting dates, work-from-home status, and salary information.
- **`company_dim`** – contains company information.
- **`skills_dim`** – contains skill names and skill categories.
- **`skills_job_dim`** – connects job postings with the skills associated with them.

The database is named **`job_analysis`**. The tables are linked through primary and foreign keys, allowing job postings to be analysed alongside company and skill information.

The SQL analysis covers questions such as:

- What are the most common job titles and locations?
- Which companies post the most jobs?
- What are the average, minimum, and maximum salaries across job categories?
- How many postings are remote and non-remote?
- Which skills are most frequently associated with Data Analyst roles?
- Which companies and job categories show higher salary levels?

## 3. Tools I Used

- **PostgreSQL:** Used to create the database and tables, define relationships, load the data, and execute SQL queries for analysis.
- **Visual Studio Code (VS Code):** Used as the code editor to write, organize, and manage SQL scripts.
- **Git:** Used for version control and tracking changes to the project files.
- **GitHub:** Used to host the project repository and make the SQL scripts available for review.

## 4. What I Learned

Through this project, I practised and strengthened my understanding of:

- Creating databases and relational tables.
- Defining primary keys and foreign-key relationships.
- Loading CSV data into PostgreSQL tables.
- Retrieving and filtering data using `SELECT`, `WHERE`, `DISTINCT`, `LIKE`, `IN`, and `BETWEEN`.
- Sorting and limiting results using `ORDER BY` and `LIMIT`.
- Summarising data with aggregate functions such as `COUNT()`, `AVG()`, `MIN()`, and `MAX()`.
- Grouping and filtering aggregated results using `GROUP BY` and `HAVING`.
- Combining related tables using `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Using `CASE` statements to classify salary ranges.
- Writing subqueries to compare individual salaries with overall averages.
- Turning SQL query results into simple observations about hiring trends, salaries, remote work, and skills.
- Using Git and GitHub to manage and publish a project.

## 5. Conclusion

This project gave me practical experience in using PostgreSQL to explore and analyse job-market data. It helped me move beyond learning SQL syntax and apply queries to real-world-style business questions.

I also gained experience working with relational database structures, connecting multiple tables, interpreting query results, and managing code with Git and GitHub.

This is a learning project and a foundation for developing more advanced data-analysis projects using SQL and other analytical tools.
