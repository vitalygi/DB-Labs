-- Вариант 7

-- Запрос 1
SELECT ((30 * 20) / 10) + (20 * 10) AS X;

-- Запрос 2
SELECT *
FROM employees
WHERE department_id <> 50;

-- Запрос 3
SELECT
  first_name,
  last_name,
  CASE job_id
    WHEN 'SA_REP' THEN 'Торговый представитель'
    WHEN 'SA_MAN' THEN 'Менеджер по продажам'
    WHEN 'AD_PRES' THEN 'Президент'
    WHEN 'AD_VP' THEN 'Вице-президент'
    ELSE job_id
  END AS job_title
FROM employees;

-- Запрос 4
SELECT
  first_name,
  last_name
FROM employees
WHERE LOWER(last_name) LIKE 'a%'
ORDER BY RIGHT(last_name, 3);