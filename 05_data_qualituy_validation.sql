-- Query 14: Final Data Quality Check
-- Michigan HPSA Population Designations

SELECT
  Rural_Status_Desc,
  COUNT(*) AS Total_Records,
  COUNT(DISTINCT Source_ID) AS Unique_Designations,
  COUNT(Designation_Pop) AS Records_With_Population,
  COUNT(Total_FTE_Clinicians) AS Records_With_Clinician_Data,
  COUNT(Percent_Pop_Below_Poverty) AS Records_With_Poverty_Data
FROM
  `bigquery-public-data.sdoh_hrsa_shortage_areas.hpsa_primary_care`
WHERE
  State_Abbr = 'MI'
  AND Status_Description = 'Designated'
  AND Type_Desc = 'HPSA Population'
GROUP BY
  Rural_Status_Desc
ORDER BY
  Total_Records DESC;