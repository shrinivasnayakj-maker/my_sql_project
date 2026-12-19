ALTER TABLE company_dim
ALTER COLUMN name TYPE TEXT,
ALTER COLUMN link TYPE TEXT,
ALTER COLUMN link_google TYPE TEXT,
ALTER COLUMN thumbnail TYPE TEXT;

ALTER TABLE job_postings_fact
ALTER COLUMN job_title_short TYPE TEXT,
ALTER COLUMN job_title TYPE TEXT,
ALTER COLUMN job_location TYPE TEXT,
ALTER COLUMN job_via TYPE TEXT,
ALTER COLUMN job_schedule_type TYPE TEXT,
ALTER COLUMN search_location TYPE TEXT,
ALTER COLUMN job_country TYPE TEXT,
ALTER COLUMN salary_rate TYPE TEXT;

--   Load company_dim
COPY company_dim
FROM 'F:/GIT HUB/my_sql_project/csv_files/company_dim.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    QUOTE '"',
    ENCODING 'UTF8'
);


--   Load skills_dim
COPY skills_dim
FROM 'F:/GIT HUB/my_sql_project/csv_files/skills_dim.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    QUOTE '"',
    ENCODING 'UTF8'
);


--   Load job_postings_fact
COPY job_postings_fact
FROM 'F:/GIT HUB/my_sql_project/csv_files/job_postings_fact.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    QUOTE '"',
    ENCODING 'UTF8'
);


--   Load skills_job_dim
COPY skills_job_dim
FROM 'F:/GIT HUB/my_sql_project/csv_files/skills_job_dim.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    QUOTE '"',
    ENCODING 'UTF8'
);

