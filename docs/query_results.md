# Query results

Output of `python3 scripts/run_sqlite.py --markdown`, run on SQLite 3.46.1 with foreign keys enforced. After loading, the tables held Address 15, Course 5, Course_Goal 10, Department 5, Email 15, Goal 10, Major 9, Minor 2, Phone 15, Student 5, Transcript 8 rows, and `PRAGMA foreign_key_check` reported 0 violations.

Queries are numbered in the order they appear in `sql/03_queries.sql`. The labels are the comments written for them in the project report.

#### 1. Select address of a student

| address_id | student_id | address_type | street_address | city | state | country | zip_code |
|---|---|---|---|---|---|---|---|
| 1 | 1 | Campus | 51 HWS Avenue | Birmingham | West Midlands | Birmingham | B321EU |
| 2 | 1 | Home | 110 Ekis De | Birmingham | West Midlands | Birmingham | B190AH |
| 3 | 1 | Preferred | 32 Baca Lexera | Birmingham | West Midlands | Birmingham | B230DA |

3 row(s)

#### 2. Select phone of a student

| phone_id | student_id | phone_type | phone_number |
|---|---|---|---|
| 10 | 4 | Campus | 0121-6534-2345 |
| 11 | 4 | Cell | 07000000004 |
| 12 | 4 | Home | 0121-9002-5397 |

3 row(s)

#### 3. Select email of a student

| email_id | student_id | email_type | email_address |
|---|---|---|---|
| 13 | 5 | HWS |   casey.brooks@example.ac.uk |
| 14 | 5 | Other | casey.brooks@example.com |
| 15 | 5 | Preferred | casey.brooks@example.ac.uk |

3 row(s)

#### 4. Select major of a student

| major_id | student_id | major_type | department_id |
|---|---|---|---|
| 4 | 3 | BS | 2 |
| 5 | 3 | BS | 1 |

2 row(s)

#### 5. Select department of a major

| department_id | department_name |
|---|---|
| 2 | Department of Computer Science |

1 row(s)

#### 6. Select courses of a student

| course_id | department_id | course_number | title | credits |
|---|---|---|---|---|
| 2 | 2 | CS201 | Introduction to Computer Science | 20 |
| 3 | 3 | PS301 | Introduction to Psicology | 20 |

2 row(s)

#### 7. Select transcript of a student

| transcript_id | student_id | course_id | grade | goal_status |
|---|---|---|---|---|
| 1 | 1 | 1 | A | Satisfied |

1 row(s)

#### 8. Select goals of a student

| goal_name | goal_status |
|---|---|
| Quantitative Reasoning | Partially Satisfied |
| Critical Thinking | Partially Satisfied |

2 row(s)

#### 9. Get credits accumulated by a student

| total_credits |
|---|
| 40 |

1 row(s)

#### 10. Select courses that satisfy all goals

| course_id | department_id | course_number | title | credits |
|---|---|---|---|---|
| 1 | 1 | BIO101 | Introduction to Biology | 20 |
| 2 | 2 | CS201 | Introduction to Computer Science | 20 |
| 3 | 3 | PS301 | Introduction to Psicology | 20 |
| 4 | 4 | HS401 | Introduction to History | 20 |
| 5 | 5 | LW501 | Introduction to Law | 20 |

5 row(s)

#### 11. Select all students that have satisfied all goals

(no rows)

0 row(s)

#### 12. Select all students who did not satisfy any goal

| student_id | name | date_of_birth | admit_term | expected_graduation_term | status | academic_load | academic_level |
|---|---|---|---|---|---|---|---|
| 2 | Sam Rivera | 2003-08-13 | September 2022 | May 2026 | Active | Full-time | SO |

1 row(s)

#### 13. Select all senior students

| student_id | name | date_of_birth | admit_term | expected_graduation_term | status | academic_load | academic_level |
|---|---|---|---|---|---|---|---|
| 5 | Casey Brooks | 2002-03-16 | September 2023 | May 2026 | Inactive | Full-time | SR |

1 row(s)

#### 14. Select all courses that satisfy multiple goals

| course_id | department_id | course_number | title | credits |
|---|---|---|---|---|
| 1 | 1 | BIO101 | Introduction to Biology | 20 |
| 1 | 1 | BIO101 | Introduction to Biology | 20 |
| 2 | 2 | CS201 | Introduction to Computer Science | 20 |
| 2 | 2 | CS201 | Introduction to Computer Science | 20 |
| 3 | 3 | PS301 | Introduction to Psicology | 20 |
| 3 | 3 | PS301 | Introduction to Psicology | 20 |
| 4 | 4 | HS401 | Introduction to History | 20 |
| 4 | 4 | HS401 | Introduction to History | 20 |
| 5 | 5 | LW501 | Introduction to Law | 20 |
| 5 | 5 | LW501 | Introduction to Law | 20 |

10 row(s)

#### 15. Select students that have taken courses of a department

| student_id | name | date_of_birth | admit_term | expected_graduation_term | status | academic_load | academic_level |
|---|---|---|---|---|---|---|---|
| 1 | Alex Morgan | 2002-07-24 | September 2022 | May 2025 | Active | Full-time | JR |
| 3 | Jordan Lee | 2004-01-02 | September 2023 | May 2026 | Inactive | Full-time | SO |

2 row(s)

#### 16. Select students who did not take any course of a department

| student_id | name | date_of_birth | admit_term | expected_graduation_term | status | academic_load | academic_level |
|---|---|---|---|---|---|---|---|
| 2 | Sam Rivera | 2003-08-13 | September 2022 | May 2026 | Active | Full-time | SO |
| 4 | Taylor Quinn | 2003-10-22 | September 2023 | May 2027 | Inactive | Part-time | FY |
| 5 | Casey Brooks | 2002-03-16 | September 2023 | May 2026 | Inactive | Full-time | SR |

3 row(s)

#### 17. Update the student with student_id = 3
1 row(s) changed

#### 18. Update the email of a student
0 row(s) changed

