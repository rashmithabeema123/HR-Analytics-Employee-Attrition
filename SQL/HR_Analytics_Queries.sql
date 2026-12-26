CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;
SELECT DATABASE();

USE hr_analytics;
SELECT COUNT(*) AS Total_Employees
FROM employees;

SELECT *
FROM employees
LIMIT 10;

SELECT COUNT(*) AS Total_Employees
FROM employees;

SELECT COUNT(*) AS Total_Columns
FROM information_schema.columns
WHERE table_schema = 'hr_analytics'
AND table_name = 'employees';

DESCRIBE employees;

SELECT EmployeeNumber, COUNT(*) AS Duplicate_Count
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;


SELECT
    SUM(CASE WHEN EmployeeNumber IS NULL
        THEN 1 ELSE 0 END) AS Missing_ID,
    SUM(CASE WHEN Age IS NULL
        THEN 1 ELSE 0 END) AS Missing_Age,
    SUM(CASE WHEN MonthlyIncome IS NULL
        THEN 1 ELSE 0 END) AS Missing_Income,
    SUM(CASE WHEN Department IS NULL
        THEN 1 ELSE 0 END) AS Missing_Department,
    SUM(CASE WHEN AttritionFlag IS NULL
        THEN 1 ELSE 0 END) AS Missing_Attrition
FROM employees;


SELECT Attrition, AttritionFlag,
	COUNT(*) AS Employee_Count
FROM employees
GROUP BY Attrition, AttritionFlag;   

SELECT COUNT(*) AS Total_Employees
FROM employees; 

SELECT COUNT(*) AS Attrition_Count
FROM employees
WHERE Attrition = 'Yes';

SELECT COUNT(*) AS Retained_Employees
FROM employees
WHERE Attrition = 'No';

SELECT ROUND(
	SUM(AttritionFlag) * 100.0/ COUNT(*),2
) AS Attrition_Rate
FROM employees;

SELECT ROUND( 
	SUM(CASE WHEN Attrition = 'No'
		THEN 1 ELSE 0 END) *100.0 / COUNT(*), 2
) AS Retention_Rate
FROM employees;

SELECT ROUND(AVG(Age),2) AS Average_Age
FROM employees;

SELECT ROUND(AVG(MonthlyIncome),2)
AS Average_Monthly_Income
FROM employees;

SELECT ROUND(AVG(YearsAtCompany),2)
AS Average_Tenure
FROM employees;

SELECT
	COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    COUNT(*) - SUM(AttritionFlag)
		AS Retained_Employees,
    ROUND(SUM(AttritionFlag)* 100.0
		/ COUNT(*),2) AS Attrition_Rate,
    ROUND((COUNT(*) - SUM(AttritionFlag))
		*100.0/ COUNT(*),2) AS Retention_Rate,
    ROUND(AVG(Age),2) AS Average_Age,
    ROUND(AVG(MonthlyIncome),2)
		AS Average_Monthly_Income,
    ROUND(AVG(YearsAtCompany),2)
		AS Average_Tenure
FROM employees;        


/*
BUSINESS INSIGHTS: HR KPI ANALYSIS
1. The dataset contains 1,470 employees.
2. A total of 237 employees left the
   organization.
3. The overall attrition rate is 16.12%.
4. The retained employee percentage
   is 83.88%.
5. The average employee age is 36.92 years.
6. The average monthly income is 6502.93.
7. The average employee tenure is 7.01 years.
RECOMMENDATION:
Investigate attrition patterns across
departments, job roles, compensation,
overtime and employee satisfaction to
identify potential retention opportunities.
*/

SELECT
	Department,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    COUNT(*) - SUM(AttritionFlag)
		AS Retained_Employees,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY Department
ORDER BY Attrition_Rate DESC;        


SELECT 
	Department,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(MonthlyIncome),2)
		AS Average_Monthly_Income
FROM employees
GROUP BY Department
ORDER BY Average_Monthly_Income DESC;        

SELECT
	Department,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY Department
HAVING SUM(AttritionFlag)*100.0/COUNT(*)>
( 
			SELECT SUM(AttritionFlag) * 100.0
				/ COUNT(*)
            FROM employees
 )
 ORDER BY Attrition_Rate DESC;
 
 /*
BUSINESS INSIGHTS: DEPARTMENT ANALYSIS

1. Sales has the highest attrition rate
   of 20.63%.

2. Human Resources has an attrition rate
   of 19.05%.

3. Research and Development has the lowest
   attrition rate of 13.84%.

4. Research and Development has the highest
   attrition count of 133 employees.

5. Sales and Human Resources exceed the
   overall company attrition rate of 16.12%.

RECOMMENDATIONS:

- Investigate workload and sales targets.
- Review department-wise compensation.
- Conduct department-specific feedback surveys.
- Develop targeted employee retention strategies.
*/

