USE student_management;

-- 1. Display all students
SELECT * FROM students;

-- 2. Students in AI&DS
SELECT * FROM students WHERE department = 'AI&DS';

-- 3. Students older than 20
SELECT * FROM students WHERE age > 20;

-- 4. Student marks with course names (JOIN)
SELECT s.student_name, c.course_name, m.marks_obtained
FROM marks AS m
JOIN students AS s ON s.student_id = m.student_id
JOIN courses AS c ON c.course_id = m.course_id
ORDER BY s.student_name, c.course_name;

-- 5. Average marks per student
SELECT s.student_name, ROUND(AVG(m.marks_obtained), 2) AS average_marks
FROM students AS s
JOIN marks AS m ON m.student_id = s.student_id
GROUP BY s.student_id, s.student_name
ORDER BY average_marks DESC;

-- 6. Highest mark
SELECT MAX(marks_obtained) AS highest_marks FROM marks;

-- 7. Count students by department
SELECT department, COUNT(*) AS total_students
FROM students
GROUP BY department;

-- 8. Average marks per course
SELECT c.course_name, ROUND(AVG(m.marks_obtained), 2) AS average_marks
FROM courses AS c
JOIN marks AS m ON m.course_id = c.course_id
GROUP BY c.course_id, c.course_name;

-- 9. Top-performing student by average marks
SELECT s.student_name, ROUND(AVG(m.marks_obtained), 2) AS average_marks
FROM students AS s
JOIN marks AS m ON m.student_id = s.student_id
GROUP BY s.student_id, s.student_name
ORDER BY average_marks DESC
LIMIT 1;

-- 10. Students who scored at least 85 in any course
SELECT DISTINCT s.student_name
FROM students AS s
JOIN marks AS m ON m.student_id = s.student_id
WHERE m.marks_obtained >= 85;
