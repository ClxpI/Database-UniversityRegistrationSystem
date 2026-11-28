-- Author: Ismail Aslam
-- Tested copy of original/DDL.sql (sample data part). Changes are labelled FIX.

-- Insert data into the Student table
INSERT INTO Student (student_id, name, date_of_birth, admit_term, expected_graduation_term, status, academic_load, academic_level)
SELECT
  1, 'Alex Morgan', '2002-07-24', 'September 2022', 'May 2025', 'Active', 'Full-time', 'JR'
UNION ALL SELECT
  2, 'Sam Rivera', '2003-08-13', 'September 2022', 'May 2026', 'Active', 'Full-time', 'SO'
UNION ALL SELECT
  3, 'Jordan Lee', '2004-01-02', 'September 2023', 'May 2026', 'Inactive', 'Full-time', 'SO'
UNION ALL SELECT
  4, 'Taylor Quinn', '2003-10-22', 'September 2023', 'May 2027', 'Inactive', 'Part-time', 'FY' 
UNION ALL SELECT
  5, 'Casey Brooks', '2002-03-16', 'September 2023', 'May 2026', 'Inactive', 'Full-time', 'SR'
;

-- Insert data into the Address table
INSERT INTO Address (address_id, student_id, address_type, street_address, city, state, country, zip_code)
SELECT
  1, 1, 'Campus', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  2, 1, 'Home', '110 Ekis De', 'Birmingham', 'West Midlands', 'Birmingham', 'B190AH'
UNION ALL SELECT
  3, 1, 'Preferred', '32 Baca Lexera', 'Birmingham', 'West Midlands', 'Birmingham', 'B230DA'
UNION ALL SELECT
  4, 2, 'Campus', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  5, 2, 'Home', '43 Baca Lexera', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  6, 2, 'Preferred', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  7, 3, 'Campus', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  8, 3, 'Home', '12 Marra Ana', 'Birmingham', 'West Midlands', 'Birmingham', 'B458HR'
UNION ALL SELECT
  9, 3, 'Preferred', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  10, 4, 'Campus', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  11, 4, 'Home', '76 Xupa Nepes', 'Birmingham', 'West Midlands', 'Birmingham', 'B102SA'
UNION ALL SELECT
  12, 4, 'Preferred', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  13, 5, 'Campus', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
UNION ALL SELECT
  14, 5, 'Home', '230 Sucla Nalg', 'Birmingham', 'West Midlands', 'Birmingham', 'B562FA'
UNION ALL SELECT
  15, 5, 'Preferred', '51 HWS Avenue', 'Birmingham', 'West Midlands', 'Birmingham', 'B321EU'
;

-- Insert data into the Phone table
INSERT INTO Phone (phone_id, student_id, phone_type, phone_number)
SELECT
  1, 1, 'Campus', '0121-6534-2345'
UNION ALL SELECT
  2, 1, 'Cell', '07000000001'
UNION ALL SELECT
  3, 1, 'Home', '0121-2324-9867'
UNION ALL SELECT
  4, 2, 'Campus', '0121-6534-2345'
UNION ALL SELECT
  5, 2, 'Cell', '07000000002'
UNION ALL SELECT
  6, 2, 'Home', '0121-9247-5347'
UNION ALL SELECT
  7, 3, 'Campus', '0121-6534-2345'
UNION ALL SELECT
  8, 3, 'Cell', '07000000003'
UNION ALL SELECT
  9, 3, 'Home', '0121-9214-1362'
UNION ALL SELECT
  10, 4, 'Campus', '0121-6534-2345'
UNION ALL SELECT
  11, 4, 'Cell', '07000000004'
UNION ALL SELECT
  12, 4, 'Home', '0121-9002-5397'
UNION ALL SELECT
  13, 5, 'Campus', '0121-6534-2345'
UNION ALL SELECT
  14, 5, 'Cell', '07000000005'
UNION ALL SELECT
  15, 5, 'Home', '0121-6574-0192'
;

-- Insert data into the Email table
INSERT INTO Email (email_id, student_id, email_type, email_address)
SELECT
  1, 1, 'HWS', '  alex.morgan@example.ac.uk'
UNION ALL SELECT
  2, 1, 'Other', 'alex.morgan@example.com'
UNION ALL SELECT
  3, 1, 'Preferred', 'alex.morgan@example.com'
UNION ALL SELECT
  4, 2, 'HWS', '  sam.rivera@example.ac.uk'
UNION ALL SELECT
  5, 2, 'Other', 'sam.rivera@example.com'
UNION ALL SELECT
  6, 2, 'Preferred', 'sam.rivera@example.com'
