-- ============================================================================
-- 05_VISUALIZATION_QUERIES.SQL
-- Final batch QA/QC and summary query combining all 9 Marmara layers with
-- UNION ALL to verify total rows (62,695), SRID 32635, null/invalid
-- geometries, and MultiPolygon compliance for reporting and visualization.
-- ============================================================================

-- 5.1 Batch QA/QC across all 9 standardized layers
WITH layer_qa AS (
    SELECT 'climate_zones_v2' AS layer_name, COUNT(*) AS row_count, MIN(ST_SRID(geom_32635)) AS min_srid, MAX(ST_SRID(geom_32635)) AS max_srid, COUNT(*) FILTER (WHERE geom_32635 IS NULL) AS null_geoms, COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)) AS invalid_geoms, COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') AS non_multipolygon FROM fairdata_v2.climate_zones_v2
    UNION ALL
    SELECT 'marmara_fiziki_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_fiziki_v2
    UNION ALL
    SELECT 'marmara_elevation_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_elevation_v2
    UNION ALL
    SELECT 'marmara_bitki_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_bitki_v2
    UNION ALL
    SELECT 'marmara_landuse_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_landuse_v2
    UNION ALL
    SELECT 'marmara_havza_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_havza_v2
    UNION ALL
    SELECT 'marmara_boundingbox_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_boundingbox_v2
    UNION ALL
    SELECT 'marmara_villageboundaries_dissolve_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_villageboundaries_dissolve_v2
    UNION ALL
    SELECT 'marmara_villageboundaries_marmarabol_marmd_bo_v2', COUNT(*), MIN(ST_SRID(geom_32635)), MAX(ST_SRID(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NULL), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND NOT ST_IsValid(geom_32635)), COUNT(*) FILTER (WHERE geom_32635 IS NOT NULL AND ST_GeometryType(geom_32635) <> 'ST_MultiPolygon') FROM fairdata_v2.marmara_villageboundaries_marmarabol_marmd_bo_v2
)
SELECT
    layer_name,
    row_count,
    min_srid,
    max_srid,
    null_geoms,
    invalid_geoms,
    non_multipolygon
FROM layer_qa

UNION ALL

-- 5.2 Dataset-wide total row (expected total: 62,695 rows across 9 layers)
SELECT
    'TOTAL_9_LAYERS' AS layer_name,
    SUM(row_count) AS row_count,
    MIN(min_srid) AS min_srid,
    MAX(max_srid) AS max_srid,
    SUM(null_geoms) AS null_geoms,
    SUM(invalid_geoms) AS invalid_geoms,
    SUM(non_multipolygon) AS non_multipolygon
FROM layer_qa;
