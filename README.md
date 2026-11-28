# Primary Care Provider Shortages in Michigan
### Rural vs. Non-Rural Healthcare Shortage Analysis

**Tools:** Google BigQuery | SQL | Power BI | Microsoft PowerPoint  
**Data Sources:** Health Resources and Services Administration (HRSA) and U.S. Census Bureau  
**Data Period:** Historical 2020 snapshot

## Project Overview

This project examines differences in primary care Health Professional Shortage Area (HPSA) scores across rural, non-rural, and partially rural classifications in Michigan.

Drawing on my background in nursing and my growing skills in data analytics, I wanted to explore healthcare access challenges using publicly available data.

The project combines SQL analysis, data validation, and Power BI visualization to investigate patterns in designated primary care shortage areas.

## Project Objectives

- Compare average primary care HPSA scores across rural classifications.
- Use SQL to filter, aggregate, and validate healthcare data.
- Identify repeated records that could influence calculated averages.
- Recalculate results using distinct designation identifiers.
- Present findings through an interactive Power BI dashboard.

## Data Sources

**HRSA Primary Care HPSA Data**

Historical primary care shortage designation records accessed through Google BigQuery.

**U.S. Census Bureau Michigan County Data**

A reference dataset containing Michigan's 83 counties, used for geographic matching and data validation.

## Methodology

1. Queried public healthcare shortage data using Google BigQuery and SQL.
2. Filtered records to Michigan, designated status, and the HPSA Population designation type.
3. Compared average HPSA scores across rural classifications.
4. Investigated repeated `Source_ID` values and their effect on averages.
5. Recalculated averages using distinct `Source_ID` and HPSA score combinations within each rural classification.
6. Validated selected data fields for missing values.
7. Created Power BI visualizations comparing original and adjusted results.

## Key Findings

### Original vs. Adjusted Average HPSA Scores

| Rural Classification | Original Average | Adjusted Average |
|---|---:|---:|
| Non-Rural | 16.83 | 15.89 |
| Partially Rural | 13.50 | 13.50 |
| Rural | 12.36 | 13.03 |

**Key observation:** Non-rural designations had higher average HPSA scores than rural designations in this dataset.

However, repeated designation records affected the original averages. After recalculating scores with equal weight per distinct identifier within each rural classification, the non-rural versus rural difference decreased from **4.47 to 2.86 points**.

This demonstrates why validating record structure and aggregation methods is essential before interpreting analytical results.

## Data Quality and Validation

The analysis identified repeated `Source_ID` values, including some identifiers appearing dozens of times.

Additional validation confirmed that all 396 records in the selected comparison contained non-null values for:

- Designation population
- Total full-time-equivalent clinicians
- Percentage of population below poverty

Field completeness does not necessarily establish data accuracy.

## Data Limitations

- The dataset represents historical 2020 information, not current Michigan healthcare shortage conditions.
- HPSA scores measure designated shortage severity rather than the total number of physicians available.
- Results describe designation groups and should not be interpreted as countywide comparisons.
- Repeated records required adjusted calculations to avoid disproportionate weighting.

## Technical Skills Demonstrated

**SQL:** Filtering, joins, grouping, aggregation, subqueries, distinct counts, null validation, and data-quality investigation.

**Google BigQuery:** Querying public datasets, working with uploaded reference data, and analyzing healthcare records.

**Power BI:** Data visualization, comparative bar charts, dashboard formatting, and communicating analytical findings.

**Analytical Thinking:** Identifying data limitations, investigating unexpected results, and refining methodology.

## Project Files

This repository includes a Power BI dashboard
## Power BI Dashboard

[![Michigan Primary Care Shortage Dashboard](https://raw.githubusercontent.com/NKershaw23/michigan-primary-care-shortage-analysis/main/Michigan_Healthcare_Shortage_Dashboard.png)](https://github.com/NKershaw23/michigan-primary-care-shortage-analysis/blob/main/MIchigan_Healthcare_Shortage_Dashboard.png)