SELECT
	JobRole,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    COUNT(*) - SUM(AttritionFlag)
		AS Retained_Employees,
   ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;        

SELECT
	 JobRole,
     COUNT(*) AS Total_Employees,
     SUM(AttritionFlag) AS Attrition_Count,
     ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC
LIMIT 3;

SELECT 
	JobRole,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(MonthlyIncome),2)
		AS Average_Salaty,
    ROUND(AVG(JobSatisfaction),2)
		AS Average_Job_Satisfaction,
    ROUND(SUM(AttritionFlag)*100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;     

SELECT 
	JobRole,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate,
CASE
	WHEN SUM(AttritionFlag) * 100.0
		/ COUNT(*) >= 25
        THEN 'High Risk'
    WHEN SUM(AttritionFlag) *100.0
		/ COUNT(*) >= 1
        THEN 'Medium Risk'
    ELSE 'Low Risk'
END AS Risk_category
FROM employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;    

/*
BUSINESS INSIGHTS: JOB ROLE ANALYSIS

1. Sales Representatives have the highest
   attrition rate of 39.76%.

2. Laboratory Technicians have the highest
   attrition count of 62 employees.

3. Research Directors have the lowest
   attrition rate of 2.50%.

4. Attrition rates vary significantly
   across different job roles.

5. Based on our defined classification,
   Sales Representatives fall into the
   high-risk category.

RECOMMENDATIONS:

- Investigate sales targets and workload.
- Review role-specific compensation.
- Improve career development opportunities.
- Conduct role-specific employee surveys.
- Prioritize retention initiatives based
  on both attrition rate and count.
*/

SELECT 
	SalaryGroup,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*), 2) AS Attrition_Rate,
    ROUND(AVG(MonthlyIncome),2)
		AS Average_Salary
FROM employees
GROUP BY SalaryGroup
ORDER BY Attrition_Rate DESC;        

SELECT
	Attrition,
    COUNT(*) AS Total_Employees,
    ROUND(AVG(MonthlyIncome),2)
		AS Average_Monthly_Income,
   MIN(MonthlyIncome) AS Minimum_Salary,
   MAX(MonthlyIncome) AS Maximum_Salary
FROM employees
GROUP BY Attrition;   
   
SELECT 
	OverTime,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    COUNT(*) - SUM(AttritionFlag)
		 AS Retained_Employess,
    ROUND(SUM(AttritionFlag)*100.0
		/ count(*),2) AS Attrition_Rate
FROM employees
GROUP BY OverTime
ORDER BY Attrition_Rate DESC;        

SELECT 
	SalaryGroup,
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY SalaryGroup, OverTime
ORDER BY Attrition_Rate DESC;       


SELECT 
	Department,
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) *100.0
		/ COUNT(*),2) AS Attrition_Rate
FROM employees
GROUP BY Department, OverTime
ORDER BY Attrition_Rate DESC;   

/*
BUSINESS INSIGHTS: SALARY AND OVERTIME

1. Employees who left earned an average
   monthly income of 4787.09.

2. Retained employees earned an average
   monthly income of 6832.74.

3. Departed employees earned approximately
   30% less on average.

4. Employees working overtime have an
   attrition rate of 30.53%.

5. Employees not working overtime have
   an attrition rate of 10.44%.

6. Employees working overtime have
   approximately 2.92 times the observed
   attrition rate of other employees.

RECOMMENDATIONS:

- Review employee compensation structures.
- Monitor excessive overtime and workload.
- Improve workforce planning.
- Introduce flexible working arrangements.
- Investigate combined salary and overtime
  patterns for targeted retention initiatives.

LIMITATIONS:

These findings indicate associations
and do not establish causation.
*/     

WITH Role_Attrition AS (
	SELECT
		JobRole,
        COUNT(*) AS Total_Employees,
        SUM(AttritionFlag) AS Attrition_Count,
        ROUND(SUM(AttritionFlag) * 100.0
			/ COUNT(*),2) AS Attrition_Rate
    FROM employees
    GROUP BY JobRole
)
SELECT * 
FROM Role_Attrition
WHERE Attrition_Rate > (
	SELECT SUM(AttritionFlag) * 100.0
		/ COUNT(*)
    FROM employees
)
ORDER BY Attrition_Rate DESC;    

