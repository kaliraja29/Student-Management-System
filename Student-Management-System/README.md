# Student Management System using MySQL

A beginner-friendly SQL project for managing student details, courses, and marks.

## Features
- Store student information
- Store course details
- Record student marks
- View marks with student and course names
- Calculate student and course averages
- Find the highest mark and top-performing student
- Generate department-wise student counts

## Technology
- MySQL 8+
- MySQL Workbench (recommended)

## Project files
- `database.sql` — creates the database and relational tables
- `insert_data.sql` — inserts sample records
- `queries.sql` — contains 10 practice/reporting queries
- `output/sample-results.md` — example results based on the sample data

## Run the project
1. Open MySQL Workbench and connect to your MySQL server.
2. Open and execute `database.sql`.
3. Open and execute `insert_data.sql`.
4. Open and execute `queries.sql`.
5. Run individual queries and inspect the Result Grid.

Run the files in the order shown above. `database.sql` drops and recreates the three project tables, so rerunning it resets the sample database.

## Database design
- One student can have many mark records.
- One course can have many mark records.
- `marks.student_id` references `students.student_id`.
- `marks.course_id` references `courses.course_id`.

## SQL concepts demonstrated
CREATE DATABASE, CREATE TABLE, INSERT, SELECT, WHERE, JOIN, GROUP BY, ORDER BY, aggregate functions, primary keys, foreign keys, and constraints.

## Author
Kaliraja V
