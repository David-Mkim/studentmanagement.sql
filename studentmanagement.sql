
-- Student Management System SQL Script
-- This script creates tables for managing students, courses, instructors, and enrollments

-- Drop tables if they exist (for re-runs)
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;

-- Table: Students
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    date_of_birth DATE
);

-- Table: Instructors
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);

-- Table: Courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_code VARCHAR(10) UNIQUE,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- Table: Enrollments (Many-to-Many relationship between Students and Courses)
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Sample Data for Students
INSERT INTO students (student_id, first_name, last_name, email, date_of_birth)
VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '2000-05-15'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '1999-08-21');

-- Sample Data for Instructors
INSERT INTO instructors (instructor_id, full_name, email, hire_date)
VALUES
(1, 'Dr. Albert Newton', 'albert.newton@example.com', '2015-09-01'),
(2, 'Prof. Grace Hopper', 'grace.hopper@example.com', '2017-03-12');

-- Sample Data for Courses
INSERT INTO courses (course_id, course_name, course_code, instructor_id)
VALUES
(101, 'Database Systems', 'DBS101', 1),
(102, 'Computer Networks', 'CN102', 2);

-- Sample Data for Enrollments
INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date)
VALUES
(1, 1, 101, '2024-01-20'),
(2, 2, 101, '2024-01-21'),
(3, 1, 102, '2024-02-01');

