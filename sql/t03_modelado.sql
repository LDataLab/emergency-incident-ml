CREATE SCHEMA IF NOT EXISTS modelado;

-- Tabla para modelado: solo variables disponibles al momento de entrar el reporte.
-- Se excluyen variables que se conocen al cierre (fecha_hora_cierre, clas_con_f_alarma,
-- alcaldia_cierre) porque causarían data leakage si se usaran como predictores.
-- Se excluyen columnas que no se usan en los modelos y tienen nulos (colonia_catalogo,
-- alcaldia_catalogo).
-- Se eliminan los 8 registros sin alcaldia_inicio, para que la tabla no tenga nulos.
CREATE OR REPLACE TABLE modelado.emergencias AS
SELECT
    folio,
    fecha_hora_creacion,
    CAST(EXTRACT(hour FROM fecha_hora_creacion) AS INTEGER)         AS hora,
    CAST(EXTRACT(isodow FROM fecha_hora_creacion) - 1 AS INTEGER)   AS dia_semana,  -- 0 = lunes, 6 = domingo
    tipo_entrada,
    tipo_incidente_c4,
    incidente_c4,
    alcaldia_inicio,
    longitud,
    latitud,
    -- codigo_cierre solo sirve para construir la etiqueta; NO usar como predictor
    codigo_cierre,
    CASE WHEN codigo_cierre = 'F' THEN 1 ELSE 0 END                AS es_falsa_alarma
FROM clean.emergencias
WHERE alcaldia_inicio IS NOT NULL;
