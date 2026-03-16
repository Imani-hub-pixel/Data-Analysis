-- window functions
SELECT gender,AVG(salary) AS avg_salary
FROM employee_demographics as dem
JOIN employee_salary as sal
	ON dem.employee_id=sal.employee_id
GROUP BY gender;


SELECT dem.first_name,dem.last_name,gender,
SUM(salary) OVER(partition by gender)
FROM employee_demographics as dem
JOIN employee_salary as sal
	ON dem.employee_id=sal.employee_id
;

SELECT dem.first_name,dem.last_name,gender,salary,
SUM(salary) OVER(partition by gender ORDER BY dem.employee_id) AS Rolling_Total
FROM employee_demographics as dem
JOIN employee_salary as sal
	ON dem.employee_id=sal.employee_id
;

SELECT dem.first_name,dem.last_name,gender,salary,
ROW_NUMBER() OVER(partition by gender ORDER BY salary DESC) AS row_num,
RANK() OVER(partition by gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(partition by gender ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics as dem
JOIN employee_salary as sal
	ON dem.employee_id=sal.employee_id
;
    
    