
SELECT entity, COUNT(DISTINCT code) AS codes
FROM cases
GROUP BY entity
HAVING COUNT(DISTINCT code) > 1;


INSERT INTO geo(entity, code)
SELECT DISTINCT
  NULLIF(TRIM(entity), '')    AS entity,
  NULLIF(TRIM(code),   '')    AS code
FROM cases
WHERE TRIM(entity) <> '';