# FAIR Data Audit: Marmara Region Village Dataset

An independent and unofficial FAIR documentation audit of the open dataset *Village Survey and Boundary Dataset for the Marmara Region, Türkiye* (Zenodo Record [18416346](https://doi.org/10.5281/zenodo.18416346)).

This project is a learning exercise and my first practical FAIR data audit. Its purpose is to explore how the FAIR principles — Findable, Accessible, Interoperable, and Reusable — can be applied to a real-world historical geospatial dataset.

## Audit Report

[FAIR_Data_Audit_Marmara_Dataset.pdf](FAIR_Data_Audit_Marmara_Dataset.pdf)

The report presents the audit methodology, dataset inspection, findings, and assessment against selected FAIR sub-criteria.

## What Was Done

- **Layer inventory:** Inspection of all 9 GeoPackage layers in QGIS, including geometry types, feature counts, coordinate reference systems (CRS), codes, and key attribute fields.
- **Data profiling:** Examination of missing and placeholder values, empty fields, data types, identifiers, and coordinate reference systems.
- **Documentation cross-check:** Comparison of the actual layer contents with the dataset's README, codebook, and data dictionary.
- **FAIR assessment:** Identification and evaluation of 24 findings, each assigned to a FAIR sub-criterion, an assessment status (Met, Partially met, or Not met), and a severity level (High, Medium, or Low).

## Results at a Glance

- **Total findings:** 24
- **Not met:** 7
- **Partially met:** 17
- **Met:** 0

### Findings by Severity

- **High:** 4
- **Medium:** 12
- **Low:** 8

### Main Issues Identified

- Inconsistencies in coordinate reference systems.
- Undocumented or insufficiently documented code lists.
- Missing provenance information.
- Missing, empty, or placeholder attribute values.

These findings highlight areas where improved metadata, documentation, and data management practices could strengthen the dataset's FAIRness.

## Scope and Transparency

This is an independent and unofficial audit. The data inspection, findings, interpretations, and assessments are my own, based on the GeoPackage layers, README, codebook, and data dictionary.

AI tools were used only to assist with English phrasing and layout templates. The data inspection and FAIR assessments were independently conducted.

Other documentation files available in the dataset repository, such as `METHODS`, `QUALITY`, `CHANGELOG`, and `CITATION`, were not systematically reviewed as part of this initial audit.

Therefore, the results should be understood as a preliminary assessment rather than a comprehensive evaluation of the dataset's overall FAIR compliance. This project is intended as a learning exercise that I plan to expand in the future.

## Source Dataset

Altınkaya Genel, Ö. (2026). *Village Survey and Boundary Dataset for the Marmara Region, Türkiye (1967–1973 Provincial Annuals; 1980 Soviet Military Maps)* (Version 1.0) [Data set]. Zenodo.

https://doi.org/10.5281/zenodo.18416346

**Dataset licence:** Creative Commons Attribution 4.0 International (CC BY 4.0).

This repository does not redistribute or modify the original dataset files. It contains only the independent audit report and related documentation.

This project is not affiliated with or endorsed by the dataset creator.

## Licence

Unless otherwise stated, this audit report is released under the **Creative Commons Attribution 4.0 International (CC BY 4.0)** licence.

You are free to share and adapt this report with appropriate attribution.

## Contact

**Arife Nur Tasdemir**

- Email: atasdemirr98@gmail.com
- LinkedIn: [Arife Nur Tasdemir](https://www.linkedin.com/in/arife-nur-tasdemir-0b0832264/)

---

*An independent learning exercise in FAIR data assessment, geospatial data quality, and research data documentation.*
