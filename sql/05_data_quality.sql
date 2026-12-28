SELECT DISTINCT AI_Usage_Purpose,
    ROUND(PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY Final_Exam_Score)
        OVER (PARTITION BY AI_Usage_Purpose), 2) AS P25,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Final_Exam_Score)
        OVER (PARTITION BY AI_Usage_Purpose), 2) AS Median,
    ROUND(PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY Final_Exam_Score)
        OVER (PARTITION BY AI_Usage_Purpose), 2) AS P75
FROM dbo.student_study_habits_ai_impact WHERE Final_Exam_Score IS NOT NULL;
