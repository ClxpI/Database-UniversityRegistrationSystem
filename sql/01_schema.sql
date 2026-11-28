-- Author: Ismail Aslam
-- Tested copy of original/DDL.sql (schema part). Changes are labelled FIX.
-- Tested on SQLite 3.46 with foreign keys enforced.

-- Student table
CREATE TABLE Student (
  student_id INT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  date_of_birth DATE,
  admit_term VARCHAR(20),
  expected_graduation_term VARCHAR(20),
  status VARCHAR(10),
  academic_load VARCHAR(15),
  academic_level VARCHAR(2)
);

-- Address table
CREATE TABLE Address (
  address_id INT PRIMARY KEY,
  student_id INT,
  address_type VARCHAR(20) NOT NULL,
  street_address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  state VARCHAR(100) NOT NULL,
  country VARCHAR(100) NOT NULL,
  zip_code VARCHAR(20) NOT NULL,
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- Phone table
CREATE TABLE Phone (
  phone_id INT PRIMARY KEY,
  student_id INT,
  phone_type VARCHAR(20) NOT NULL,
  phone_number VARCHAR(20) NOT NULL,
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- Email table
CREATE TABLE Email (
  email_id INT PRIMARY KEY,
  student_id INT,
  email_type VARCHAR(20) NOT NULL,
  email_address VARCHAR(255) NOT NULL,
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
);

-- FIX 1: Department moved above Major and Minor, which reference it.
-- Department table
CREATE TABLE Department (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL
);

-- Major table
CREATE TABLE Major (
  major_id INT PRIMARY KEY,
  student_id INT,
  major_type VARCHAR(2) NOT NULL,
  department_id INT,
  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Minor table
CREATE TABLE Minor (
  minor_id INT PRIMARY KEY,
  student_id INT,
  department_id INT,
  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Course table
CREATE TABLE Course (
  course_id INT PRIMARY KEY,
  department_id INT,
  course_number VARCHAR(10),
  title VARCHAR(255),
  credits INT,
  FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- FIX 2: the original declared the junction table under the name Goal, with a
-- foreign key to itself. The seed data and the queries expect two tables: Goal
-- (goal_id, goal_name, course_id) and the junction Course_Goal(course_id, goal_id).
CREATE TABLE Goal (
  goal_id INT PRIMARY KEY,
  goal_name VARCHAR(100) NOT NULL,
  course_id INT,
  FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Course_Goal junction table
CREATE TABLE Course_Goal (
  course_id INT,
  goal_id INT,
  FOREIGN KEY (course_id) REFERENCES Course(course_id),
  FOREIGN KEY (goal_id) REFERENCES Goal(goal_id),
  PRIMARY KEY (course_id, goal_id)
);

-- Transcript table
CREATE TABLE Transcript (
  transcript_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  grade VARCHAR(2),
  goal_status VARCHAR(20),
  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
