-- Вариант 5

-- Запрос 1
SELECT 12 * (125 - ABS(88 - 93)) AS X;

-- Запрос 2
SELECT *
FROM employees
WHERE department_id = 50;

-- Запрос 3
SELECT
  first_name,
  last_name,
  CASE job_id
    WHEN 'SA_REP' THEN 'Торговый представитель'
    WHEN 'SA_MAN' THEN 'Менеджер по продажам'
    ELSE 'Другое'
  END AS job_title
FROM employees
ORDER BY
  commission_pct DESC NULLS LAST;

-- Запрос 4
SELECT
  first_name,
  last_name,
  COALESCE(commission_pct, 0) AS commission_pct
FROM employees;