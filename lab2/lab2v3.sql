-- Вариант 3

-- Запрос 1
SELECT NOW() AS X;

-- Запрос 2
SELECT *
FROM locations
WHERE postal_code IS NOT NULL AND postal_code <> '';

-- Запрос 3
SELECT
  first_name,
  last_name,
  CASE job_id
    WHEN 'SA_REP' THEN 'Торговый представитель'
    WHEN 'SA_MAN' THEN 'Менеджер по продажам'
    ELSE 'Другое'
  END AS job_title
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