UNION ALL SELECT
  7, 3, 'HWS', '  jordan.lee@example.ac.uk'
UNION ALL SELECT
  8, 3, 'Other', 'jordan.lee@example.com'
UNION ALL SELECT
  9, 3, 'Preferred', 'jordan.lee@example.com'
UNION ALL SELECT
  10, 4, 'HWS', '  taylor.quinn@example.ac.uk'
UNION ALL SELECT
  11, 4, 'Other', 'taylor.quinn@example.com'
UNION ALL SELECT
  12, 4, 'Preferred', 'taylor.quinn@example.ac.uk'
UNION ALL SELECT
  13, 5, 'HWS', '  casey.brooks@example.ac.uk'
UNION ALL SELECT
  14, 5, 'Other', 'casey.brooks@example.com'
UNION ALL SELECT
  15, 5, 'Preferred', 'casey.brooks@example.ac.uk'
;
-- FIX 1: Department rows are inserted before the Major and Minor rows that point at them.
-- Insert data into the Department table
INSERT INTO Department (department_id, department_name)
SELECT
  1, 'Department of Biology'
UNION ALL SELECT
  2, 'Department of Computer Science'
UNION ALL SELECT
  3, 'Department of Psicology'
UNION ALL SELECT
  4, 'Department of History'
UNION ALL SELECT
  5, 'Department of Law'
;
-- Insert data into the Major table
INSERT INTO Major (major_id, student_id, major_type, department_id)
SELECT
  1, 1, 'BS', 1
UNION ALL SELECT
  2, 1, 'BS', 1
UNION ALL SELECT
  3, 2, 'BS', 2
UNION ALL SELECT
  4, 3, 'BS', 2
UNION ALL SELECT
  5, 3, 'BS', 1
UNION ALL SELECT
  6, 4, 'BS', 2
UNION ALL SELECT
  7, 4, 'BS', 3
UNION ALL SELECT
  8, 5, 'BA', 4
UNION ALL SELECT
  9, 5, 'BA', 5
;
-- Insert data into the Minor table
INSERT INTO Minor (minor_id, student_id, department_id)
SELECT
  1, 2, 3
UNION ALL SELECT
  2, 2, 5
;
-- Insert data into the Course table
INSERT INTO Course (course_id, department_id, course_number, title, credits)
SELECT
  1, 1, 'BIO101', 'Introduction to Biology', 20
UNION ALL SELECT
  2, 2, 'CS201', 'Introduction to Computer Science', 20
UNION ALL SELECT
  3, 3, 'PS301', 'Introduction to Psicology', 20
UNION ALL SELECT
  4, 4, 'HS401', 'Introduction to History', 20
UNION ALL SELECT
  5, 5, 'LW501', 'Introduction to Law', 20
;
-- Insert data into the Goal table
INSERT INTO Goal (goal_id, goal_name, course_id)
SELECT
  1, 'Quantitative Reasoning', 1
UNION ALL SELECT
  2, 'Critical Thinking', 1
UNION ALL SELECT
  3, 'Quantitative Reasoning', 2
UNION ALL SELECT
  4, 'Critical Thinking', 2
UNION ALL SELECT
  5, 'Quantitative Reasoning', 3
UNION ALL SELECT
  6, 'Critical Thinking', 3
UNION ALL SELECT
  7, 'Quantitative Reasoning', 4
UNION ALL SELECT
  8, 'Critical Thinking', 4
UNION ALL SELECT
  9, 'Quantitative Reasoning', 5
UNION ALL SELECT
  10, 'Critical Thinking', 5
;
-- Insert data into the Transcript table
INSERT INTO Transcript (transcript_id, student_id, course_id, grade, goal_status)
SELECT
  1, 1, 1, 'A', 'Satisfied'
UNION ALL SELECT
  2, 2, 2, 'B', 'Partially Satisfied'
UNION ALL SELECT
  3, 3, 2, 'A', 'Satisfied'
UNION ALL SELECT
  8, 3, 1, 'A', 'Satisfied' -- FIX 3: transcript_id was 1, which duplicated the first row
UNION ALL SELECT
  4, 4, 2, 'A', 'Satisfied'
UNION ALL SELECT
  5, 4, 3, 'B', 'Partially Satisfied'
UNION ALL SELECT
  6, 5, 4, 'B', 'Partially Satisfied'
UNION ALL SELECT
  7, 5, 5, 'A', 'Satisfied'
;

-- FIX 2: fill the junction table from the course_id stored on each goal row.
INSERT INTO Course_Goal (course_id, goal_id)
SELECT course_id, goal_id FROM Goal;
