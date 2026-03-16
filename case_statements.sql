-- case statements

SELECT first_name,last_name,age,
CASE
	WHEN age<=30 THEN 'young'
    WHEN age BETWEEN 31 and 50 THEN 'old'
    WHEN age>=50 THEN "on death's door"
END AS age_bracket
FROM employee_demographics;


SELECT first_name,last_name,salary,
CASE
	WHEN salary <50000 THEN salary +(salary*0.05)
    WHEN salary >50000 THEN salary +(salary*0.07)
END AS new_salary,
CASE
	WHEN dept_id=6 THEN salary*0.10
END AS BONUS
FROM employee_salary;

SELECT *
FROM employee_salary;

