CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_hod  VARCHAR(100)
);

CREATE TABLE students (
    student_id      SERIAL PRIMARY KEY,
    student_name    VARCHAR(100) NOT NULL,
    student_age     INT,
    student_gender  VARCHAR(10),
    student_emailid VARCHAR(150),
    student_phone   VARCHAR(15),
    department_id   INT REFERENCES departments(department_id)
);

CREATE TABLE teachers (
    teacher_id           SERIAL PRIMARY KEY,
    teacher_name         VARCHAR(100) NOT NULL,
    teacher_subject      VARCHAR(100),
    teacher_salary       NUMERIC(10,2),
    teacher_departmentid INT REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id       SERIAL PRIMARY KEY,
    course_name     VARCHAR(150) NOT NULL,
    course_duration VARCHAR(50),
    course_fee      NUMERIC(10,2)
);

CREATE TABLE enrollments (
    enrollment_id   SERIAL PRIMARY KEY,
    student_id      INT REFERENCES students(student_id),
    course_id       INT REFERENCES courses(course_id),
    enrollment_date DATE
);

CREATE TABLE attendance (
    attendance_id   SERIAL PRIMARY KEY,
    student_id      INT REFERENCES students(student_id),
    attendance_date DATE,
    status          VARCHAR(10) CHECK(status IN ('Present', 'Absent'))
);

CREATE TABLE marks (
    marks_id   SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    subject    VARCHAR(100),
    marks      NUMERIC(5,2)
);

INSERT INTO departments (department_name, department_hod) VALUES
('Computer Science', 'Dr. Sharma'),
('Electronics', 'Dr. Reddy'),
('Mechanical', 'Dr. Patel'),
('Civil', 'Dr. Rao'),
('DataScience', 'Dr. Iyer');

INSERT INTO students (student_name, student_age, student_gender, student_emailid, student_phone, department_id) VALUES
('Arjun Kumar', 21, 'Male', 'arjun@gmail.com', '9876543210', 1),
('Priya Sharma', 20, 'Female', 'priya@gmail.com', '9876543211', 1),
('Rahul Verma', 22, 'Male', 'rahul@gmail.com', '9876543212', 2),
('Sneha Reddy', 19, 'Female', 'sneha@gmail.com', '9876543213', 2),
('Vikram Singh', 23, 'Male', 'vikram@gmail.com', '9876543214', 3),
('Ananya Patel', 20, 'Female', 'ananya@gmail.com', '9876543215', 3),
('Rohit Gupta', 21, 'Male', 'rohit@gmail.com', '9876543216', 4),
('Deepika Nair', 22, 'Female', 'deepika@gmail.com', '9876543217', 4),
('Aditya Rao', 19, 'Male', 'aditya@gmail.com', '9876543218', 5),
('Kavya Iyer', 20, 'Female', 'kavya@gmail.com', '9876543219', 5),
('Suresh Babu', 24, 'Male', 'suresh@gmail.com', '9876543220', 1),
('Meena Krishnan', 21, 'Female', 'meena@gmail.com', '9876543221', 1),
('Karan Mehta', 20, 'Male', 'karan@gmail.com', '9876543222', 2),
('Pooja Desai', 22, 'Female', 'pooja@gmail.com', '9876543223', 2),
('Amit Joshi', 19, 'Male', 'amit@gmail.com', '9876543224', 3),
('Rani Pillai', 23, 'Female', 'rani@gmail.com', '9876543225', 3),
('Naveen Kumar', 21, 'Male', 'naveen@gmail.com', '9876543226', 4),
('Divya Menon', 20, 'Female', 'divya@gmail.com', '9876543227', 4),
('Sanjay Tiwari', 22, 'Male', 'sanjay@gmail.com', '9876543228', 5),
('Lakshmi Devi', 18, 'Female', 'lakshmi@gmail.com', '9876543229', 5);

