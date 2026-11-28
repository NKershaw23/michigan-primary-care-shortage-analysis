-- Query 9: Compare HPSA Population Shortages by Rural Status

SELECT
  Rural_Status_Desc,
  COUNT(*) AS Total_Records,
  ROUND(AVG(HPSA_Score), 2) AS Average_HPSA_Score,
  MIN(HPSA_Score) AS Lowest_HPSA_Score,
  MAX(HPSA_Score) AS Highest_HPSA_Score
FROM
  `bigquery-public-data.sdoh_hrsa_shortage_areas.hpsa_primary_care`
WHERE
  State_Abbr = 'MI'
  AND Status_Description = 'Designated'
  AND Type_Desc = 'HPSA Population'
GROUP BY
  Rural_Status_Desc
ORDER BY
  Average_HPSA_Score DESC;