CREATE OR REPLACE TABLE `my-project-2027-517719.2027_project_data.Donors` AS
SELECT *
  EXCEPT(age, numberChildren, incomeRating, wealthRating), --this keeps all other columns the same
  SAFE_CAST(age AS INT64) AS age, --safe_cast was used instead of cast because of null values
  SAFE_CAST(numberChildren AS INT64) AS numberChildren,
  SAFE_CAST(incomeRating AS INT64) AS incomeRating,
  SAFE_CAST(wealthRating AS INT64) AS wealthRating
FROM `my-project-2027-517719.2027_project_data.Donors`;
