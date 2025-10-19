DROP TABLE IF EXISTS pandemic.geo;
CREATE TABLE pandemic.geo (
  id        INT UNSIGNED NOT NULL AUTO_INCREMENT,
  entity    VARCHAR(120) NOT NULL,
  code      VARCHAR(10)  NULL,
  code_key  VARCHAR(10)  GENERATED ALWAYS AS (IFNULL(code, '')) STORED,
  PRIMARY KEY (id),
  UNIQUE KEY uq_geo_entity_code (entity, code_key)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;