WITH Role_Attrition AS(
	SELECT
		JobRole,
        COUNT(*) AS Total_Employees,
        SUM(AttritionFlag) AS Attrition_Count,
        ROUND(SUM(AttritionFlag) * 100.0
			/ COUNT(*),2) AS Attrition_Rate
     FROM employees
     GROUP BY JobRole
)
SELECT *,
		RANK() OVER(
			ORDER BY Attrition_Rate DESC
		) AS Attrition_Rank
FROM Role_Attrition
ORDER BY Attrition_Rank;        

WITH Salary_Ranking AS (
	SELECT
		EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        DENSE_RANK() OVER(
			PARTITION BY Department
			ORDER BY MonthlyIncome DESC
		) AS Salary_Rank
    FROM employees
)
SELECT * 
FROM Salary_Ranking
WHERE Salary_Rank <=3
ORDER BY Department, Salary_Rank;    

WITH Employee_Ranking AS(
	SELECT
		EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        Row_Number() OVER (
			PARTITION BY Department
            ORDER BY MonthlyIncome DESC,
					 EmployeeNumber ASC
	    ) AS Row_Num
    FROM employees
 )
 SELECT * 
 FROM Employee_Ranking
 WHERE Row_Num <=3
 ORDER BY Department, Row_Num;
 
 SELECT 
	Department, 
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(
		SUM(AttritionFlag) * 100.0 /
        SUM(SUM(AttritionFlag)) OVER (),
        2
    ) AS Attrition_Contribution
FROM employees
GROUP BY Department
ORDER  BY Attrition_Contribution DESC;    

SELECT 
	EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    ROUND(AVG(MonthlyIncome) OVER (
		PARTITION BY Department), 2)
        AS Department_Avg_Salary,
	ROUND(MonthlyIncome - AVG(MonthlyIncome) OVER ( PARTITION BY Department),2) AS Salary_Difference
    FROM employees
    ORDER BY Department, Salary_Difference;
    
    /*
BUSINESS INSIGHTS: ADVANCED SQL ANALYSIS

1. Sales Representatives rank first in
   job role attrition rate.

2. Four job roles exceed the overall
   organization attrition rate.

3. Research and Development contributes
   56.12% of total employee attrition.

4. Sales contributes 38.82% of total
   employee attrition.

5. Department-level salary comparisons
   help identify compensation differences
   for further investigation.

SQL TECHNIQUES USED:

- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- DENSE_RANK()
- ROW_NUMBER()
- PARTITION BY
- Aggregate Window Functions
- Subqueries
- Conditional Aggregation
*/


CREATE OR REPLACE VIEW vw_hr_kpis AS
SELECT
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    COUNT(*) - SUM(AttritionFlag)
        AS Retained_Employees,
    ROUND(SUM(AttritionFlag) * 100.0
        / COUNT(*), 2) AS Attrition_Rate,
    ROUND((COUNT(*) - SUM(AttritionFlag))
        * 100.0 / COUNT(*), 2) AS Retention_Rate,
    ROUND(AVG(Age), 2) AS Average_Age,
    ROUND(AVG(MonthlyIncome), 2)
        AS Average_Monthly_Income,
    ROUND(AVG(YearsAtCompany), 2)
        AS Average_Tenure
FROM employees;


SELECT * FROM vw_hr_kpis;

CREATE OR REPLACE VIEW vw_department_attrition AS
SELECT
	Department,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
		/ COUNT(*),2) AS Attrition_Rate,
    ROUND(AVG(MonthlyIncome),2) AS Average_Salary
FROM employees
GROUP BY Department;    

SELECT *
FROM vw_department_attrition
ORDER BY Attrition_Rate DESC;

CREATE OR REPLACE VIEW vw_jobrole_attrition AS
SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
        / COUNT(*), 2) AS Attrition_Rate,
    ROUND(AVG(MonthlyIncome), 2) AS Average_Salary
FROM employees
GROUP BY JobRole;

SELECT *
FROM vw_jobrole_attrition
ORDER BY Attrition_Rate DESC;

CREATE OR REPLACE VIEW vw_overtime_attrition AS
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(AttritionFlag) AS Attrition_Count,
    ROUND(SUM(AttritionFlag) * 100.0
        / COUNT(*), 2) AS Attrition_Rate
FROM employees
GROUP BY OverTime;

SELECT *
FROM vw_overtime_attrition
ORDER BY Attrition_Rate DESC;

SHOW FULL TABLES
FROM hr_analytics
WHERE Table_type = 'VIEW';