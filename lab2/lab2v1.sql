-- Вариант 1

-- Запрос 1
SELECT ((30 * 20) / 10) + (20 * 10) AS X;

-- Запрос 2
SELECT *
FROM locations
WHERE postal_code IS NOT NULL AND postal_code <> '';

-- Запрос 3
SELECT
  first_name,
  last_name,
  UPPER(SUBSTRING(first_name, 1, 3) || SUBSTRING(last_name, 1, 2)) AS identifier
FROM employees;

-- Запрос 4
SELECT
  first_name,
  last_name
FROM employees
WHERE
  LOWER(last_name) LIKE 'a%'
ORDER BY
  RIGHT(last_name, 3);