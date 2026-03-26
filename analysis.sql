-- Student Mental Health Analysis
-- Objective: Analyze how length of stay impacts mental health indicators

SELECT 
    stay,
    COUNT(*) AS student_count,
    ROUND(AVG(todep), 2) AS avg_depression_score,
    ROUND(AVG(tosc), 2) AS avg_social_connectedness,
    ROUND(AVG(toas), 2) AS avg_acculturative_stress
FROM students
WHERE inter_dom = 'Inter'
GROUP BY stay
ORDER BY stay DESC;