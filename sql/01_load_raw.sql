-- 01_load_raw.sql
-- Carga todas las bases trimestrales de la EPH (individual y hogar) en DuckDB.
-- Lee desde data/standard/, donde standardize_files.py dejó los archivos
-- con nombres uniformes.

CREATE OR REPLACE TABLE individual_raw AS
SELECT *
FROM read_csv(
    'data/standard/individual/*.txt',
    delim = ';',
    header = true,
    union_by_name = true,
    filename = true,
    nullstr = ['NA','']
);

CREATE OR REPLACE TABLE hogar_raw AS
SELECT *
FROM read_csv(
    'data/standard/hogar/*.txt',
    delim = ';',
    header = true,
    union_by_name = true,
    filename = true,
    nullstr = ['NA','']
);