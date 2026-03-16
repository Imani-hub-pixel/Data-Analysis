-- Joins -allow you to combine two tables or more if they have a common column

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

SELECT dm.employee_id,age ,occupation
FROM employee_demographics AS dm
INNER JOIN employee_salary AS sl
	ON dm.employee_id = sl.employee_id
;

-- OUTER JOINS

SELECT *
FROM employee_demographics AS dm
LEFT JOIN employee_salary AS sl
	ON dm.employee_id = sl.employee_id
;

SELECT *
FROM employee_demographics AS dm
RIGHT JOIN employee_salary AS sl
	ON dm.employee_id = sl.employee_id
;

-- SELF JOIN
SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_sa,
emp2.first_name AS first_name_sa,
emp2.last_name AS last_name_sa
FROM employee_salary AS emp1
JOIN employee_salary AS emp2
	ON emp1.employee_id +1 = emp2.employee_id
;

-- joining multiple tables together

SELECT *
FROM employee_demographics AS dm
INNER JOIN employee_salary AS sl
	ON dm.employee_id = sl.employee_id
INNER JOIN parks_departments AS pd
	ON sl.dept_id = pd.department_id
;

SELECT *
FROM parks_departments;



