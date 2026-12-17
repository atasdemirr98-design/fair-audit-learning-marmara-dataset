--ALL STEPS FOR PREPARING INVENTORY TABLE 
  
--1. Step: Creating the tables ('CREATE TABLE') 
--After inserting and examining the data, all information is now in the inventory table. The inventory table represents baseline 
--information about the available layers before cleaning and analysis, such as layer counts, feature/row counts, how the CRS matches 
--the documentation, and many findings identified. 

--Create the inventory table to track audited layers and FAIR gap-analysis metrics
CREATE TABLE IF NOT EXISTS fairdata_v2.data_inventory (
    layer_id            SERIAL PRIMARY KEY,
    layer_name          TEXT NOT NULL,
    theme               TEXT,
    observed_features   INT,
    documented_features INT,
    observed_crs        VARCHAR(20),
    target_crs          VARCHAR(20) DEFAULT 'EPSG:32635',
    findings_count      INT
);
[cite: 19, 20]

 -- 2. Step: Insert the 9 audited Marmara Gıs layers into the inventory table for a record of observed vs. documented feature counts, source CRS, and audit findings.
INSERT INTO fairdata_v2.data_inventory
    (layer_name, theme, observed_features, documented_features, observed_crs, findings_count)
VALUES
    ('marmara_immd_iklim',           'Climate zones',                   18,    18,   'EPSG:3857',  3),
    ('marmara_fiziki',               'Landforms / physical geography',  53,    53,   'EPSG:3857',  2),
    ('marmara_elevation',            'Elevation classes',               57294, 8000, 'EPSG:3857',  3),
    ('landuse_marmarabolimr',        'Land use',                        926,   NULL, 'EPSG:3857',  3),
    ('imarmd_havza',                 'Basins/watersheds',             9,     9,    'EPSG:3857',  2),
    ('c260323_marmaravill_Dissolve', 'Village-level merged attributes', 4021,  NULL, 'EPSG:32635', 4),
    ('bitkicog_top',                 'Plant/soil categories',         347,   347,  'EPSG:3857',  2),
    ('marmarabol_imarmd_bo',         'bo category layer',               26,    26,   'EPSG:3857',  1),
    ('marmara_village_boundingbox',  'Bounding box',                    1,     1,    'EPSG:4326',  2);
[cite: 20]

 --3. Step: Examination of the data
 -- After inserting the data, the post-insertion inspection phase confirms everything landed properly, 
 -- reviews the structure, and spots anomalies before cleaning or analysis. In this regard, the SQL queries used are as follows:
  
--SQL queries were used to retrieve, inspect, and validate inserted records. 

--Inventory and Table Context Inspection 
SELECT *
FROM fairdata_v2.data_inventory
ORDER BY layer_id DESC
LIMIT 15; 

--Record Count Verification 
SELECT COUNT(*) AS total_records
FROM fairdata_v2.data_inventory;   

--Inserted Record Verification 
SELECT COUNT(*) AS inserted_records
FROM fairdata_v2.data_inventory
WHERE layer_id BETWEEN 1 AND 9;

-- Inspect tables and column data types before transforming layers
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name ILIKE '%marmara%'
ORDER BY table_name, ordinal_position;
[cite: 20, 21, 24]






