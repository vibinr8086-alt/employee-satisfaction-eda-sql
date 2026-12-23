-- Employee Satisfaction EDA
-- Database: MySQL
-- Table: hr_data
-- Dataset: HR_Data_Cleaned_sql.csv (not included in this repository)

/*
Purpose
Explore employee satisfaction scores and compare them across departments,
job roles, tenure groups, overtime status, and attrition status.

The satisfaction fields use numeric scores from 1 to 4. The source file does
not provide the labels for each score, so this analysis refers to the values
by number and does not assign descriptive labels such as low or high.
*/

-- 1. Check the number of records and uniqueness of the employee identifier.
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Employee_Number) AS unique_employee_ids
FROM hr_data;

-- 2. Inspect the imported schema and column names.
SHOW COLUMNS FROM hr_data;

-- If the CSV byte-order mark was imported as part of the first column name,
-- rename it once using the exact name shown by SHOW COLUMNS. Example:
-- ALTER TABLE hr_data
-- CHANGE COLUMN `ï»¿Attrition` Attrition TEXT;

-- 3. Check the number of missing or out-of-range satisfaction scores.
SELECT
    SUM(CASE WHEN Job_Satisfaction IS NULL
                  OR Job_Satisfaction NOT BETWEEN 1 AND 4
             THEN 1 ELSE 0 END) AS invalid_job_scores,
    SUM(CASE WHEN Environment_Satisfaction IS NULL
                  OR Environment_Satisfaction NOT BETWEEN 1 AND 4
             THEN 1 ELSE 0 END) AS invalid_environment_scores,
    SUM(CASE WHEN Relationship_Satisfaction IS NULL
                  OR Relationship_Satisfaction NOT BETWEEN 1 AND 4
             THEN 1 ELSE 0 END) AS invalid_relationship_scores,
    SUM(CASE WHEN Work_Life_Balance IS NULL
                  OR Work_Life_Balance NOT BETWEEN 1 AND 4
             THEN 1 ELSE 0 END) AS invalid_work_life_scores
FROM hr_data;

-- 4. View the overall distribution of job satisfaction scores.
SELECT
    Job_Satisfaction,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hr_data), 1)
        AS employee_percent
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- 5. Compare job satisfaction score counts and percentages by department.
SELECT
    Department,
    Job_Satisfaction,
    COUNT(*) AS employee_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Department),
        1
    ) AS department_percent
FROM hr_data
GROUP BY Department, Job_Satisfaction
ORDER BY Department, Job_Satisfaction;

-- 6. Compare the share scoring 3 or 4 by department.
SELECT
    Department,
    COUNT(*) AS department_employee_count,
    SUM(CASE WHEN Job_Satisfaction IN (3, 4) THEN 1 ELSE 0 END)
        AS employees_scoring_3_or_4,
    ROUND(
        SUM(CASE WHEN Job_Satisfaction IN (3, 4) THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS percent_scoring_3_or_4
FROM hr_data
GROUP BY Department
ORDER BY Department;

-- 7. Calculate attrition percentage at each job satisfaction score.
SELECT
    Job_Satisfaction,
    COUNT(*) AS employees_at_score,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;

-- 8. Calculate attrition percentage at each environment satisfaction score.
SELECT
    Environment_Satisfaction,
    COUNT(*) AS employees_at_score,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Environment_Satisfaction
ORDER BY Environment_Satisfaction;

-- 9. Calculate attrition percentage at each relationship satisfaction score.
SELECT
    Relationship_Satisfaction,
    COUNT(*) AS employees_at_score,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Relationship_Satisfaction
ORDER BY Relationship_Satisfaction;

-- 10. Calculate attrition percentage at each work-life-balance score.
SELECT
    Work_Life_Balance,
    COUNT(*) AS employees_at_score,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Work_Life_Balance
ORDER BY Work_Life_Balance;

-- 11. Compare average satisfaction scores by department.
SELECT
    Department,
    COUNT(*) AS employee_count,
    ROUND(AVG(Job_Satisfaction), 2) AS avg_job_satisfaction,
    ROUND(AVG(Environment_Satisfaction), 2) AS avg_environment_satisfaction,
    ROUND(AVG(Relationship_Satisfaction), 2) AS avg_relationship_satisfaction,
    ROUND(AVG(Work_Life_Balance), 2) AS avg_work_life_balance
FROM hr_data
GROUP BY Department
ORDER BY Department;

-- 12. Compare average job satisfaction by job role.
SELECT
    Job_Role,
    COUNT(*) AS employee_count,
    ROUND(AVG(Job_Satisfaction), 2) AS avg_job_satisfaction
FROM hr_data
GROUP BY Job_Role
ORDER BY avg_job_satisfaction, employee_count DESC;

-- 13. Compare attrition percentage by job role.
SELECT
    Job_Role,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Job_Role
ORDER BY attrition_percent DESC;

-- 14. Compare average satisfaction scores by overtime status.
SELECT
    Over_Time,
    COUNT(*) AS employee_count,
    ROUND(AVG(Job_Satisfaction), 2) AS avg_job_satisfaction,
    ROUND(AVG(Environment_Satisfaction), 2) AS avg_environment_satisfaction,
    ROUND(AVG(Work_Life_Balance), 2) AS avg_work_life_balance
FROM hr_data
GROUP BY Over_Time
ORDER BY Over_Time;

-- 15. Compare attrition percentage by overtime status.
SELECT
    Over_Time,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_who_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        1
    ) AS attrition_percent
FROM hr_data
GROUP BY Over_Time
ORDER BY Over_Time;

-- 16. Compare average satisfaction scores across tenure groups.
SELECT
    Tenure_Group,
    COUNT(*) AS employee_count,
    ROUND(AVG(Job_Satisfaction), 2) AS avg_job_satisfaction,
    ROUND(AVG(Environment_Satisfaction), 2) AS avg_environment_satisfaction,
    ROUND(AVG(Relationship_Satisfaction), 2) AS avg_relationship_satisfaction,
    ROUND(AVG(Work_Life_Balance), 2) AS avg_work_life_balance
FROM hr_data
GROUP BY Tenure_Group
ORDER BY MIN(Years_At_Company);

-- 17. Compare average satisfaction scores by attrition status.
SELECT
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(AVG(Job_Satisfaction), 2) AS avg_job_satisfaction,
    ROUND(AVG(Environment_Satisfaction), 2) AS avg_environment_satisfaction,
    ROUND(AVG(Relationship_Satisfaction), 2) AS avg_relationship_satisfaction,
    ROUND(AVG(Work_Life_Balance), 2) AS avg_work_life_balance
FROM hr_data
GROUP BY Attrition
ORDER BY Attrition;

-- 18. Compare the percentage scoring 1 on each measure by attrition status.
SELECT
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(SUM(CASE WHEN Job_Satisfaction = 1 THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1) AS pct_job_score_1,
    ROUND(SUM(CASE WHEN Environment_Satisfaction = 1 THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1) AS pct_environment_score_1,
    ROUND(SUM(CASE WHEN Relationship_Satisfaction = 1 THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1) AS pct_relationship_score_1,
    ROUND(SUM(CASE WHEN Work_Life_Balance = 1 THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1) AS pct_work_life_score_1
FROM hr_data
GROUP BY Attrition
ORDER BY Attrition;

/*
Summary
I used SQL to validate the employee records and compare satisfaction scores
across employee groups. The results show patterns and associations in this
dataset; they do not establish what caused an employee to leave.
*/

