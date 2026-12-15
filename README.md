# FAIR Data Audit: Marmara Region Village Dataset

An independent, unofficial documentation gap analysis and **FAIR-remediated Version 2** (`fairdata_v2`) audit of the open dataset *Village Survey and Boundary Dataset for the Marmara Region, Türkiye* (Zenodo Record [18416346](https://doi.org/10.5281/zenodo.18416346)).

This project is a learning exercise and my first practical FAIR data audit. Its goal is to explore how the FAIR principles—**Findable**, **Accessible**, **Interoperable**, and **Reusable**—apply in practice to a real-world historical geospatial dataset, and how documentation and schema design can be strengthened in a Version 2 workflow.

## Audit Report

- **Report File:** https://github.com/atasdemirr98-design/fair-audit-learning-marmara-dataset/blob/main/FAIR_DATA_AUDIT_MARMARA_DATASET.pdf 

The report presents the five-stage audit methodology, layer inventory and profiling, documentation cross-check, assessment against selected FAIR sub-criteria, prioritization, and PostGIS remediation/validation for Version 2 (`fairdata_v2`).

## What Was Done

- **Layer inventory:** Inspected all 9 spatial layers in QGIS (covering 62,695 total observed features across the audited layers), recording geometry types, observed vs. documented feature counts, coordinate reference systems (CRS), code ranges, and key attribute fields.
- **Data profiling:** Checked for missing, null, empty, and placeholder values (such as `'unknown'` / `'UNKNOWN'` and `'NA'`), field naming and data type inconsistencies, identifier ambiguity, and CRS/geometry validity.
- **Documentation cross-check:** Compared observed layer contents against the dataset's README, codebook, and data dictionary to identify undocumented differences, omissions, or contradictions.
- **FAIR assessment:** Recorded and evaluated 24 findings, each mapped to a primary FAIR sub-criterion, an assessment rating (*Met*, *Partially met*, or *Not met*), and a severity level (*High*, *Medium*, or *Low*).
- **PostGIS remediation and Version 2 validation:** Built a standardized Version 2 schema (`fairdata_v2`) in PostgreSQL 19/PostGIS to resolve high- and medium-severity spatial and structural discrepancies, verified across all 62,695 records with zero record loss.

## Results at a Glance

- **Total findings:** 24
- **Not met:** 9 (37.5%)
- **Partially met:** 15
- **Met:** 0

### Findings by Severity

- **High:** 4 (prevents accurate interpretation or combination of the data)
- **Medium:** 12 (creates ambiguity resolvable via documentation or straightforward fixes)
- **Low:** 8 (cosmetic or limited to a single small layer)

### Main Issues Identified

- Inconsistencies across coordinate reference systems (`EPSG:3857`, `EPSG:32635`, and `EPSG:4326`) and undocumented measurement units.
- Undocumented or partially documented code lists, unspaced ASCII labels, and ambiguous field names or data types.
- Missing layer-level provenance, source resolution, creation methods/tools, and per-layer metadata/identifiers.
- Missing, empty, placeholder (`'unknown'`), or `'NA'` attribute values and undocumented primary keys.

These findings highlight practical areas where clearer metadata, standardized schemas, and thorough documentation can improve dataset reuse.

## Spatial Reference & Geometry Standards (`fairdata_v2`)

In Version 1.0, layers appeared across mixed Coordinate Reference Systems (`EPSG:3857`, `EPSG:32635`, and `EPSG:4326`). In the remediated Version 2 (`fairdata_v2`) schema, all 9 layers are standardized as follows:

- **Projected CRS:** `EPSG:32635` (WGS 84 / UTM zone 35N)
- **Units:** Metres (m) for coordinates; hectares (ha) for area fields (such as `SUM_shp_ar`)
- **Geometry Type:** 100% `MultiPolygon` (normalized via `ST_Multi` with `GIST` spatial indexes on `geom_32635`)
- **Topological Validity:** 100% valid geometries (repaired via `ST_MakeValid`; 0 null geometries, 0 invalid geometries, and 0 non-MultiPolygon records across 62,695 total rows)
- **Provenance Preservation:** Original raw geometries from v1.0 are retained in `geom_raw` alongside standardized geometries in `geom_32635` for traceability

## Scope and Transparency

This is an independent, unofficial audit. Data inspection, findings, interpretations, and assessments are my own, based on the QGIS layers, README, codebook, and data dictionary.

AI tools were used only to assist with English phrasing and layout templates; data inspection and FAIR evaluations were carried out independently.

Additional repository documentation files—such as `METHODS`, `QUALITY`, `CHANGELOG`, and `CITATION`—were not systematically reviewed in this initial pass. Accordingly, this should be read as a preliminary learning exercise that I plan to expand over time.

## Source Dataset

Altınkaya Genel, Ö. (2026). *Village Survey and Boundary Dataset for the Marmara Region, Türkiye (1967–1973 Provincial Annuals; 1980 Soviet Military Maps)* (Version 1.0) [Data set]. Zenodo. <https://doi.org/10.5281/zenodo.18416346>

This repository does not redistribute or modify the original dataset files; it contains only this independent audit report and supporting notes. This work is neither affiliated with nor endorsed by the dataset creator.

## Licence

Unless otherwise noted, this audit report and documentation are released under the **Creative Commons Attribution 4.0 International (CC BY 4.0)** licence. You are welcome to share and adapt these materials with appropriate attribution.

## Contact

**Arife Nur Tasdemir**

- **Email:** atasdemirr98@gmail.com
- **LinkedIn:** [Arife Nur Tasdemir](https://www.linkedin.com/in/arife-nur-tasdemir-0b0832264/)

---

*An independent learning exercise in FAIR data assessment, geospatial data quality, and research data documentation.*
