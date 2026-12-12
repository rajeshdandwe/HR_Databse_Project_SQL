/*
TASK 1:

1)WRITE A QUERY FOR SELECT STATEMENTS :-

A. To get data from all the rows and columns in the employees table:
B. select data from the employee id, first name, last name, and hire date of all rows in
the employees table:
C. to get the first name, last name, salary, and new salary:
D. Increase the salary two times and named as New_SALARY from employees table
*/
SELECT * FROM [dbo].[employees];

SELECT employee_id,first_name,last_name,hire_date 
FROM [dbo].[employees];

SELECT first_name,last_name,salary*2 as New_Salary
FROM [dbo].[employees];

/*
2)WRITE A QUERY FOR ORDER BY STATEMENTS :-

A. returns the data from the employee id, first name, last name, hire date, and salary column of
the employees table:
B. to sort employees by first names in alphabetical order:
C. to sort the employees by the first name in ascending order and the last name in descending order:
D. to sort employees by salary from high to low:
E. to sort the employees by values in the hire_date column from:
F. sort the employees by the hire dates in descending order:*/

SELECT employee_id,first_name,last_name,hire_date,salary 
FROM [dbo].[employees];

SELECT employee_id,first_name,last_name,hire_date,salary 
FROM [dbo].[employees]
ORDER BY first_name ASC;

SELECT employee_id,first_name,last_name,hire_date,salary 
FROM [dbo].[employees]
ORDER BY first_name ASC,last_name DESC ;

SELECT employee_id,first_name,last_name,salary 
FROM [dbo].[employees]
ORDER BY salary DESC;

SELECT employee_id,first_name,last_name,hire_date,salary 
FROM [dbo].[employees]
ORDER BY hire_date ASC;

SELECT * FROM [dbo].[employees]
ORDER BY hire_date DESC;
/*
3)WRITE A QUERY FOR DISTINCT STATEMENTS :-
A. selects the salary data from the salary column of the employees table and sorts them from high to
low:
B. select unique values from the salary column of the employees table:
C. selects the job id and salary from the employees table:
D. to remove the duplicate values in job id and salary:
E. returns the distinct phone numbers of employees:
*/
SELECT DISTINCT(salary) from [dbo].[employees]
ORDER BY salary DESC;

SELECT DISTINCT(salary) from [dbo].[employees];

SELECT DISTINCT salary,job_id from [dbo].[employees]
ORDER BY job_id ASC;

SELECT DISTINCT salary,job_id from [dbo].[employees]
ORDER BY job_id DESC;

SELECT DISTINCT employee_id,phone_number FROM [dbo].[employees];

/*
4)WRITE A QUERY FOR TOP N STATEMENTS :-
A. returns all rows in the employees table sorted by the first_name column.
B. to return the first 5 rows in the result set returned by the SELECT clause:
C. to return five rows starting from the 4th row:
D. gets the top five employees with the highest salaries.
E. to get employees who have the 2nd highest salary in the company*/

SELECT * FROM [dbo].[employees]
ORDER BY first_name ASC;

SELECT TOP(5) * FROM [dbo].[employees]
ORDER BY first_name ASC;

SELECT * FROM [dbo].[employees]
ORDER BY first_name
OFFSET 3 ROWS
FETCH NEXT 5 ROWS ONLY;

SELECT TOP(5) salary,first_name,last_name FROM [dbo].[employees]
ORDER BY salary DESC;

SELECT * FROM employees WHERE salary = (SELECT MAX(salary) FROM employees 
WHERE salary < (SELECT MAX(salary) FROM employees));


/*5)WRITE A QUERY FOR WHERE CLAUSE and COMPARISON OPERATORS :-
A. query finds employees who have salaries greater than 14,000 and sorts the results sets based on
the salary in descending order.
B. query finds all employees who work in the department id 5.
C. query finds the employee whose last name is Chen
D. To get all employees who joined the company after January 1st, 1999
E. to find the employees who joined the company in 1999,
F. statement finds the employee whose last name is Himuro
G. the query searches for the string Himuro in the last_name column of the employees table.
H. to find all employees who do not have phone numbers:
I. returns all employees whose department id is not 8.
J. finds all employees whose department id is not eight and ten.
K. to find the employees whose salary is greater than 10,000,
L. finds employees in department 8 and have the salary greater than 10,000:
M. the statement below returns all employees whose salaries are less than 10,000:
N. finds employees whose salaries are greater than or equal 9,000:
O. finds employees whose salaries are less than or equal to 9,000:
*/
 
