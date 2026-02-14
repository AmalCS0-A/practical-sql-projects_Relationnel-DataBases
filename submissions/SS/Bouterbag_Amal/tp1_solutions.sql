-- ============================================
-- TP1 - University Database
-- ============================================

DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS professors;
DROP TABLE IF EXISTS departments;

USE university_db;

-- ============================================
-- TABLE: departments
-- ============================================
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    building VARCHAR(50),
    budget DECIMAL(12,2),
    department_head VARCHAR(100),
    creation_date DATE
);

-- ============================================
-- TABLE: professors
-- ============================================
CREATE TABLE professors (
    professor_id INT AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    department_id INT,
    hire_date DATE,
    salary DECIMAL(10,2),
    specialization VARCHAR(100),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================
-- TABLE: students
-- ============================================
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_number VARCHAR(20) UNIQUE NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    department_id INT,
    level VARCHAR(20),
    enrollment_date DATE,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================
-- TABLE: courses
-- ============================================
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(10) UNIQUE NOT NULL,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    credits INT NOT NULL,
    semester INT,
    department_id INT,
    professor_id INT,
    max_capacity INT DEFAULT 30,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (professor_id)
        REFERENCES professors(professor_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================
-- TABLE: enrollments
-- ============================================
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    academic_year VARCHAR(9) NOT NULL,
    status VARCHAR(20) DEFAULT 'In Progress',
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    UNIQUE (student_id, course_id, academic_year)
);

-- ============================================
-- TABLE: grades
-- ============================================
CREATE TABLE grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    evaluation_type VARCHAR(30),
    grade DECIMAL(5,2),
    coefficient DECIMAL(3,2) DEFAULT 1.00,
    evaluation_date DATE,
    comments TEXT,
    FOREIGN KEY (enrollment_id)
        REFERENCES enrollments(enrollment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================
-- INDEXES
-- ============================================
CREATE INDEX idx_student_department ON students(department_id);
CREATE INDEX idx_course_professor ON courses(professor_id);
CREATE INDEX idx_enrollment_student ON enrollments(student_id);
CREATE INDEX idx_enrollment_course ON enrollments(course_id);
CREATE INDEX idx_grades_enrollment ON grades(enrollment_id);

-- ============================================
-- INSERT TEST DATA
-- ============================================

INSERT INTO departments (department_name, building, budget, department_head, creation_date)
VALUES
('Computer Science', 'Building A', 500000, 'Dr. Alan Turing', '2000-09-01'),
('Mathematics', 'Building B', 350000, 'Dr. Ada Lovelace', '2001-09-01'),
('Physics', 'Building C', 400000, 'Dr. Albert Einstein', '2002-09-01'),
('Civil Engineering', 'Building D', 600000, 'Dr. Isambard Brunel', '2003-09-01');

INSERT INTO professors (last_name, first_name, email, phone, department_id, hire_date, salary, specialization)
VALUES
('Smith', 'John', 'john.smith@uni.edu', '1234567890', 1, '2010-08-15', 5000, 'Algorithms'),
('Doe', 'Jane', 'jane.doe@uni.edu', '1234567891', 1, '2012-09-01', 5200, 'Databases'),
('Brown', 'Mike', 'mike.brown@uni.edu', '1234567892', 1, '2015-01-20', 4800, 'AI'),
('White', 'Alice', 'alice.white@uni.edu', '1234567893', 2, '2011-03-10', 4500, 'Algebra'),
('Green', 'Bob', 'bob.green@uni.edu', '1234567894', 3, '2013-07-25', 4700, 'Quantum Mechanics'),
('Black', 'Eve', 'eve.black@uni.edu', '1234567895', 4, '2014-06-15', 5000, 'Structural Engineering');

INSERT INTO students (student_number, last_name, first_name, date_of_birth, email, phone, address, department_id, level)
VALUES
('S001', 'Martin', 'Luke', '2002-05-10', 'luke.martin@student.edu', '555001', '123 Main St', 1, 'L2'),
('S002', 'Taylor', 'Anna', '2001-11-12', 'anna.taylor@student.edu', '555002', '456 Oak St', 1, 'L3'),
('S003', 'Lee', 'Kevin', '2003-03-20', 'kevin.lee@student.edu', '555003', '789 Pine St', 2, 'L2'),
('S004', 'Walker', 'Sara', '2002-08-05', 'sara.walker@student.edu', '555004', '321 Maple St', 2, 'M1'),
('S005', 'Hall', 'Tom', '2001-12-22', 'tom.hall@student.edu', '555005', '654 Elm St', 3, 'L3'),
('S006', 'Allen', 'Lucy', '2003-01-30', 'lucy.allen@student.edu', '555006', '987 Cedar St', 3, 'M1'),
('S007', 'Young', 'Nick', '2002-07-15', 'nick.young@student.edu', '555007', '147 Spruce St', 4, 'L2'),
('S008', 'King', 'Emma', '2001-09-17', 'emma.king@student.edu', '555008', '258 Birch St', 4, 'L3');

INSERT INTO courses (course_code, course_name, description, credits, semester, department_id, professor_id, max_capacity)
VALUES
('CS101', 'Intro to CS', 'Basics of Computer Science', 5, 1, 1, 1, 30),
('CS201', 'Databases', 'Relational Database Design', 6, 2, 1, 2, 30),
('CS301', 'Artificial Intelligence', 'Intro to AI', 6, 2, 1, 3, 30),
('MATH101', 'Calculus I', 'Differential Calculus', 5, 1, 2, 4, 30),
('PHYS101', 'Mechanics', 'Classical Mechanics', 5, 1, 3, 5, 30),
('CE101', 'Statics', 'Engineering Statics', 5, 1, 4, 6, 30),
('CE201', 'Structural Design', 'Design Principles', 6, 2, 4, 6, 30);

INSERT INTO enrollments (student_id, course_id, academic_year, status)
VALUES
(1,1,'2024-2025','In Progress'),
(1,2,'2024-2025','In Progress'),
(2,1,'2024-2025','Passed'),
(2,3,'2024-2025','In Progress'),
(3,4,'2024-2025','In Progress'),
(4,4,'2024-2025','Passed'),
(4,5,'2024-2025','In Progress'),
(5,5,'2024-2025','In Progress'),
(6,5,'2024-2025','In Progress'),
(6,6,'2024-2025','In Progress'),
(7,6,'2024-2025','Passed'),
(7,7,'2024-2025','In Progress'),
(8,7,'2024-2025','In Progress'),
(8,3,'2024-2025','In Progress'),
(3,2,'2024-2025','In Progress');

INSERT INTO grades (enrollment_id, evaluation_type, grade, coefficient, evaluation_date, comments)
VALUES
(1,'Exam',15,1.0,'2025-01-15','Good'),
(1,'Assignment',16,0.5,'2025-01-20','Well done'),
(2,'Exam',12,1.0,'2025-01-16','Satisfactory'),
(3,'Project',18,1.0,'2025-01-18','Excellent'),
(4,'Lab',14,0.5,'2025-01-22','Good effort'),
(5,'Exam',11,1.0,'2025-01-25','Needs improvement'),
(6,'Exam',13,1.0,'2025-01-26','Satisfactory'),
(7,'Assignment',17,0.5,'2025-01-28','Very good'),
(8,'Project',16,1.0,'2025-01-30','Good work'),
(9,'Lab',12,0.5,'2025-02-01','Okay'),
(10,'Exam',14,1.0,'2025-02-03','Good'),
(11,'Exam',15,1.0,'2025-02-05','Well done');

-- ============================================
-- 30 QUERIES (Q1–Q30)
-- ============================================
-- Q1
SELECT last_name, first_name, email, level
FROM students;

-- Q2
SELECT p.last_name, p.first_name, p.email, p.specialization
FROM professors p
JOIN departments d ON p.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- Q3
SELECT course_code, course_name, credits
FROM courses
WHERE credits > 5;

-- Q4
SELECT student_number, last_name, first_name, email
FROM students
WHERE level = 'L3';

-- Q5
SELECT course_code, course_name, credits, semester
FROM courses
WHERE semester = 1;


-- Q6
SELECT c.course_code, c.course_name,
       CONCAT(p.last_name,' ',p.first_name) AS professor_name
FROM courses c
LEFT JOIN professors p ON c.professor_id = p.professor_id;

-- Q7
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       c.course_name, e.status
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Q8
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       d.department_name, s.level
FROM students s
LEFT JOIN departments d ON s.department_id = d.department_id;

-- Q9
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       c.course_name, g.evaluation_type, g.grade
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Q10
SELECT CONCAT(p.last_name,' ',p.first_name) AS professor_name,
       COUNT(c.course_id) AS number_of_courses
FROM professors p
LEFT JOIN courses c ON p.professor_id = c.professor_id
GROUP BY p.professor_id;

-- Q11
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       SUM(g.grade * g.coefficient) / SUM(g.coefficient) AS weighted_average
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id;

-- Q12
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_id;

-- Q13
SELECT SUM(budget) AS total_budget
FROM departments;

-- Q14
SELECT d.department_name, COUNT(c.course_id) AS course_count
FROM departments d
LEFT JOIN courses c ON d.department_id = c.department_id
GROUP BY d.department_id;

-- Q15
SELECT d.department_name, AVG(p.salary) AS average_salary
FROM departments d
LEFT JOIN professors p ON d.department_id = p.department_id
GROUP BY d.department_id;

-- Q16
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       SUM(g.grade * g.coefficient) / SUM(g.coefficient) AS weighted_average
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id
ORDER BY weighted_average DESC
LIMIT 3;

-- Q17
SELECT c.course_code, c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

-- Q18
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id
HAVING SUM(CASE WHEN e.status != 'Passed' THEN 1 ELSE 0 END) = 0;

-- Q19
SELECT CONCAT(p.last_name,' ',p.first_name) AS professor_name,
       COUNT(c.course_id) AS courses_taught
FROM professors p
JOIN courses c ON p.professor_id = c.professor_id
GROUP BY p.professor_id
HAVING COUNT(c.course_id) > 2;

-- Q20
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       COUNT(e.course_id) AS enrolled_courses_count
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING COUNT(e.course_id) > 2;


-- Q21
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name,
       SUM(g.grade * g.coefficient) / SUM(g.coefficient) AS student_avg
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
GROUP BY s.student_id
HAVING student_avg >
(
    SELECT AVG(g2.grade)
    FROM grades g2
);

-- Q22
SELECT course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id
HAVING COUNT(e.enrollment_id) >
(
    SELECT AVG(course_count)
    FROM (
        SELECT COUNT(enrollment_id) AS course_count
        FROM enrollments
        GROUP BY course_id
    ) AS sub
);

-- Q23
SELECT CONCAT(p.last_name,' ',p.first_name) AS professor_name,
       d.department_name, d.budget
FROM professors p
JOIN departments d ON p.department_id = d.department_id
WHERE d.budget = (SELECT MAX(budget) FROM departments);

-- Q24
SELECT CONCAT(s.last_name,' ',s.first_name) AS student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN grades g ON e.enrollment_id = g.enrollment_id
WHERE g.grade_id IS NULL;

-- Q25
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
LEFT JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_id
HAVING COUNT(s.student_id) >
(
    SELECT AVG(count_students)
    FROM (
        SELECT COUNT(student_id) AS count_students
        FROM students
        GROUP BY department_id
    ) AS sub
);


-- Q26
SELECT c.course_name,
       COUNT(g.grade_id) AS total_grades,
       SUM(CASE WHEN g.grade >= 10 THEN 1 ELSE 0 END) AS passed_grades,
       ROUND(SUM(CASE WHEN g.grade >= 10 THEN 1 ELSE 0 END) / COUNT(g.grade_id) * 100, 2) AS pass_rate_percentage
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_id;

-- Q27
SELECT RANK() OVER (
       ORDER BY SUM(g.grade * g.coefficient) / SUM(g.coefficient) DESC
) AS rank_position,
       CONCAT(s.last_name,' ',s.first_name) AS student_name,
       SUM(g.grade * g.coefficient) / SUM(g.coefficient) AS weighted_average
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id;

-- Q28
SELECT c.course_name, g.evaluation_type, g.grade, g.coefficient,
       g.grade * g.coefficient AS weighted_grade
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.student_id = 1;

-- Q29
SELECT CONCAT(p.last_name,' ',p.first_name) AS professor_name,
       SUM(c.credits) AS total_credits
FROM professors p
JOIN courses c ON p.professor_id = c.professor_id
GROUP BY p.professor_id;

-- Q30
SELECT c.course_name,
       COUNT(e.enrollment_id) AS current_enrollments,
       c.max_capacity,
       ROUND(COUNT(e.enrollment_id)/c.max_capacity*100,2) AS percentage_full
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id
HAVING percentage_full > 80;


