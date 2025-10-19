CREATE TABLE pandemic.cases (
  entity              VARCHAR(120) CHARACTER SET utf8mb4 NOT NULL,
  code                VARCHAR(120) CHARACTER SET utf8mb4 NULL,
  year_               smallint      NOT NULL,
  number_yaws         int           NULL,
  polio_cases         int           NULL,
  guinea_worm_cases   int           NULL,
  number_rabies       int           NULL,
  number_malaria      int           NULL,
  number_hiv          int           NULL,
  number_tuberculosis int           NULL,
  number_smallpox     int           NULL,
  cholera_cases       int           NULL
) CHARACTER SET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
