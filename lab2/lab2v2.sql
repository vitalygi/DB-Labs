-- Вариант 2

-- Запрос 1
SELECT
  first_name || ' ' || last_name AS full_name,
  salary AS salary,
  CAST(salary * 0.87 AS integer) AS salary_minus_tax
FROM employees;

-- Запрос 2
SELECT
  first_name,
  last_name,
  job_id,
  hire_date
FROM employees
WHERE
  EXTRACT(YEAR FROM hire_date) BETWEEN 1995 AND 1999
  OR job_id IN ('AD_PRES', 'AD_VP', 'AD_ASST')
LIMIT 5;

-- Запрос 3
SELECT
  first_name,
  last_name,
  salary,
  hire_date,
  CAST((EXTRACT(YEAR FROM AGE(NOW(), hire_date)) * 12 + EXTRACT(MONTH FROM AGE(NOW(), hire_date))) AS integer) AS months_worked
FROM employees;

-- Запрос 4
SELECT
  first_name,
  last_name
FROM employees
WHERE
  LOWER(last_name) NOT LIKE '%u%'
ORDER BY
  RIGHT(first_name, 3);
