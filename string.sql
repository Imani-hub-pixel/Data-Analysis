-- String functions
SELECT LENGTH('skyfall');

SELECT first_name,LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT UPPER('sky');
SELECT LOWER('SKY');

-- trim-get tid of whitespaces(LTRIM,RTRIM)
SELECT TRIM('     sky       ');

-- left and right

SELECT first_name,LEFT(first_name,4)
FROM employee_demographics;

-- substrings
SELECT first_name,
LEFT(first_name,4),
RIGHT(first_name,4),
SUBSTRING(first_name,3,2),
birth_date,
SUBSTRING(birth_date,6,2) AS birth_month
FROM employee_demographics
;
