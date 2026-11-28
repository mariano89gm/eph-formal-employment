-- 02_labor_rates.sql
-- Tasas de actividad, empleo y desocupación por trimestre (ponderadas).
--
-- Definiciones (INDEC):
--   tasa_actividad    = PEA / población total
--   tasa_empleo       = ocupados / población total
--   tasa_desocupacion = desocupados / PEA
--   PEA               = ocupados + desocupados (ESTADO IN (1, 2))
--
-- Validación: reproduce las cifras oficiales del INDEC
-- (ej. 2023 T1: actividad 48,3%, empleo 45,0%, desocupación 6,9%).



WITH totales AS (
    SELECT
        ANO4, TRIMESTRE,
        SUM(CASE WHEN ESTADO = 1 THEN PONDERA ELSE 0 END)      AS ocupados,
        SUM(CASE WHEN ESTADO = 2 THEN PONDERA ELSE 0 END)      AS desocupados,
        SUM(CASE WHEN ESTADO IN (1, 2) THEN PONDERA ELSE 0 END) AS pea,
        SUM(PONDERA)                                            AS poblacion
    FROM individual_raw
    GROUP BY ANO4, TRIMESTRE
    )
SELECT
    ANO4, TRIMESTRE,
    ROUND(100.0 * pea / poblacion, 1)         AS tasa_actividad,
    ROUND(100.0 * ocupados / poblacion, 1)    AS tasa_empleo,
    ROUND(100.0 * desocupados / pea, 1)       AS tasa_desocupacion
FROM totales
ORDER BY ANO4, TRIMESTRE

