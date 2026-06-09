-- =====================================================
-- HR EMPLOYEE ATTRITION ANALYSIS PROJECT
-- Tools: MySQL
-- Dataset: HR Employee Attrition
-- =====================================================

-- 1. Total Employees

SELECT COUNT(*) AS Total_Employees
FROM `HR Employee Attrition`;

-- =====================================================

-- 2. Attrition Summary

SELECT Attrition,
COUNT(*) AS Employee_Count
FROM `HR Employee Attrition`
GROUP BY Attrition;

-- =====================================================

-- 3. Overall Attrition Rate

SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS Attrition_Rate
FROM `HR Employee Attrition`;

-- =====================================================

-- 4. Department Wise Attrition

SELECT Department,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY Employees_Left DESC;

-- =====================================================

-- 5. Department Wise Attrition Rate

SELECT
Department,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS Attrition_Rate
FROM `HR Employee Attrition`
GROUP BY Department
ORDER BY Attrition_Rate DESC;

-- =====================================================

-- 6. Gender Wise Attrition

SELECT Gender,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY Gender;

-- =====================================================

-- 7. Marital Status Wise Attrition

SELECT MaritalStatus,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY MaritalStatus
ORDER BY Employees_Left DESC;

-- =====================================================

-- 8. Job Role Wise Attrition

SELECT JobRole,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;

-- =====================================================

-- 9. Education Field Wise Attrition

SELECT EducationField,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY EducationField
ORDER BY Employees_Left DESC;

-- =====================================================

-- 10. Overtime Impact

SELECT OverTime,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY OverTime;

-- =====================================================

-- 11. Overtime Attrition Rate

SELECT
OverTime,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS Attrition_Rate
FROM `HR Employee Attrition`
GROUP BY OverTime;

-- =====================================================

-- 12. Average Salary By Department

SELECT
Department,
ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM `HR Employee Attrition`
GROUP BY Department
ORDER BY Avg_Salary DESC;

-- =====================================================

-- 13. Average Salary By Job Role

SELECT
JobRole,
ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM `HR Employee Attrition`
GROUP BY JobRole
ORDER BY Avg_Salary DESC;

-- =====================================================

-- 14. Top 10 Highest Salary Employees

SELECT
EmployeeNumber,
JobRole,
MonthlyIncome
FROM `HR Employee Attrition`
ORDER BY MonthlyIncome DESC
LIMIT 10;

-- =====================================================

-- 15. Experience Analysis

SELECT
ROUND(AVG(TotalWorkingYears),2) AS Avg_Experience,
ROUND(AVG(YearsAtCompany),2) AS Avg_Tenure
FROM `HR Employee Attrition`;

-- =====================================================

-- 16. Job Satisfaction Analysis

SELECT
JobSatisfaction,
COUNT(*) AS Employees
FROM `HR Employee Attrition`
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- =====================================================

-- 17. Work Life Balance Analysis

SELECT
WorkLifeBalance,
COUNT(*) AS Employees
FROM `HR Employee Attrition`
GROUP BY WorkLifeBalance;

-- =====================================================

-- 18. Attrition by Work Life Balance

SELECT
WorkLifeBalance,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY WorkLifeBalance;

-- =====================================================

-- 19. Salary Band Analysis

SELECT
CASE
WHEN MonthlyIncome < 5000 THEN 'Low Salary'
WHEN MonthlyIncome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
ELSE 'High Salary'
END AS Salary_Band,
COUNT(*) AS Employees
FROM `HR Employee Attrition`
GROUP BY Salary_Band;

-- =====================================================

-- 20. Salary Band Attrition

SELECT
CASE
WHEN MonthlyIncome < 5000 THEN 'Low Salary'
WHEN MonthlyIncome BETWEEN 5000 AND 10000 THEN 'Medium Salary'
ELSE 'High Salary'
END AS Salary_Band,
COUNT(*) AS Employees_Left
FROM `HR Employee Attrition`
WHERE Attrition='Yes'
GROUP BY Salary_Band;

-- =====================================================
-- END OF PROJECT
-- =====================================================