INSERT INTO teachers (teacher_name, teacher_subject, teacher_salary, teacher_departmentid) VALUES
('Dr. Anand Rajan', 'DBMS', 65000, 1),
('Dr. Sunita Verma', 'Data Structures', 48000, 1),
('Dr. Mohan Rao', 'Circuit Theory', 55000, 2),
('Prof. Latha Nair', 'VLSI Design', 42000, 2),
('Dr. Ravi Kumar', 'Thermodynamics', 72000, 3),
('Prof. Geetha Pillai', 'Fluid Mechanics', 39000, 3),
('Dr. Arjun Nambiar', 'Structural Engineering', 58000, 4),
('Prof. Sita Devi', 'Surveying', 44000, 4),
('Dr. Prakash Iyer', 'Calculus', 61000, 5),
('Prof. Uma Krishnan', 'Statistics', 35000, 5);

INSERT INTO courses (course_name, course_duration, course_fee) VALUES
('Python Programming', '3 months', 15000),
('Web Development', '6 months', 25000),
('Machine Learning', '4 months', 35000),
('Digital Electronics', '3 months', 12000),
('AutoCAD', '2 months', 8000),
('MATLAB', '3 months', 18000),
('Data Science', '6 months', 40000),
('Cloud Computing', '4 months', 28000);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1,1,'2024-01-10'),(1,2,'2024-01-15'),(2,1,'2024-01-10'),
(3,4,'2024-01-12'),(4,4,'2024-01-12'),(5,5,'2024-01-14'),
(6,5,'2024-01-14'),(7,6,'2024-01-16'),(8,6,'2024-01-16'),
(9,3,'2024-01-18'),(10,3,'2024-01-18'),(11,7,'2024-01-20'),
(12,7,'2024-01-20'),(13,8,'2024-01-22'),(14,8,'2024-01-22'),
(15,2,'2024-01-24'),(16,2,'2024-01-24'),(17,1,'2024-01-26'),
(18,1,'2024-01-26'),(19,3,'2024-01-28'),(20,3,'2024-01-28'),
(2,7,'2024-02-01'),(3,2,'2024-02-03'),(4,8,'2024-02-05'),
(5,3,'2024-02-07'),(6,7,'2024-02-09'),(7,2,'2024-02-11'),
(8,8,'2024-02-13'),(9,1,'2024-02-15'),(10,4,'2024-02-17');

INSERT INTO attendance (student_id, attendance_date, status) VALUES
(1,'2024-03-01','Present'),(2,'2024-03-01','Present'),
(3,'2024-03-01','Absent'),(4,'2024-03-01','Present'),
(5,'2024-03-01','Absent'),(6,'2024-03-01','Present'),
(7,'2024-03-01','Present'),(8,'2024-03-01','Absent'),
(9,'2024-03-01','Present'),(10,'2024-03-01','Present'),
(1,'2024-03-02','Present'),(2,'2024-03-02','Absent'),
(3,'2024-03-02','Present'),(4,'2024-03-02','Present'),
(5,'2024-03-02','Present'),(6,'2024-03-02','Absent'),
(7,'2024-03-02','Present'),(8,'2024-03-02','Present'),
(9,'2024-03-02','Absent'),(10,'2024-03-02','Present'),
(11,'2024-03-03','Present'),(12,'2024-03-03','Present'),
(13,'2024-03-03','Absent'),(14,'2024-03-03','Present'),
(15,'2024-03-03','Present'),(16,'2024-03-03','Absent'),
(17,'2024-03-03','Present'),(18,'2024-03-03','Present'),
(19,'2024-03-03','Absent'),(20,'2024-03-03','Present'),
(1,'2024-03-04','Present'),(2,'2024-03-04','Present'),
(3,'2024-03-04','Present'),(4,'2024-03-04','Absent'),
(5,'2024-03-04','Present'),(6,'2024-03-04','Present'),
(7,'2024-03-04','Absent'),(8,'2024-03-04','Present'),
(9,'2024-03-04','Present'),(10,'2024-03-04','Present'),
(11,'2024-03-05','Absent'),(12,'2024-03-05','Present'),
(13,'2024-03-05','Present'),(14,'2024-03-05','Absent'),
(15,'2024-03-05','Present'),(16,'2024-03-05','Present'),
(17,'2024-03-05','Present'),(18,'2024-03-05','Absent'),
(19,'2024-03-05','Present'),(20,'2024-03-05','Present');

