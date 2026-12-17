-- 01_database_creation.sql
-- Database: marmara_village
--- Purpose: Enable PostGIS and create the fairdata_v2 schema while preserving the raw imported layers untouched in the public schema. 

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE SCHEMA IF NOT EXISTS fairdata_v2; 

