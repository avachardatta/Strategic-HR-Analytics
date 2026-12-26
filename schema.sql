-- HR attrition database: 6 tables built from the IBM HR Analytics data.
-- Run order: schema.sql, load_data.sql, analytics_queries.sql

CREATE TABLE department (
    dept_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(20) NOT NULL,
    marital_status VARCHAR(30),
    education INT,
    education_field VARCHAR(100),
    business_travel VARCHAR(50),
    distance_from_home INT,
    job_role VARCHAR(100),
    job_level INT,
    overtime VARCHAR(5),
    CONSTRAINT fk_department
        FOREIGN KEY (dept_id)
        REFERENCES department(dept_id)
);



CREATE TABLE employee_compensation (
    employee_id INT PRIMARY KEY,

    daily_rate DECIMAL(10,2),
    hourly_rate DECIMAL(10,2),
    monthly_rate DECIMAL(10,2),
    monthly_income DECIMAL(10,2),

    percent_salary_hike DECIMAL(5,2),
    stock_option_level INT,

    CONSTRAINT fk_employee_compensation
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);


CREATE TABLE employee_performance (

    employee_id INT PRIMARY KEY,

    environment_satisfaction INT,
    job_involvement INT,
    job_satisfaction INT,
    relationship_satisfaction INT,

    performance_rating INT,

    work_life_balance INT,
    training_times_last_year INT,

    CONSTRAINT fk_employee_performance
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);


CREATE TABLE employee_experience (

    employee_id INT PRIMARY KEY,

    num_companies_worked INT,
    total_working_years INT,

    years_at_company INT,
    years_in_current_role INT,
    years_since_last_promotion INT,
    years_with_curr_manager INT,

    CONSTRAINT fk_employee_experience
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);


CREATE TABLE employee_attrition (

    employee_id INT PRIMARY KEY,

    attrition VARCHAR(10),

    CONSTRAINT fk_employee_attrition
        FOREIGN KEY (employee_id)
        REFERENCES employee(employee_id)
);
