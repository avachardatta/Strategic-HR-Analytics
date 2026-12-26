-- Loads the CSV files in this repo into the tables created by schema.sql.
-- Run from the repo folder with psql (\copy reads the files from your own computer):
--   psql -d your_database -v ON_ERROR_STOP=1 -f schema.sql -f load_data.sql -f analytics_queries.sql
-- In pgAdmin: right-click each table, Import/Export Data, pick the matching CSV, Header = on.

\copy department (dept_id, department_name) FROM 'dept.csv' WITH (FORMAT csv, HEADER true)
\copy employee FROM 'emp.csv' WITH (FORMAT csv, HEADER true)
\copy employee_attrition FROM 'emp_attr.csv' WITH (FORMAT csv, HEADER true)
\copy employee_compensation FROM 'emp_compensation.csv' WITH (FORMAT csv, HEADER true)
\copy employee_experience FROM 'emp_experience.csv' WITH (FORMAT csv, HEADER true)
\copy employee_performance FROM 'emp_performance.csv' WITH (FORMAT csv, HEADER true)
