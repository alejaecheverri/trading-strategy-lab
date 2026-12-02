-- stg_estrategias
-- Capa: silver
-- Qué hace: limpia el catálogo de estrategias de bronze.
--   Renombra columnas, quita espacios, estandariza mayúsculas
--   y convierte textos vacíos en NULL.
-- Fuente: data/bronze/estrategias_catalogo.csv

WITH fuente AS (
    SELECT *
    FROM read_csv_auto(
        'data/bronze/estrategias_catalogo.csv',
        all_varchar = true
    )
),

limpio AS (
    SELECT
        UPPER(TRIM(id))                           AS estrategia_id,
        NULLIF(TRIM(nombre), '')                  AS nombre,
        NULLIF(TRIM(autor), '')                   AS autor,
                CASE
            WHEN LOWER(TRIM(mercados)) IN ('', 'n/a') THEN NULL
            ELSE LOWER(TRIM(mercados))
        END                                       AS mercados,
        LOWER(NULLIF(TRIM(datos_necesarios), '')) AS datos_necesarios,
        UPPER(NULLIF(TRIM(grupo), ''))            AS grupo,
        LOWER(NULLIF(TRIM(prioridad), ''))        AS prioridad,
        LOWER(NULLIF(TRIM(estado), ''))           AS estado,
        NULLIF(TRIM(url), '')                     AS url,
        NULLIF(TRIM(notas), '')                   AS notas
    FROM fuente
)

SELECT *
FROM limpio
ORDER BY estrategia_id