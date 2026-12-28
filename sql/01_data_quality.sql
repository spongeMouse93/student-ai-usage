WITH Banded AS (
    SELECT *,
        CASE WHEN Study_Hours_Per_Day < 3 THEN '1: Under 3'
             WHEN Study_Hours_Per_Day < 6 THEN '2: 3 to under 6'
             ELSE '3: 6+' END AS Study_Band
    FROM dbo.student_study_habits_ai_impact
    WHERE Study_Hours_Per_Day IS NOT NULL
)
SELECT Study_Band, AI_Usage_Purpose,
       COUNT(*) AS Students,
       CAST(AVG(Final_Exam_Score) AS DECIMAL(5,1)) AS Avg_Score
FROM Banded
GROUP BY Study_Band, AI_Usage_Purpose
ORDER BY Study_Band, Avg_Score DESC;
