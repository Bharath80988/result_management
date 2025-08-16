-- View all student marks
SELECT s.name, sub.subject_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id;

-- Average marks per student
SELECT s.name, AVG(m.marks) AS avg_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Top student
SELECT s.name, AVG(m.marks) AS avg_score
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY avg_score DESC
LIMIT 1;

-- Students failed (marks < 40)
SELECT s.name, sub.subject_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id
WHERE m.marks < 40;
