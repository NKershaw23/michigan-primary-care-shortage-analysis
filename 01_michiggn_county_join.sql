-- Query 3: Michigan Counties Missing from HRSA Data

SELECT DISTINCT
  census.Name AS County_Name
FROM
  `project-dc19631c-51a5-4be1-8ee.michigan_healthcare_analysis.michigan_counties_2020`
    AS census
LEFT JOIN
  `bigquery-public-data.sdoh_hrsa_shortage_areas.hpsa_primary_care` AS hrsa
  ON
    REPLACE(census.Name, ' County', '') = hrsa.County_Name
    AND hrsa.State_Abbr = 'MI'
    AND hrsa.Status_Description = 'Designated'
WHERE
  hrsa.County_Name IS NULL
ORDER BY
  County_Name;