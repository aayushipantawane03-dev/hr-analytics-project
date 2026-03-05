-- HR Analytics SQL Practice Project
-- Dataset: IBM HR Attrition Dataset
-- Concepts Used: GROUP BY, HAVING, Subqueries, Correlated Subqueries, Aggregations
-- Total Queries: 35

USE DB1;

select*from hr_Analysis limit 10;

-- SECTION 1: DATA EXPLORATION

-- Total Number of Employees
select count(*) as Total_employees from hr_Analysis;

-- Distinct Departments in the Organization
select Distinct Department from hr_Analysis;

-- Distinct Job Roles
select Distinct JobRole from hr_Analysis;

-- Employee Distribution by Gender
select Gender, count(*) as employee_count from hr_Analysis group by Gender;

-- Business Travel Categories
select distinct BusinessTravel from hr_Analysis

-- Employees Working Overtime
select EmpId , Department , MonthlyIncome from hr_Analysis where OverTime='Yes'

-- Minimum, Maximum and Average Monthly Income
select Max(MonthlyIncome) as Maximum_Salary,
       Min(MonthlyIncome) as Minimum_Salary,
       Avg(MonthlyIncome) as Average_Salary from hr_Analysis;
 
 -- Youngest and Oldest Employees
 select Max(Age) as Oldest,
        Min(Age) as Youngest
        from hr_Analysis;

-- Show full details of the oldest employee
select * from hr_Analysis
where Age=(select Max(Age) from hr_Analysis)

-- Show full details of the younest employee
select * from hr_Analysis
where Age=(select Min(Age) from hr_Analysis)

-- Employees with Maximum Years at Company
select * from hr_Analysis 
where YearsAtCompany= (select Max(YearsAtCompany) from hr_Analysis)

-- Attrition Distribution (Yes vs No)
select Attrition, count(*) as employee_count from hr_Analysis group by Attrition

-- Find department with highest average salary
select Department, avg(MonthlyIncome) as avg_salary from hr_Analysis group by Department order by avg_salary desc limit 1;

-- Find employees earning more than company average salary
select * from hr_Analysis where MonthlyIncome>( select avg(MonthlyIncome) from hr_Analysis)

-- Find departments having more than 100 employees
select Department,count(*) as employee_count from hr_Analysis group by department having count(*)>100;

-- Find employees earning more than the average salary of their department
select * from hr_Analysis h1 where MonthlyIncome>( select avg(MonthlyIncome) from hr_Analysis h2 where h2.Department =h1.Department);

-- Find employees with maximum salary in each department
select * from hr_Analysis h1 where MonthlyIncome=(select MAX(MonthlyIncome) as maximum_salary from hr_Analysis h2 where h2.Department =h1.Department);

-- Find employees whose YearsAtCompany is greater than the average YearsAtCompany of their department.
select * from hr_Analysis h1 where YearsAtCompany >( select avg(YearsAtCompany) as avg_years from hr_Analysis h2 where h2.Department=h1.Department)

-- Find department with second highest average salary
select Department, avg(MonthlyIncome) as average_salary from hr_Analysis group by Department order by average_salary desc limit 1 offset 1

-- Find departments where maximum salary is greater than overall average salary
select Department, max(MonthlyIncome) as max_Salary 
from hr_Analysis
 group by Department 
 having  max(MonthlyIncome)> ( select avg(MonthlyIncome) from hr_Analysis)

-- Find departments where average salary is higher than overall average salary.
select Department, avg(MonthlyIncome) as avg_salry from hr_Analysis 
group by Department 
having avg(MonthlyIncome)>( select avg(MonthlyIncome) from hr_Analysis)

-- Find employees who earn less than their department average but more than the overall company average.
select * from hr_Analysis h1 where MonthlyIncome < ( select avg(MonthlyIncome) from hr_Analysis h2 where h2.Department=h1.Department) 
and 
MonthlyIncome>( select avg(MonthlyIncome) from hr_Analysis)

-- Find average YearsAtCompany per department
select Department, avg(YearsAtCompany) as average_years from hr_Analysis group by Department;

-- Find minimum and maximum MonthlyIncome per JobRole
select JobRole , Max(MonthlyIncome) as Maximum_Salary,
       Min(MonthlyIncome) as Minimum_Salary
	   from hr_Analysis group by JobRole;

-- Count employees in each Department and Gender combination
select count(*) as employee_Count , Department, Gender
from hr_Analysis group by Department, Gender 

-- Find average JobSatisfaction per Department.
select avg(JobSatisfaction) as AVG_JobSatisfaction, Department from hr_Analysis group by Department

-- Find departments where average YearsAtCompany > 5.
select Department ,avg(YearsAtCompany) as avg_years from hr_analysis  group by Department having avg(YearsAtCompany) >5;

-- Find employees whose Age is greater than the average age of their department.
select * from hr_Analysis h1 where Age> (select avg(Age) from hr_Analysis h2 where h2.Department=h1.Department)

-- Find employees whose YearsAtCompany equals the maximum tenure in their department.
select * from hr_Analysis h1 where YearsAtCompany=(select max(YearsAtCompany) from hr_Analysis h2 where h2.Department=h1.Department)

-- Find employees earning less than the minimum salary of another department.
select * from hr_Analysis h1 where MonthlyIncome<( select min(MonthlyIncome) from hr_Analysis h2 where  h2.Department!=h1.Department)

-- Find JobRoles having more than 50 employees
select JobRole , count(*) as employee_count from hr_Analysis group by JobRole having count(*)>50;

-- Find departments where average MonthlyIncome > 7000.
select Department , avg(MonthlyIncome) as avg_salary from hr_Analysis group by Department having avg(MonthlyIncome)>7000

-- Find JobRoles where maximum salary > 15000.
select JobRole , max(MonthlyIncome) as max_Salary from hr_Analysis group by JobRole having max(MonthlyIncome)>15000

-- Find top 5 highest paid employees.
select * from hr_Analysis order by MonthlyIncome desc limit 5

-- Find third highest salary in the company.
 select MonthlyIncome as third_highest_salary from hr_Analysis order by MonthlyIncome desc limit 1 offset 2

-- Find top 2 departments with highest average salary.
select avg(MonthlyIncome), Department from hr_Analysis group by Department order by avg(MonthlyIncome) desc limit 2

-- Find the department with the highest total payroll
select Department, sum(MonthlyIncome) as total_payroll  from hr_Analysis group by Department order by total_payroll  desc limit 1
 
 -- Find employees whose MonthlyIncome is greater than the average salary of their JobRole.
 select * from hr_Analysis h1 where MonthlyIncome> ( select avg(MonthlyIncome) from hr_Analysis h2 where h2.JobRole=h1.JobRole)
 
 -- Find JobRoles whose average YearsAtCompany is greater than the overall company average YearsAtCompany
 select JobRole from hr_Analysis group by JobRole having avg(YearsAtCompany)> ( select avg(YearsAtCompany) from hr_Analysis) 
 
 -- -- Find department with the highest attrition count
 select Department, count(*) as attrition_count from hr_Analysis where Attrition='Yes' group by Department order by attrition_count desc limit 1
 
 
 
 
desc hr_Analysis