SELECT * FROM [dbo].[employees]
WHERE salary >14000
ORDER BY salary DESC;

SELECT * FROM [dbo].[employees]
WHERE department_id='5';

SELECT * FROM [dbo].[employees]
WHERE last_name='Chen';

SELECT * FROM [dbo].[employees]
WHERE hire_date>'1999-01-01';

SELECT * FROM [dbo].[employees]
WHERE YEAR(hire_date) = 1999.

SELECT * 
FROM  [dbo].[employees]
WHERE hire_date BETWEEN '1999-01-01' AND '1999-12-31';

SELECT * FROM [dbo].[employees]
WHERE last_name='Himuro';

SELECT * FROM [dbo].[employees]
WHERE last_name LIKE '%Himuro%';

SELECT * FROM [dbo].[employees]
WHERE phone_number IS NULL;

SELECT * FROM employees 
WHERE department_id <> 8;

SELECT * FROM [dbo].[employees]
WHERE department_id NOT IN (8,10);

SELECT * FROM [dbo].[employees]
WHERE salary >10000
ORDER BY salary DESC;

SELECT * FROM [dbo].[employees]
WHERE salary >10000 AND department_id='8';

SELECT * FROM [dbo].[employees]
WHERE salary < 10000
ORDER BY salary DESC;

SELECT * FROM [dbo].[employees]
WHERE salary >= 9000;

SELECT * FROM [dbo].[employees]
WHERE salary <= 9000;

/*6)WRITE A QUERY FOR:-

A. adds a new column named credit_hours to the courses table.
B. adds the fee and max_limit columns to the courses table and places these columns after
the course_name column.
C. changes the attribute of the fee column to NOT NULL.
D. to remove the fee column of the courses table
E. removes the max_limit and credit_hours of the courses table.
*/
CREATE TABLE courses(
courses_id INT,
courses_name VARCHAR(20)
);

ALTER TABLE courses
ADD credit_hours VARCHAR(10);

SELECT * FROM courses;

ALTER TABLE courses
ADD fee INT,max_limit INT;

ALTER TABLE courses
ALTER COLUMN fee INT NOT NULL;

ALTER TABLE courses
DROP COLUMN fee;

ALTER TABLE courses
DROP COLUMN max_limit,credit_hours;

/* SQL FOREIGN KEY constraint*/

CREATE TABLE projects (
project_id INT PRIMARY KEY,
project_name VARCHAR(255),
start_date DATE NOT NULL,
end_date DATE NOT NULL
);

CREATE TABLE project_milestones(
milestone_id INT PRIMARY KEY,
project_id INT,
milestone_name VARCHAR(100)
);

/* 
A. to add an SQL FOREIGN KEY constraint to the project_milestones table to enforce the
relationship between the projects and project_milestones tables.
B. Suppose the project_milestones already exists without any predefined foreign key and you want
to define a FOREIGN KEY constraint for the project_id column so write a Query to add a
FOREIGN KEY constraint to existing table
*/
 ALTER TABLE project_milestones
 ADD CONSTRAINT project_id
 FOREIGN KEY(project_id)
 REFERENCES projects(project_id);

 EXEC sp_help project_milestones;

/*
TASK 2:Logical Operators and Special Operators

1)WRITE A QUERY FOR LOGICAL OPERATORS and OTHER ADVANCED OPERATORS:-
Part 1:-
A. finds all employees whose salaries are greater than 5,000 and less than 7,000:
B. finds employees whose salary is either 7,000 or 8,000:
C. finds all employees who do not have a phone number:
D. finds all employees whose salaries are between 9,000 and 12,000.
E. finds all employees who work in the department id 8 or 9.
F. finds all employees whose first name starts with the string jo
G. finds all employees with the first names whose the second character is 

*/

