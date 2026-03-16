select first_name,REPLACE(first_name,'a','z')
FROM employee_demographics;

SELECT LOCATE('x','Alexander');

select first_name,LOCATE('An',first_name)
FROM employee_demographics;

select first_name,last_name,
concat(first_name,' ',last_name)
FROM employee_demographics;
