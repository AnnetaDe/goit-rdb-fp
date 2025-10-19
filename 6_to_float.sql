SET SQL_SAFE_UPDATES = 0;


ALTER TABLE pandemic.cases
  ADD COLUMN number_rabies_dec DECIMAL(20,8) NULL AFTER number_rabies;
  
UPDATE pandemic.cases
SET number_rabies_dec =
  CAST(REPLACE(TRIM(number_rabies), ',', '') AS DECIMAL(20,8))
WHERE TRIM(REPLACE(number_rabies, ',', '')) REGEXP '^[0-9]+(\\.[0-9]+)?$';

ALTER TABLE pandemic.cases
  DROP COLUMN number_rabies,
  CHANGE COLUMN number_rabies_dec number_rabies DECIMAL(20,8) NULL;
ALTER TABLE pandemic.cases
  MODIFY number_rabies DECIMAL(15,7) NULL;
