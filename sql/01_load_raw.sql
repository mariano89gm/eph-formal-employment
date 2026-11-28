-- 01_load_raw.sql
-- Carga todas las bases trimestrales de la EPH (individual y hogar) en DuckDB.
-- Lee desde data/standard/, donde standardize_files.py dejó los archivos
-- con nombres uniformes.
-- Algunos trimestres (ej. 2021 T1, 2024 T3) marcan los faltantes con "NA"
-- en lugar de un campo vacío: nullstr los convierte a NULL.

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