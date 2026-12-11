USE student_management;

INSERT INTO students (student_name, email, department, age) VALUES
('Arun', 'arun@gmail.com', 'AI&DS', 21),
('Kumar', 'kumar@gmail.com', 'CSE', 22),
('Priya', 'priya@gmail.com', 'IT', 20),
('Divya', 'divya@gmail.com', 'AI&DS', 21),
('Rahul', 'rahul@gmail.com', 'CSE', 22);

INSERT INTO courses (course_name, credits) VALUES
('SQL', 4),
('Java', 3),
('Python', 4),
('Web Development', 3);

INSERT INTO marks (student_id, course_id, marks_obtained) VALUES
(1, 1, 90),
(1, 2, 85),
(2, 1, 75),
(2, 3, 80),
(3, 2, 95),
(3, 4, 88),
(4, 1, 92),
(4, 3, 89),
(5, 2, 70);