SELECT * FROM [dbo].[employees]
WHERE salary>5000 AND salary<7000;

SELECT * FROM [dbo].[employees]
WHERE salary IN (7000,8000);

SELECT * FROM [dbo].[employees]
WHERE phone_number IS NULL;

SELECT * FROM [dbo].[employees]
WHERE salary BETWEEN 9000 AND 12000;

SELECT * FROM [dbo].[employees]
WHERE department_id IN (8,9);

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE 'JO%'

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE '_h%'

/*
Part 2:-
A. to find all employees whose salaries are between 2,500 and 2,900:
B. to find all employees whose salaries are not in the range of 2,500 and 2,900:
C. to find all employees who joined the company between January 1, 1999, and December 31, 2000:
D. to find employees who have not joined the company from January 1, 1989 to December 31, 1999:
E. to find employees who joined the company between 1990 and 1993:
*/

SELECT * FROM [dbo].[employees]
WHERE salary BETWEEN 2500 AND 2900;

SELECT * FROM [dbo].[employees]
WHERE salary NOT BETWEEN 2500 AND 2900;

SELECT * FROM [dbo].[employees]
WHERE hire_date BETWEEN '1999-01-01' AND '2000-12-31'

SELECT * FROM [dbo].[employees]
WHERE hire_date NOT BETWEEN '1989-01-01' AND '1999-12-31'

SELECT * FROM [dbo].[employees]
WHERE hire_date BETWEEN '1990-01-01' AND '1993-12-31'

/*
Part 3:-
A. to find all employees whose first names start with Da
B. to find all employees whose first names end with er
C. to find employees whose last names contain the word an:
D. retrieves employees whose first names start with Jo and are followed by at most 2 characters:
E. to find employees whose first names start with any number of characters and are followed by at
most one character:
F. to find all employees whose first names start with the letter S but not start with Sh:
*/
SELECT * FROM [dbo].[employees]
WHERE first_name LIKE 'Da%'

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE '%er'

SELECT * FROM [dbo].[employees]
WHERE last_name LIKE '%an%'

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE 'Jo__'

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE '_%'

SELECT * FROM [dbo].[employees]
WHERE first_name LIKE 'S_%'
AND first_name NOT LIKE 'Sh%'

/*Part 4:-
A. retrieves all employees who work in the department id 5.
B. To get the employees who work in the department id 5 and with a salary not greater than 5000.
C. statement gets all the employees who are not working in the departments 1, 2, or 3.
D. retrieves all the employees whose first names do not start with the letter D.
E. to get employees whose salaries are not between 5,000 and 1,000.*/

SELECT * FROM [dbo].[employees]
WHERE department_id IN(5);

SELECT * FROM [dbo].[employees]
WHERE department_id IN(5) AND salary!>5000;

SELECT * FROM [dbo].[employees]
WHERE department_id NOT IN(1,2,3);

SELECT * FROM [dbo].[employees]
WHERE first_name NOT LIKE 'D%';

SELECT * FROM [dbo].[employees]
WHERE salary NOT BETWEEN 1000 AND 5000;

/*Part 5:-
A. Write a query to get the employees who do not have any dependents by above image
B. To find all employees who do not have the phone numbers
C. To find all employees who have phone numbers*/

SELECT e.* FROM employees e 
LEFT JOIN dependents d 
ON d.employee_id = e.employee_id 
WHERE d.dependent_id IS NULL; 

SELECT * FROM [dbo].[employees]
WHERE phone_number IS NULL;

SELECT * FROM [dbo].[employees]
WHERE phone_number IS NOT NULL;

/*
TASK 3:
JOINS:INNER JOIN
1) Write a Query to
A. To get the information of the department id 1,2, and 3
B. To get the information of employees who work in the department id 1, 2 and 3
C.Write a Query to get the first name, last name, job title, and department name of employees who work
in department id 1, 2, and 3.*/

SELECT * FROM [dbo].[departments]
WHERE department_id IN(1,2,3);

