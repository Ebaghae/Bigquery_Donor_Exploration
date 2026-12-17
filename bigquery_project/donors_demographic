--Check donations by gender
SELECT gender, SUM(totalGivingAmount) AS totalDonations,
ROUND(SUM(totalGivingAmount) * 100.0 / SUM(SUM(totalGivingAmount)) OVER(), 2) AS percentGender
FROM `my-project-2027-517719.2027_project_data.Donors`
GROUP BY gender;

--Check donations by socio economic status
SELECT socioEconomicStatus, SUM(totalGivingAmount) AS Total_donations,
ROUND(SUM(totalGivingAmount) * 100.0 / SUM(SUM(totalGivingAmount)) OVER(), 2) AS percentStatus
FROM `my-project-2027-517719.2027_project_data.Donors`
GROUP BY socioEconomicStatus;

--Check donations by state
SELECT state, SUM(totalGivingAmount) AS Total_donations,
ROUND(SUM(totalGivingAmount) * 100.0 / SUM(SUM(totalGivingAmount)) OVER(), 2) AS percentState
FROM `my-project-2027-517719.2027_project_data.Donors`
GROUP BY state;



-- Retrieve data on top total giving amount grouped by age range
--create CTE to hold the age range data and top donations
WITH Top_donors AS (
SELECT *
FROM `my-project-2027-517719.2027_project_data.Donors`
WHERE totalGivingAmount > 100
ORDER BY totalGivingAmount desc
),
Age_group AS (
  SELECT 
  CASE
  WHEN age IS NULL THEN 'Unknown'
  WHEN age BETWEEN 0 AND  25 THEN '0-25'
  WHEN age BETWEEN 25 AND 50 THEN '25-50'
  WHEN age BETWEEN 50 AND 75 THEN '50-75'
  ELSE '75 AND ABOVE'
  END AS age_range
  FROM Top_donors
)

SELECT age_range,
COUNT(*) AS donor_count, ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percent --OVER keeps every original row intact while adding calculated values next to them.
FROM Age_group
GROUP BY age_range
ORDER BY age_range

--Easier alternative method would be to use the where clause to filter the top donors at the end of the code.
--This is just an example of using multiple common table expressions

