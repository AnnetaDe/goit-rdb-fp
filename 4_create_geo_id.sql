USE pandemic;
DROP TABLE IF EXISTS geo;
CREATE TABLE geo (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  entity VARCHAR(120) NOT NULL,
  code   VARCHAR(10)  NULL,
  PRIMARY KEY (geo_id),
  UNIQUE KEY uq_geo_entity_code (entity, code)
) CHARACTER SET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;