SELECT MAX(monthly_income), min(monthly_income)
  FROM ai_usage_and_impact_cleaning2;
  
  SELECT MAX(age), min(age)
  FROM ai_usage_and_impact_cleaning2;
  
  SELECT *
  FROM ai_usage_and_impact_cleaning2;
  
 SELECT
    COUNT(*) AS total_users,
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    ROUND(AVG(Age), 1) AS avg_age,
    MIN(Monthly_Income) AS min_income,
    MAX(Monthly_Income) AS max_income,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2;

SELECT
    User_Type,
    AI_Purpose,
    profession,
    COUNT(*) AS user_count
FROM ai_usage_and_impact_cleaning2
GROUP BY User_Type, AI_Purpose, profession
ORDER BY User_Type, user_count DESC;

WITH tool_counts AS (
    SELECT
        Profession,
        AI_Tool,
        COUNT(*) AS users_using_tool,
        ROW_NUMBER() OVER (
            PARTITION BY Profession
            ORDER BY COUNT(*) DESC, AI_Tool ASC
        ) AS rn
    FROM ai_usage_and_impact_cleaning2
    GROUP BY Profession, AI_Tool
)
SELECT
    Profession,
    AI_Tool AS top_ai_tool,
    users_using_tool
FROM tool_counts
ORDER BY users_using_tool DESC;

-- Check the oldest users
SELECT User_ID,Age, User_Type, Profession, Country
FROM ai_usage_and_impact_cleaning2
ORDER BY Age DESC
LIMIT 10;

-- Check the highest incomes
SELECT User_ID, Monthly_Income, Country, User_Type, Profession
FROM ai_usage_and_impact_cleaning2
ORDER BY Monthly_Income DESC
LIMIT 10;

SELECT *
FROM ai_usage_and_impact_cleaning2
WHERE User_ID IN ('U0210', 'U0248');

SELECT *
FROM ai_usage_and_impact_cleaning2
WHERE country = 'india'
ORDER BY Monthly_Income DESC;

SELECT *
FROM ai_usage_and_impact_cleaning2
WHERE Monthly_Income > 10000
ORDER BY Monthly_Income DESC;

UPDATE ai_usage_and_impact_cleaning2
SET monthly_income = null
WHERE monthly_income > 10000; 

UPDATE ai_usage_and_impact_cleaning2
SET Age = NULL
WHERE Age > 85;

SELECT
    COUNT(*) AS total_users,
    COUNT(Age) AS valid_age_count,
    MIN(Age) AS min_age,
    MAX(Age) AS max_age,
    ROUND(AVG(Age), 1) AS avg_age,
    COUNT(Monthly_Income) AS valid_income_count,
    MIN(Monthly_Income) AS min_income,
    MAX(Monthly_Income) AS max_income,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2;

-- 1. Breakdown by User_Type (Students vs. Professionals, average age & income)
SELECT
    User_Type,
    COUNT(*) AS user_count,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM your_table_name
GROUP BY User_Type
ORDER BY user_count DESC;

-- 2. Most popular AI tools
SELECT
    AI_Tool,
    COUNT(*) AS user_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ai_usage_and_impact_cleaning2), 1) AS pct_users
FROM ai_usage_and_impact_cleaning2
GROUP BY AI_Tool
ORDER BY user_count DESC;

-- 3. Most common AI purposes
SELECT
    AI_Purpose,
    COUNT(*) AS user_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ai_usage_and_impact_cleaning2), 1) AS pct_users
FROM ai_usage_and_impact_cleaning2
GROUP BY AI_Purpose
ORDER BY user_count DESC;

UPDATE ai_usage_and_impact_cleaning2
SET AI_Tool = 'Claude'
WHERE AI_Tool = 'claude';

SELECT
    AI_Tool,
    AI_Purpose,
    COUNT(*) AS user_count
FROM ai_usage_and_impact_cleaning2
GROUP BY AI_Tool, AI_Purpose
ORDER BY AI_Tool, user_count DESC;

-- 1. Compare Students vs. Professionals
SELECT
    User_Type,
    COUNT(*) AS user_count,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY User_Type
ORDER BY user_count DESC;

-- 2. Breakdown by Profession
SELECT
    Profession,
    COUNT(*) AS user_count,
    ROUND(AVG(Age), 1) AS avg_age,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Profession
ORDER BY user_count DESC;

-- 1. Top AI Purpose for Students vs. Professionals
SELECT
    User_Type,
    AI_Purpose,
    COUNT(*) AS user_count
FROM ai_usage_and_impact_cleaning2
GROUP BY User_Type, AI_Purpose
ORDER BY User_Type, user_count DESC;

-- 2. Top AI Tool for Students vs. Professionals
SELECT
    User_Type,
    AI_Tool,
    COUNT(*) AS user_count
FROM ai_usage_and_impact_cleaning2
GROUP BY User_Type, AI_Tool
ORDER BY User_Type, user_count DESC;

-- 3. Country breakdown (user count and average income)
SELECT
    Country,
    COUNT(*) AS user_count,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Country
ORDER BY user_count DESC;

-- 1. Which AI tools do Students vs. Professionals prefer?
SELECT
    User_Type,
    AI_Tool,
    COUNT(*) AS user_count
FROM ai_usage_and_impact_cleaning2
GROUP BY User_Type, AI_Tool
ORDER BY User_Type, user_count DESC;

-- 2. Country breakdown (user count and average income)
SELECT
    Country,
    COUNT(*) AS user_count,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Country
ORDER BY user_count DESC;

-- 1. Country breakdown (user count and average income)
SELECT
    Country,
    COUNT(*) AS user_count,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Country
ORDER BY user_count DESC;

-- 2. Education Level breakdown
SELECT
    Education_Level,
    COUNT(*) AS user_count,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Education_Level
ORDER BY user_count DESC;

-- 3. Gender breakdown
SELECT
    Gender,
    COUNT(*) AS user_count,
    ROUND(AVG(Monthly_Income), 2) AS avg_income
FROM ai_usage_and_impact_cleaning2
GROUP BY Gender
ORDER BY user_count DESC;
