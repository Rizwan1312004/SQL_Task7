CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name TEXT,
    major TEXT,
    year_of_study INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name TEXT,
    credits INT,
    professor_id INT
);

CREATE TABLE Professors (
    professor_id INT PRIMARY KEY,
    professor_name TEXT,
    department TEXT
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    enrollment_id INT,
    grade TEXT
);

INSERT INTO Students VALUES
(1, 'Alice Johnson', 'Computer Science', 3),
(2, 'Bob Smith', 'Electrical Engineering', 2),
(3, 'Charlie Brown', 'Mechanical Engineering', 4),
(4, 'Diana Prince', 'Computer Science', 1),
(5, 'Ethan Hunt', 'Civil Engineering', 3);

INSERT INTO Professors VALUES
(101, 'Dr. Alan Turing', 'Computer Science'),
(102, 'Dr. Nikola Tesla', 'Electrical Engineering'),
(103, 'Dr. James Watt', 'Mechanical Engineering'),
(104, 'Dr. Emily Roebling', 'Civil Engineering');

INSERT INTO Courses VALUES
(201, 'Data Structures', 4, 101),
(202, 'Algorithms', 4, 101),
(203, 'Circuit Analysis', 3, 102),
(204, 'Thermodynamics', 3, 103),
(205, 'Structural Engineering', 3, 104);

INSERT INTO Enrollments VALUES
(301, 1, 201),
(302, 1, 202),
(303, 2, 203),
(304, 3, 204),
(305, 4, 201),
(306, 4, 202),
(307, 5, 205),
(308, 1, 203),
(309, 2, 202);


INSERT INTO Grades VALUES
(401, 301, 'A'),
(402, 302, 'B'),
(403, 303, 'C'),
(404, 304, 'A'),
(405, 305, 'A'),
(406, 306, 'B'),
(407, 307, 'B'),
(408, 308, 'A'),
(409, 309, 'B');

CREATE VIEW StudentPerformance AS
SELECT 
    s.student_id,
    s.name AS student_name,
    s.major,
    p.professor_name,
    c.course_name,
    c.credits,
    g.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Professors p ON c.professor_id = p.professor_id
JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE g.grade IN ('A', 'B');

CREATE VIEW TopStudentsByCredits AS
SELECT 
    s.student_id,
    s.name AS student_name,
    SUM(c.credits) AS total_credits
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.name
HAVING SUM(c.credits) >= 15;

CREATE VIEW StudentDirectoryPublic AS
SELECT 
    student_id,
    name,
    major,
    year_of_study
FROM Students;


-- All students with grade A or B
SELECT * FROM StudentPerformance;

-- Top students with 15+ credits
SELECT * FROM TopStudentsByCredits;

-- Public directory for 3rd-year students
SELECT * FROM StudentDirectoryPublic WHERE year_of_study = 3;
