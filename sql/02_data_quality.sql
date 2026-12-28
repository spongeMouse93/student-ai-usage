WITH Ranked AS (
    SELECT Student_ID, AI_Usage_Purpose, Final_Exam_Score,
        ROW_NUMBER() OVER (
            PARTITION BY AI_Usage_Purpose
            ORDER BY Final_Exam_Score, Student_ID DESC) AS Score_Rank
    FROM dbo.student_study_habits_ai_impact WHERE Final_Exam_Score IS NOT NULL
)
SELECT * FROM Ranked WHERE Score_Rank <= 5 ORDER BY AI_Usage_Purpose, Score_Rank;
