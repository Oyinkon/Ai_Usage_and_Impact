USE workfirst;

SET SQL_SAFE_UPDATES = 0;

SELECT *
FROM ai_usage_and_impact_;

CREATE TABLE ai_usage_and_impact_cleaning
LIKE ai_usage_and_impact_;

INSERT INTO ai_usage_and_impact_cleaning
SELECT *
FROM ai_usage_and_impact_;

SELECT * 
FROM ai_usage_and_impact_cleaning;


SELECT * 
FROM ai_usage_and_impact_cleaning2;

WITH DUPLICATE_CTE AS 
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY user_id, age,gender, country, user_type, education_level, profession, monthly_income, ai_tool, ai_purpose) AS row_num
FROM ai_usage_and_impact_cleaning
)
SELECT *
FROM DUPLICATE_CTE 
WHERE row_num >1;

CREATE TABLE `ai_usage_and_impact_cleaning2` (
  `User_ID` text,
  `Age` int DEFAULT NULL,
  `Gender` text,
  `Country` text,
  `User_Type` text,
  `Education_Level` text,
  `Profession` text,
  `Monthly_Income` int DEFAULT NULL,
  `AI_Tool` text,
  `AI_Purpose` text,
  `row_num` int 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO ai_usage_and_impact_cleaning2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY user_id, age,gender, country, user_type, education_level, profession, monthly_income, ai_tool, ai_purpose) AS row_num
FROM ai_usage_and_impact_cleaning;

SELECT * 
FROM ai_usage_and_impact_cleaning2
WHERE row_num >1;

DELETE
FROM ai_usage_and_impact_cleaning2
WHERE row_num >1;

SELECT * 
FROM ai_usage_and_impact_cleaning2;

SELECT distinct AI_Tool
FROM ai_usage_and_impact_cleaning2;


UPDATE ai_usage_and_impact_cleaning2
SET Profession = 'Customer Support, Experience & AI Support' 
WHERE profession like '%Kunde%';

ALTER TABLE ai_usage_and_impact_cleaning2
DROP COLUMN row_num;

SELECT * 
FROM ai_usage_and_impact_cleaning2
WHERE ai_tool = '';

DELETE
FROM ai_usage_and_impact_cleaning2
WHERE Profession = '';

DELETE FROM ai_usage_and_impact_cleaning2
WHERE AI_purpose IS NULL OR TRIM(ai_purpose) = '';

UPDATE ai_usage_and_impact_cleaning2
SET profession = 'Unknown'
WHERE profession IS NULL OR TRIM(education_level) = '';

UPDATE ai_usage_and_impact_cleaning2
SET profession = 'Students'
WHERE user_type = 'Student'
  AND (profession IS NULL OR TRIM(profession) = '');