SELECT employees.first_name,employees.last_name,departments.department_id
FROM [dbo].[employees] 
INNER JOIN [dbo].[departments]
ON employees.department_id=departments.department_id
WHERE departments.department_id IN(1,2,3);

SELECT employees.first_name,employees.last_name,departments.department_name,jobs.job_title
FROM [dbo].[jobs]
INNER JOIN [dbo].[employees]
ON employees.job_id=jobs.job_id
INNER JOIN [dbo].[departments]
ON employees.department_id=departments.department_id
WHERE departments.department_id IN(1,2,3);
 
/*Write a Query :--
A. To query the country names of US, UK, and China
B. query retrieves the locations located in the US, UK and China:
C. To join the countries table with the locations table
D. to find the country that does not have any locations in the locations table
*/

SELECT * FROM countries
WHERE country_id IN('US','UK','CN');

SELECT LC.city,C.country_name FROM countries AS C
INNER JOIN locations AS LC
ON C.country_id=LC.country_id
WHERE C.country_id IN('US','UK','CH');

SELECT * FROM countries AS C
RIGHT JOIN locations AS LC
ON C.country_id=LC.country_id

SELECT c.country_name FROM countries c 
LEFT JOIN locations l 
ON l.country_id = c.country_id 
WHERE l.location_id IS NULL;

--SQL self-join

SELECT * FROM [dbo].[employees]

SELECT e.first_name AS employee, m.first_name AS manager 
FROM employees e 
LEFT JOIN employees m 
ON e.manager_id = m.employee_id;

--SQL FULL OUTER JOIN clause

USE CX_139;

CREATE TABLE fruits (
fruit_id INT PRIMARY KEY,
fruit_name VARCHAR (255) NOT NULL,
basket_id INTEGER
);

CREATE TABLE baskets (
basket_id INT PRIMARY KEY,
basket_name VARCHAR (255) NOT NULL
);

INSERT INTO baskets (basket_id, basket_name)
VALUES
(1, 'A'),
(2, 'B'),
(3, 'C');

INSERT INTO fruits (
fruit_id,
fruit_name,
basket_id
)
VALUES
(1, 'Apple', 1),
(2, 'Orange', 1),
(3, 'Banana', 2),
(4, 'Strawberry', NULL);

/*
A. Write a query to returns each fruit that is in a basket and each basket that has a fruit, but also
returns each fruit that is not in any basket and each basket that does not have any fruit.
B. Write a query to find the empty basket, which does not store any fruit
C. Write a query which fruit is not in any basket*/

SELECT * FROM fruits
FULL OUTER JOIN baskets
ON fruits.basket_id=baskets.basket_id;

SELECT baskets.basket_id FROM  baskets
FULL OUTER JOIN fruits
ON fruits.basket_id=baskets.basket_id
WHERE fruits.fruit_name IS NULL;

SELECT fruits.fruit_name FROM  baskets
FULL OUTER JOIN fruits
ON fruits.basket_id=baskets.basket_id
WHERE  baskets.basket_id IS NULL;

--SQL CROSS JOIN clause

CREATE TABLE sales_organization (
sales_org_id INT PRIMARY KEY,
sales_org VARCHAR (255)
);
CREATE TABLE sales_channel (
channel_id INT PRIMARY KEY,
channel VARCHAR (255)
);

INSERT INTO sales_organization (sales_org_id, sales_org)
VALUES
(1, 'Domestic'),
(2, 'Export');

INSERT INTO sales_channel (channel_id, channel)
VALUES
(1, 'Wholesale'),
(2, 'Retail'),
(3, 'eCommerce'),
(4, 'TV Shopping');

--Write a Query To find the all possible sales channels that a sales organization

SELECT * FROM sales_organization
CROSS JOIN sales_channel
ORDER BY sales_org_id;

USE HR_DATABASE_MANAGEMENT_SYSTEM;

--TASK 4:

