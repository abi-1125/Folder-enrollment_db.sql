CREATE DATABASE IF NOT EXISTS enrollment_db;
USE enrollment_db;

CREATE TABLE IF NOT EXISTS students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  dept VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100) NOT NULL,
  credits INT NOT NULL
);

CREATE TABLE IF NOT EXISTS enrollments (
  enroll_id INT AUTO_INCREMENT PRIMARY KEY,
  student_id INT,
  course_id INT,
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students (full_name, dept) VALUES ('Abi', 'Bioinformatics'), ('Priya', 'CS');
INSERT INTO courses (course_name, credits) VALUES ('SQL Basics', 3), ('Data Analysis with R', 4);
INSERT INTO enrollments (student_id, course_id) VALUES (1, 1), (1, 2), (2, 1);

SELECT s.full_name, c.course_name, c.credits
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
