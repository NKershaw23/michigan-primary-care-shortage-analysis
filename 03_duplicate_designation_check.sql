-- Query 11: Investigate Repeated Designation Scores

SELECT
  Rural_Status_Desc,
  Source_ID,
  COUNT(*) AS Total_Records,
  COUNT(DISTINCT HPSA_Score) AS Unique_Scores,
  MIN(HPSA_Score) AS Lowest_Score,
  MAX(HPSA_Score) AS Highest_Score
FROM
  `bigquery-public-data.sdoh_hrsa_shortage_areas.hpsa_primary_care`
WHERE
  State_Abbr = 'MI'
  AND Status_Description = 'Designated'
  AND Type_Desc = 'HPSA Population'
GROUP BY
  Rural_Status_Desc,
  Source_ID
ORDER BY
  Total_Records DESC;