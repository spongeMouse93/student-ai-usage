WITH Tiers AS (
    SELECT Student_ID, AI_Usage_Purpose, Previous_GPA, Final_Exam_Score,
           NTILE(10) OVER (ORDER BY Previous_GPA, Student_ID) AS GPA_Decile
    FROM dbo.student_study_habits_ai_impact
    WHERE Previous_GPA IS NOT NULL AND Final_Exam_Score IS NOT NULL
), Compared AS (
    SELECT *, 
  Final_Exam_Score - AVG(Final_Exam_Score) OVER (PARTITION BY GPA_Decile) AS Vs_Peers
    FROM Tiers
)
SELECT TOP (20) * FROM Compared ORDER BY Vs_Peers DESC;
