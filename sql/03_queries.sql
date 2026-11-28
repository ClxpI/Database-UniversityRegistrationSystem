-- Author: Ismail Aslam
-- Queries from original/DDL.sql, unchanged. Run after 01_schema.sql and 02_seed_data.sql.

SELECT * FROM Address WHERE student_id = 1;

SELECT * FROM Phone WHERE student_id = 4;

SELECT * FROM Email WHERE student_id = 5;

SELECT * FROM Major WHERE student_id = 3;

SELECT * FROM Department WHERE department_id IN (SELECT department_id FROM Major WHERE student_id = 2);

SELECT * FROM Course WHERE course_id IN (SELECT course_id FROM Transcript WHERE student_id = 4);

SELECT * FROM Transcript WHERE student_id = 1;

SELECT Goal.goal_name, Transcript.goal_status 
FROM Goal 
JOIN Course_Goal ON Goal.goal_id = Course_Goal.goal_id 
JOIN Transcript ON Course_Goal.course_id = Transcript.course_id 
WHERE Transcript.student_id = 2;

SELECT SUM(credits) AS total_credits 
FROM Course 
WHERE course_id IN (SELECT course_id FROM Transcript WHERE student_id = 5);

SELECT Course.* 
FROM Course 
JOIN Course_Goal ON Course.course_id = Course_Goal.course_id 
JOIN Goal ON Course_Goal.goal_id = Goal.goal_id 
WHERE Goal.goal_name = 'Quantitative Reasoning';

SELECT Student.* 
FROM Student 
WHERE student_id IN (
  SELECT student_id 
  FROM Transcript 
  GROUP BY student_id 
  HAVING COUNT(DISTINCT goal_status) = (
    SELECT COUNT(DISTINCT goal_id) FROM Goal
  )
);

SELECT Student.* 
FROM Student 
WHERE student_id NOT IN (
  SELECT student_id 
  FROM Transcript 
  WHERE goal_status = 'Satisfied'
);

SELECT * FROM Student WHERE academic_level = 'SR';

SELECT Course.*
FROM Course
JOIN Course_Goal ON Course.course_id = Course_Goal.course_id
WHERE Course.course_id IN (
  SELECT Course.course_id
  FROM Course
  JOIN Course_Goal ON Course.course_id = Course_Goal.course_id
  JOIN Goal ON Course_Goal.goal_id = Goal.goal_id
  WHERE Goal.goal_name IN ('Quantitative Reasoning', 'Critical Thinking')
  GROUP BY Course.course_id
  HAVING COUNT(DISTINCT Goal.goal_name) = 2
);

SELECT Student.*
FROM Student
WHERE Student.student_id IN (
  SELECT Transcript.student_id
  FROM Transcript
  JOIN Course ON Transcript.course_id = Course.course_id
  JOIN Department ON Course.department_id = Department.department_id
  WHERE Department.department_name = 'Department of Biology'
);

SELECT Student.*
FROM Student
WHERE Student.student_id NOT IN (
  SELECT Transcript.student_id
  FROM Transcript
  JOIN Course ON Transcript.course_id = Course.course_id
  JOIN Department ON Course.department_id = Department.department_id
  WHERE Department.department_name = 'Department of Biology'
);

UPDATE Student
SET name = 'Jordan Lee',
    date_of_birth = '2002-03-20',
    admit_term = 'September 2020',
    expected_graduation_term = 'May 2024',
    status = 'Active',
    academic_load = 'Full-time',
    academic_level = 'SR'
WHERE student_id = 3;

UPDATE Email
SET email_address = 'alex.morgan@example.ac.uk'
WHERE student_id = 1 AND email_type = 'Preffered';
