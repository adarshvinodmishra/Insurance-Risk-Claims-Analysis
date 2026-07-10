-- =====================================================================
-- analysis_queries.sql
-- Project : Insurance Risk & Claims Analysis
-- Table   : policies (loaded from cleaned_data.csv)
-- =====================================================================

-- 1. Total policies, average claim amount, total claim amount (KPI cards)
SELECT
    COUNT(*)                              AS Total_Policies,
    ROUND(AVG("Claim Amount"), 2)         AS Avg_Claim_Amount,
    ROUND(SUM("Claim Amount") / 1e6, 1)   AS Total_Claim_Amount_Millions,
    ROUND(AVG("Claim Freq"), 2)           AS Avg_Claim_Frequency
FROM policies;

-- 2. Policy count by Gender
SELECT Gender, COUNT(*) AS Policy_Count
FROM policies
GROUP BY Gender;

-- 3. Policy count by Car Use (Private vs Commercial)
SELECT "Car Use", COUNT(*) AS Policy_Count
FROM policies
GROUP BY "Car Use"
ORDER BY Policy_Count DESC;

-- 4. Top 10 Car Makes by policy count
SELECT "Car Make", COUNT(*) AS Policy_Count
FROM policies
GROUP BY "Car Make"
ORDER BY Policy_Count DESC
LIMIT 10;

-- 5. Policies and claim amount by Coverage Zone
SELECT
    "Coverage Zone",
    COUNT(*) AS Policy_Count,
    ROUND(SUM("Claim Amount") / 1e6, 2) AS Total_Claim_Millions
FROM policies
GROUP BY "Coverage Zone"
ORDER BY Policy_Count DESC;

-- 6. Policy count by Age Group (high-risk age segment identification)
SELECT Age_Group, COUNT(*) AS Policy_Count
FROM policies
GROUP BY Age_Group
ORDER BY Age_Group;

-- 7. Claim amount by Education and Marital Status (pivot-style)
SELECT
    Education,
    "Marital Status",
    ROUND(SUM("Claim Amount") / 1e6, 2) AS Total_Claim_Millions
FROM policies
GROUP BY Education, "Marital Status"
ORDER BY Education, "Marital Status";

-- 8. High-risk customer segments: policies with kids driving > 0 and high claim freq
SELECT
    "Kids Driving",
    COUNT(*) AS Policy_Count,
    ROUND(AVG("Claim Freq"), 2) AS Avg_Claim_Freq
FROM policies
GROUP BY "Kids Driving"
ORDER BY "Kids Driving";

-- 9. Average claim amount by household income band
SELECT
    CASE
        WHEN "Household Income" < 50000  THEN 'Low (<50K)'
        WHEN "Household Income" < 100000 THEN 'Mid (50K-100K)'
        ELSE 'High (100K+)'
    END AS Income_Band,
    ROUND(AVG("Claim Amount"), 2) AS Avg_Claim_Amount,
    COUNT(*) AS Policy_Count
FROM policies
GROUP BY Income_Band;

-- 10. Parent vs Non-Parent - claim frequency and average claim amount
SELECT
    Parent,
    ROUND(AVG("Claim Freq"), 2) AS Avg_Claim_Freq,
    ROUND(AVG("Claim Amount"), 2) AS Avg_Claim_Amount
FROM policies
GROUP BY Parent;

-- 11. Policy count and avg claim by vehicle age decade (older cars vs newer cars risk)
SELECT
    (("Car Year" / 10) * 10) AS Decade,
    COUNT(*) AS Policy_Count,
    ROUND(AVG("Claim Amount"), 2) AS Avg_Claim_Amount
FROM policies
GROUP BY Decade
ORDER BY Decade;

-- 12. Top 5 riskiest Car Makes by a simple risk score (avg freq x avg claim amount)
SELECT
    "Car Make",
    ROUND(AVG("Claim Freq") * AVG("Claim Amount"), 0) AS Risk_Score
FROM policies
GROUP BY "Car Make"
ORDER BY Risk_Score DESC
LIMIT 5;