/*
SQL GROUP BY clause
Write a Query
A. to group the values in department_id column of the employees table:
B. to count the number of employees by department:
C. returns the number of employees by department
D. to sort the departments by headcount:
E. to find departments with headcounts are greater than 5:
F. returns the minimum, maximum and average salary of employees in each department.
G. To get the total salary per department,
H. groups rows with the same values both department_id and job_id columns in the same group then
return the rows for each of these groups*/

SELECT department_id FROM employees
GROUP BY department_id;

SELECT department_id,COUNT(employee_id) AS Number_Of_Employee 
FROM employees
GROUP BY department_id;

SELECT department_id,COUNT(*) AS headcount
FROM employees
GROUP BY department_id
ORDER BY headcount DESC;

SELECT department_id,COUNT(*) AS headcount
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;

SELECT department_id, MIN(salary) AS Minimum_salary,AVG(salary) 
AS Average_salary,MAX(salary) AS Maximum_salary
FROM employees
GROUP BY department_id;

SELECT department_id, SUM(salary) AS Total_salary FROM employees
GROUP BY department_id;

SELECT department_id, job_id
FROM employees
GROUP BY department_id, job_id;

--SQL HAVING clause

/*Write a Query
A. To get the managers and their direct reports, and to group employees by the managers
and to count the direct reports.
B. To find the managers who have at least five direct reports
C. calculates the sum of salary that the company pays for each department and selects only
the departments with the sum of salary between 20000 and 30000.
D. To find the department that has employees with the lowest salary greater than 10000
E. To find the departments that have the average salaries of employees between 5000 and
7000*/

SELECT employee_id,manager_id, COUNT(*) AS direct_report 
FROM employees
WHERE manager_id IS NOT NULL 
GROUP BY employee_id,manager_id;

SELECT manager_id, COUNT(*) AS direct_report 
FROM employees
GROUP BY manager_id
HAVING COUNT(*)>=5;

SELECT dp.department_id,dp.department_name,SUM(emp.salary) AS SUM_OF_SALARY
FROM employees AS emp
INNER JOIN departments AS dp
ON dp.department_id=emp.department_id
GROUP BY dp.department_id,dp.department_name
HAVING SUM(emp.salary) BETWEEN 20000 and 30000;

SELECT dp.department_id,dp.department_name,MIN(emp.salary) AS SUM_OF_SALARY
FROM employees AS emp
INNER JOIN departments AS dp
ON dp.department_id=emp.department_id
GROUP BY dp.department_id,dp.department_name
HAVING MIN(emp.salary) >10000

SELECT dp.department_id,dp.department_name,AVG(emp.salary) AS SUM_OF_SALARY
FROM employees AS emp
INNER JOIN departments AS dp
ON dp.department_id=emp.department_id
GROUP BY dp.department_id,dp.department_name
HAVING AVG(emp.salary) BETWEEN 5000 and 7000;

--TASK 5

--1)SQL UNION operator
--Write a Query to combine the first name and last name of employees and dependents
SELECT first_name,last_name FROM employees
UNION 
SELECT first_name,last_name FROM dependents

--2)SQL INTERSECT operator
SELECT first_name,last_name FROM employees
INTERSECT
SELECT first_name,last_name FROM dependents

--3)SQL EXISTS operator
--A. finds all employees who have at least one dependent.
--B . finds employees who do not have any dependents:

SELECT first_name FROM employees
WHERE EXISTS(SELECT 1 
			FROM dependents
			WHERE dependents.employee_id=employees.employee_id
);

SELECT first_name FROM employees
WHERE NOT EXISTS(SELECT * 
			FROM dependents
			WHERE dependents.employee_id=employees.employee_id
);

--4) SQL CASE expression
/*
Questions:-
A. Suppose the current year is 2000. How to use the simple CASE expression to get the
work anniversaries of employees by
B. Write a Query If the salary is less than 3000, the CASE expression returns “Low”. If the salary
is between 3000 and 5000, it returns “average”. When the salary is greater than 5000, the CASE
expression returns “High”.
*/

