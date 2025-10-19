SELECT
  g.id   AS geo_id,
  g.entity,
  g.code,
  AVG(c.number_rabies) AS avg_rabies,
  MIN(c.number_rabies) AS min_rabies,
  MAX(c.number_rabies) AS max_rabies,
  SUM(c.number_rabies) AS sum_rabies
FROM pandemic.cases c
JOIN pandemic.geo g ON g.id = c.geo_id
WHERE c.number_rabies IS NOT NULL
GROUP BY g.id, g.entity, g.code
ORDER BY g.entity, g.code;