INSERT INTO marks (student_id, subject, marks) VALUES
(1,'DBMS',88),(1,'Python',92),(2,'DBMS',75),(2,'Python',68),
(3,'Circuits',82),(3,'Electronics',79),(4,'Circuits',55),(4,'Electronics',61),
(5,'Thermodynamics',90),(5,'Mechanics',85),(6,'Thermodynamics',45),(6,'Mechanics',58),
(7,'Structures',72),(7,'Surveying',66),(8,'Structures',88),(8,'Surveying',91),
(9,'Calculus',95),(9,'Statistics',87),(10,'Calculus',70),(10,'Statistics',73),
(11,'DBMS',83),(11,'Python',79),(12,'DBMS',62),(12,'Python',71),
(13,'Circuits',77),(13,'Electronics',84),(14,'Circuits',69),(14,'Electronics',74),
(15,'Thermodynamics',56),(15,'Mechanics',63),(16,'Thermodynamics',91),(16,'Mechanics',88),
(17,'Structures',78),(17,'Surveying',82),(18,'Structures',67),(18,'Surveying',59),
(19,'Calculus',93),(19,'Statistics',89),(20,'Calculus',48),(20,'Statistics',52),
(1,'Networks',85),(2,'Networks',71),(3,'Signals',66),(4,'Signals',80),
(5,'CAD',74),(6,'CAD',88),(7,'GIS',61),(8,'GIS',76),
(9,'Linear Algebra',82),(10,'Linear Algebra',58);

SELECT*FROM departments;
SELECT * FROM students;
SELECT * FROM teachers ;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM marks;
SELECT * FROM attendance;
SELECT student_name, student_emailid FROM students;
SELECT * FROM students WHERE student_age > 20;
SELECT * FROM students WHERE student_gender = 'Female';
SELECT * FROM students ORDER BY student_age DESC;
SELECT student_id, SUM(marks) AS total_marks
FROM marks
GROUP BY student_id
ORDER BY total_marks DESC
LIMIT 5;

SELECT * FROM students WHERE department_id = 1;
SELECT * FROM teachers WHERE teacher_salary > 50000;
SELECT * FROM courses WHERE course_fee BETWEEN 10000 AND 30000;
SELECT COUNT(*) AS total_students FROM students;
SELECT ROUND(AVG(teacher_salary), 2) AS avg_salary FROM teachers;
SELECT MAX(marks) AS highest_marks FROM marks;
SELECT MIN(course_fee) AS min_fee FROM courses;
SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id
ORDER BY student_count DESC;

SELECT subject, ROUND(AVG(marks), 2) AS avg_marks
FROM marks
GROUP BY subject
ORDER BY avg_marks DESC;

SELECT course_id, COUNT(*) AS enrolled_count
FROM enrollments
GROUP BY course_id
ORDER BY enrolled_count DESC;

SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id
HAVING COUNT(*) > 5;

UPDATE students
SET student_emailid = 'arjun.new@gmail.com'
WHERE student_id = 1;

SELECT student_id, student_name, student_emailid 
FROM students 
WHERE student_id = 1;

UPDATE teachers
SET teacher_salary = teacher_salary * 1.10;

SELECT teacher_name, teacher_subject, teacher_salary 
FROM teachers;

DELETE FROM students
WHERE student_id NOT IN (
    SELECT DISTINCT student_id FROM enrollments
)
AND student_id NOT IN (
    SELECT DISTINCT student_id FROM attendance
);

SELECT s.student_name, d.department_name
FROM students s
JOIN departments d ON s.department_id = d.department_id;



SELECT s.student_name, c.course_name, e.enrollment_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

SELECT s.student_name, m.subject, m.marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
ORDER BY m.marks DESC;


SELECT t.teacher_name, t.teacher_subject, d.department_name
FROM teachers t
JOIN departments d ON t.teacher_departmentid = d.department_id;



SELECT s.student_name, ROUND(AVG(m.marks),2) AS avg_score
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_name
HAVING AVG(m.marks) > (SELECT AVG(marks) FROM marks)
ORDER BY avg_score DESC;


SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments d
JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_name
ORDER BY student_count DESC
LIMIT 1;

SELECT s.student_name, COUNT(a.attendance_id) AS absent_days
FROM attendance a
JOIN students s ON a.student_id = s.student_id
WHERE a.status = 'Absent'
GROUP BY s.student_name
ORDER BY absent_days DESC;

SELECT c.course_name
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;
