ALTER TABLE pandemic.cases ADD COLUMN geo_id INT UNSIGNED NULL;
UPDATE pandemic.cases c
JOIN pandemic.geo g
  ON TRIM(g.entity)=TRIM(c.entity)
 AND IFNULL(g.code,'')=IFNULL(c.code,'') 
SET c.geo_id = g.id;

ALTER TABLE pandemic.cases
  ADD KEY ix_cases_geo_id (geo_id),
  ADD CONSTRAINT fk_cases_geo FOREIGN KEY (geo_id) REFERENCES pandemic.geo(id);
