--  This section represents the catalog/column exploration queries, GROUP BY / COUNT class distributions,
-- and ST_IsValid / NULL diagnostic checks across Marmara GIS layers.
============================================================================
-- 4.1. Catalog and Column Discovery 
--For the inspection of the data (available tables and columns ) in both source and fairdata_v2 schemas. Follow queries,

SELECT
    table_schema,
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema IN ('public', 'fairdata_v2')
ORDER BY table_schema, table_name, ordinal_position;
============================================================================
--4.2. Class / Category Distributions (GROUP BY + COUNT)
-- Check frequency distributions for coded and cleaned attribute columns.

-- Climate categories (climate_zones_v2)
SELECT
    iklm_kateg,
    climate_category_label,
    COUNT(*) AS record_count
FROM fairdata_v2.climate_zones_v2
GROUP BY iklm_kateg, climate_category_label
ORDER BY record_count DESC;

-- Physical landform categories (marmara_fiziki_v2)
SELECT
    fzk_katego,
    fizik_category_label,
    fizik_ad_clean,
    COUNT(*) AS record_count
FROM fairdata_v2.marmara_fiziki_v2
GROUP BY fzk_katego, fizik_category_label, fizik_ad_clean
ORDER BY record_count DESC;

-- Elevation summary distribution (marmara_elevation_v2)
SELECT
    COUNT(*) AS total_rows,
    COUNT(gridcode_clean) AS valid_gridcode_rows,
    COUNT(*) - COUNT(gridcode_clean) AS null_or_filtered_rows,
    MIN(gridcode_clean) AS min_gridcode,
    MAX(gridcode_clean) AS max_gridcode
FROM fairdata_v2.marmara_elevation_v2;

-- 4.3 Geometry Validity and NULL Attribute Checks
-- Identify NULL geometries, invalid geometries, and NULL attribute values.
-- ----------------------------------------------------------------------------
SELECT
    '<layer_name_v2>' AS layer_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE geom_32635 IS NULL) AS null_geom_count,
    COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)) AS invalid_geom_count
FROM fairdata_v2.<layer_name_v2>;

-- Inspect invalid geometry reasons where applicable
SELECT
    ST_IsValidReason(geom_32635) AS invalid_reason,
    COUNT(*) AS issue_count
FROM fairdata_v2.<layer_name_v2>
WHERE geom_32635 IS NOT NULL
  AND NOT ST_IsValid(geom_32635)
GROUP BY ST_IsValidReason(geom_32635)
ORDER BY issue_count DESC;
