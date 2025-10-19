SELECT
  entity,
  code,
  year_,
  MAKEDATE(year_, 1)              AS year_start,   -- 'YYYY-01-01'
  CURDATE()                       AS today_date,
  TIMESTAMPDIFF(YEAR, MAKEDATE(year_,1), CURDATE()) AS years_diff
FROM pandemic.cases
WHERE year_ IS NOT NULL;
