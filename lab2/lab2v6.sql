-- Вариант 6

-- Запрос 1
SELECT
  first_name || ' ' || last_name AS full_name,
  salary AS salary,
  salary * 1.302 AS salary_with_contributions
FROM employees;

-- Запрос 2
SELECT
  first_name,
  last_name,
  salary,
  commission_pct
FROM employees
WHERE
  salary >= 10000
  AND commission_pct IS NOT NULL
ORDER BY
  commission_pct DESC;

-- Запрос 3
SELECT
  first_name,
  last_name,
  COALESCE(commission_pct, 0) AS commission_pct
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