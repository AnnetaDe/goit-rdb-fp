USE pandemic;

DROP FUNCTION IF EXISTS years_since_year;
DELIMITER //
CREATE FUNCTION years_since_year(y SMALLINT)
RETURNS INT
NOT DETERMINISTIC
NO SQL
SQL SECURITY INVOKER
BEGIN
  IF y IS NULL OR y < 1 OR y > 9999 THEN
    RETURN NULL;
  END IF;
  RETURN TIMESTAMPDIFF(YEAR, MAKEDATE(y,1), CURDATE());
END//
DELIMITER ;
SET GLOBAL log_bin_trust_function_creators = 1;

-- test me
SELECT years_since_year(2020);

SELECT
  entity, code, year_,
  MAKEDATE(year_,1) AS year_start,
  CURDATE()         AS today_date,
  years_since_year(year_) AS years_diff
FROM pandemic.cases
WHERE year_ IS NOT NULL;

