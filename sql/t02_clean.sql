CREATE SCHEMA IF NOT EXISTS clean;

CREATE OR REPLACE TABLE clean.emergencias AS
SELECT
    TRIM(folio) AS folio,
    TRY_CAST(fecha_hora_creacion AS TIMESTAMP) AS fecha_hora_creacion,
    TRY_CAST(fecha_hora_cierre AS TIMESTAMP) AS fecha_hora_cierre,
    TRIM(tipo_incidente_c4) AS tipo_incidente_c4,
    TRIM(incidente_c4) AS incidente_c4,
    TRIM(alcaldia_inicio) AS alcaldia_inicio,
    TRIM(codigo_cierre) AS codigo_cierre,
    TRIM(clas_con_f_alarma) AS clas_con_f_alarma,
    TRIM(tipo_entrada) AS tipo_entrada,
    TRIM(alcaldia_cierre) AS alcaldia_cierre,
    TRIM(alcaldia_catalogo) AS alcaldia_catalogo,
    TRIM(colonia_catalogo) AS colonia_catalogo,
    TRY_CAST(longitud AS DOUBLE) AS longitud,
    TRY_CAST(latitud AS DOUBLE) AS latitud
FROM raw.emergencias;
