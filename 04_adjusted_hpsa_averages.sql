-- Query 13: Average HPSA Score by Unique Designation

SELECT
  Rural_Status_Desc,
  COUNT(*) AS Unique_Designations,
  ROUND(AVG(HPSA_Score), 2) AS Adjusted_Average_HPSA_Score
FROM
  (
    SELECT DISTINCT
      Rural_Status_Desc,
      Source_ID,
      HPSA_Score
    FROM
      `bigquery-public-data.sdoh_hrsa_shortage_areas.hpsa_primary_care`
    WHERE
      State_Abbr = 'MI'
      AND Status_Description = 'Designated'
      AND Type_Desc = 'HPSA Population'
      AND Source_ID IS NOT NULL
      AND HPSA_Score IS NOT NULL
  ) AS Unique_Records
GROUP BY
  Rural_Status_Desc
ORDER BY
  Adjusted_Average_HPSA_Score DESC;