SELECT 
    first_name,
    last_name,
    hire_date,
    CASE 2000 - YEAR(hire_date)
        WHEN 1 THEN '1 year'
		WHEN 2 THEN '2 years'
        WHEN 3 THEN '3 years'
        WHEN 4 THEN '4 years'
        WHEN 5 THEN '5 years'
        WHEN 6 THEN '6 years'
        WHEN 7 THEN '7 years'
        WHEN 8 THEN '8 years'
		WHEN 9 THEN '9 years'
        WHEN 10 THEN '10 years'
		WHEN 11 THEN '11 years'
        ELSE 'No milestone'
    END AS Work_anniversary
FROM 
    employees
ORDER BY 
    first_name;


SELECT first_name,
	   last_name,
	   salary,
	   CASE
	   WHEN salary <3000 THEN 'Low'
	   WHEN salary BETWEEN 3000 AND 5000 THEN 'Average'
	   ELSE 'High'
	END AS Salary_Category
FROM employees;

--5) SQL UPDATE statement
SELECT * FROM employees

UPDATE employees
SET last_name='Lopez'
WHERE employee_id='192';

--FINAL TASK (Advanced Queries)

/*
A. Combine Above two queries using subquery inorder find all departments located at the
location whose id is 1700 and find all employees that belong to the location 1700 by
using the department id list of the previous query
B. to find all employees who do not locate at the location 1700:
C. finds the employees who have the highest salary:
D. finds all employees who salaries are greater than the average salary of all employees:
E. finds all departments which have at least one employee with the salary is greater than
10,000:
F. finds all departments that do not have any employee with the salary greater than 10,000:
G. to find the lowest salary by department
H. finds all employees whose salaries are greater than the lowest salary of every department:
I. finds all employees whose salaries are greater than or equal to the highest salary of every
department
J. returns the average salary of every department
K. to calculate the average of average salary of departments :
L. finds the salaries of all employees, their average salary, and the difference between the
salary of each employee and the average salary.
*/


SELECT employee_id,first_name,last_name
FROM employees
WHERE department_id IN (
			SELECT department_id
			FROM departments
			WHERE location_id='1700'
);

SELECT first_name,last_name
FROM employees
WHERE department_id NOT IN (
			SELECT department_id
			FROM departments

			WHERE location_id='1700'
);

SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

SELECT employee_id,first_name,last_name,salary
FROM employees
WHERE salary >(SELECT AVG(salary) FROM employees);

SELECT department_name,department_id
FROM departments
WHERE NOT EXISTS (
	SELECT 1 
	FROM employees 
	WHERE salary>10000 AND employeeS.department_id =departments.department_id
);

SELECT department_name,department_id
FROM departments
WHERE EXISTS (
	SELECT 1 
	FROM employees 
	WHERE salary>10000 AND employeeS.department_id =departments.department_id
);

SELECT department_id, MIN(salary) AS lowest_salary 
FROM employees 
GROUP BY department_id;

SELECT 
    d.department_name AS DEPARTMENT,
    e.first_name AS EMPLOYEES
FROM employees e
JOIN departments d 
    ON e.department_id= d.department_id
WHERE e.salary > ALL (
    SELECT MIN(salary)
    FROM employees
    GROUP BY department_id
	 HAVING MIN(salary) IS NOT NULL
);	

SELECT 
    d.department_name AS DEPARTMENT,
    e.first_name AS EMPLOYEES
FROM employees e
JOIN departments d 
    ON e.department_id= d.department_id
WHERE e.salary >= ALL (
    SELECT MAX(salary)
    FROM employees
    GROUP BY department_id
);

SELECT department_id,department_name ,(SELECT AVG(SALARY) FROM employees
					WHERE employees.department_id=departments.department_id
				   )AS Average_Salary  
FROM departments;

SELECT AVG(dept_avg_salary) FROM ( SELECT d.department_id, AVG(e.salary) AS dept_avg_salary
						FROM departments d
						JOIN employees e
						ON d.department_id = e.department_id
						GROUP BY d.department_id
)AS Average_Salary  



/*L. finds the salaries of all employees, their average salary, and the difference between the
salary of each employee and the average salary.
*/

SELECT employee_id,salary,AVG(salary) OVER () AS Average_Salary, 
salary - AVG(salary) OVER () AS salary_difference 
FROM employees;






