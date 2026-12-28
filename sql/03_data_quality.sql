SELECT
    CASE WHEN GROUPING(AI_Usage_Purpose) = 1 THEN 'All students' ELSE AI_Usage_Purpose END AS Purpose,
    COUNT(*) AS Students,
    CAST(AVG(Final_Exam_Score) AS DECIMAL(5,1)) AS Avg_Score,
    CAST(100.0 * SUM(CASE WHEN Final_Exam_Score < 60 THEN 1 ELSE 0 END)
         / NULLIF(COUNT(Final_Exam_Score), 0) AS DECIMAL(5,1)) AS Pct_Below_60
FROM dbo.student_study_habits_ai_impact GROUP BY ROLLUP (AI_Usage_Purpose);
