-- ============================================================================
-- 1. COMMON GEOMETRY TRANSFORMATION, INDEXING, AND STANDARDIZATION
-- As a conclusion to the FAIR data findings and the inventory table,
-- there are some common steps and commands in PostgreSQL for cleaning and
-- standardization as follows:
-- ============================================================================

-- 1st Step: Common Geometry Transformation, repair and MultiPolygon standard
ST_Multi(
    ST_MakeValid(
        ST_Transform(geom, 32635)
    )
)::geometry(MultiPolygon, 32635) AS geom_32635

-- 2nd Step: Assign SRID if missing (0), then convert to EPSG:32635 and MultiPolygon
ST_Multi(
    ST_MakeValid(
        CASE
            WHEN ST_SRID(geom) = 0 THEN ST_Transform(ST_SetSRID(geom, 4326), 32635)
            ELSE ST_Transform(geom, 32635)
        END
    )
)::geometry(MultiPolygon, 32635) AS geom_32635

-- Create GIST spatial index and update table statistics
CREATE INDEX IF NOT EXISTS idx_<layer_name_v2>_geom_32635
ON fairdata_v2.<layer_name_v2>
USING GIST (geom_32635);

ANALYZE fairdata_v2.<layer_name_v2>;

-- ============================================================================
-- 2. LAYER-SPECIFIC ATTRIBUTE CLEANING AND CATEGORY LABELING
-- Layer-specific fields (text normalization, trimming/NULLIF for blank or
-- 'unknown' values, keeping *_raw columns, and CASE WHEN category labels)
-- are applied according to each layer's schema.
-- ============================================================================

-- 2.1 Climate (climate_zones_v2): clean whitespace/'unknown' in iklim_ad
-- and map iklm_kateg codes to climate category labels.
NULLIF(NULLIF(BTRIM(iklim_ad), ''), 'unknown') AS climate_name_raw,
NULLIF(NULLIF(UPPER(BTRIM(iklim_ad)), ''), 'UNKNOWN') AS climate_name_clean,
CASE
    WHEN iklm_kateg = 3 THEN 'Semi-continental (Yarıkontinent)'
    WHEN iklm_kateg = 4 THEN 'Mediterranean (Akdeniz)'
    WHEN iklm_kateg IS NULL THEN 'Unclassified'
    ELSE 'Other'
END AS climate_category_label

-- 2.2 Physical features (marmara_fiziki_v2): clean fizik_ad ('yuksdag' ->
-- 'yuksek_dag', blank/'unknown' -> NULL) and map fzk_katego to landform labels.
CASE
    WHEN NULLIF(BTRIM(LOWER(fizik_ad)), '') IS NULL
         OR BTRIM(LOWER(fizik_ad)) = 'unknown' THEN NULL
    WHEN BTRIM(LOWER(fizik_ad)) = 'yuksdag' THEN 'yuksek_dag'
    ELSE BTRIM(LOWER(fizik_ad))
END AS fizik_ad_clean,
CASE
    WHEN fzk_katego = 1 THEN 'daglik'
    WHEN fzk_katego = 2 THEN 'yuksek_dag'
    WHEN fzk_katego = 3 THEN 'plato'
    WHEN fzk_katego = 4 THEN 'ova'
    ELSE 'unknown'
END AS fizik_category_label

-- 2.3 Elevation (marmara_elevation_v2): keep gridcode_raw and filter out
-- NULL or negative values in gridcode_clean.
gridcode AS gridcode_raw,
CASE
    WHEN gridcode IS NULL OR gridcode < 0 THEN NULL
    ELSE gridcode
END AS gridcode_clean

-- 2.4 Vegetation / Soil (marmara_bitki_v2): clean blank/'unknown'/'null' values
-- in soil_n and soil_ca, separating *_raw and *_clean fields.
CASE
    WHEN soil_n IS NULL OR LOWER(BTRIM(soil_n)) IN ('', 'unknown', 'null') THEN NULL
    ELSE LOWER(BTRIM(soil_n))
END AS soil_n_clean,
CASE
    WHEN soil_ca IS NULL OR soil_ca < 0 THEN NULL
    ELSE soil_ca
END AS soil_ca_clean

-- ============================================================================
-- 3. VERIFICATION AND BATCH QUALITY CONTROL (QA/QC)
-- After creating the standardized *_v2 layers, verify that target standards
-- are met: row counts, SRID = 32635, null geometries, invalid geometries,
-- and non-MultiPolygon features using COUNT(*) FILTER (...) and UNION ALL.
-- ============================================================================

-- 3.1 Single-layer check template: verify row count, SRID, and geometry health
SELECT
    '<layer_name_v2>' AS layer_name,
    COUNT(*) AS total_rows,
    ST_SRID(geom_32635) AS srid,
    COUNT(*) FILTER (WHERE geom_32635 IS NULL) AS null_geoms,
    COUNT(*) FILTER (WHERE NOT ST_IsValid(geom_32635)) AS invalid_geoms,
    COUNT(*) FILTER (WHERE ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') AS non_multipolygon
FROM fairdata_v2.<layer_name_v2>
GROUP BY ST_SRID(geom_32635);

-- 3.2 Batch QA/QC summary across standardized layers (example with UNION ALL)
SELECT
    'climate_zones_v2' AS layer_name,
    COUNT(*) AS total_rows,
    ST_SRID(geom_32635) AS srid,
    COUNT(*) FILTER (WHERE geom_32635 IS NULL) AS null_geoms,
    COUNT(*) FILTER (WHERE NOT ST_IsValid(geom_32635)) AS invalid_geoms,
    COUNT(*) FILTER (WHERE ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') AS non_multipolygon
FROM fairdata_v2.climate_zones_v2
GROUP BY ST_SRID(geom_32635)

UNION ALL

SELECT
    'marmara_fiziki_v2',
    COUNT(*),
    ST_SRID(geom_32635),
    COUNT(*) FILTER (WHERE geom_32635 IS NULL),
    COUNT(*) FILTER (WHERE NOT ST_IsValid(geom_32635)),
    COUNT(*) FILTER (WHERE ST_GeometryType(geom_32635) <> 'ST_MultiPolygon')
FROM fairdata_v2.marmara_fiziki_v2
GROUP BY ST_SRID(geom_32635)

ORDER BY layer_name;
