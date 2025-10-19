SET SQL_SAFE_UPDATES = 0;
UPDATE pandemic.cases
SET number_cholera = NULL
WHERE number_cholera IS NULL
   OR TRIM(number_cholera) = ''
   OR TRIM(number_cholera) NOT REGEXP '^[0-9]+$';

UPDATE pandemic.cases
SET number_cholera = CAST(number_cholera AS UNSIGNED)
WHERE TRIM(number_cholera) REGEXP '^[0-9]+$';

ALTER TABLE pandemic.cases
  MODIFY number_cholera INT UNSIGNED NULL;

