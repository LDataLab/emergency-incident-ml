CREATE SCHEMA IF NOT EXISTS raw;

CREATE OR REPLACE TABLE raw.emergencias AS
SELECT *
FROM read_csv(
    'data/raw/emergencias.csv',
    header = true,
    all_varchar = true
);
