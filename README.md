# University Registration Database

**A relational database that tracks students, their contact details, majors and minors, courses and transcripts, and answers the question the registrar cares about: has this student met the graduation goals?**

`SQL` `SQLite` `Relational design` `E-R modelling` `Python (query runner)`

Project by Ismail Aslam.

![Schema diagram: 11 tables and their foreign keys](docs/hero.png)

## What it does

The database models the student register of a university. The sample data uses a fictional institution called HWS. A student has addresses, phone numbers and email addresses, up to two majors and two minors in departments, a transcript of courses with grades, and each course carries graduation goals such as Quantitative Reasoning and Critical Thinking. The queries answer the everyday register questions:

- the contact details, majors, courses and transcript of one student
- the goals attached to a student's courses and whether they are satisfied
- the credits a student has accumulated
- which students are seniors, which took a course in a given department, and which did not

## How it works

### Conceptual model

The design started as an E-R diagram with 13 entities: `Student`, `Address`, `Phone Number`, `Email Address`, `Status`, `Academic Load`, `Academic Level`, `Major`, `Minor`, `Department`, `Course`, `Goal` and `Transcript`. The relationships in that design:

| Relationship | Cardinality |
|---|---|
| Student has Address, Phone, Email | one to many |
| Student has Major, Minor (each tied to a Department) | one to many, many to one |
| Student has Status, Academic Load, Academic Level | one to one |
| Department has Course | one to many |
| Course has Goal | one to many |
| Student has Transcript | one to many |
| Transcript and Course | many to many |

### Relational schema

When the E-R model was converted to tables, three decisions simplified it:

- `Status`, `Academic Load` and `Academic Level` became plain columns on `Student` (`status`, `academic_load`, `academic_level`), because each is one value per student.
- Home, campus and preferred contact details became rows with a `*_type` column in `Address`, `Phone` and `Email`, instead of one column per kind.
- The many-to-many link between students and courses became the `Transcript` table, which holds `student_id`, `course_id`, the `grade` and the `goal_status`.

The diagram at the top is drawn straight from `sql/01_schema.sql` by `scripts/make_diagram.py`, so it matches the code. `docs/schema.svg` is the vector version.

### Constraints and normalisation

Every table has an integer primary key (`Course_Goal` has a two-column key), every link to another table is a declared foreign key, and the descriptive columns that must always be present (`name`, the address fields, the type and value of each phone and email, `department_name`) are `NOT NULL`. The contact details are split into their own tables, so no column holds a list of values, which is first normal form. Every other table has a single-column key, so partial dependencies cannot occur, and `Course_Goal` holds only its two key columns.

One spot is not fully normalised. A `Transcript` row stores one `goal_status` for a student and a course, but a course has several goals, so the status cannot say which goal it refers to.

## Demo

`scripts/run_sqlite.py` builds the database in memory, loads the sample data, checks the foreign keys and runs every query. These are five of the 18 statements:

![Console output of the query runner](docs/run_output.png)

Every result table is in [docs/query_results.md](docs/query_results.md).

## Results

All numbers below come from running the files in `sql/` on SQLite 3.46.1 with foreign key enforcement on.

- 11 tables created, 99 sample rows loaded, 0 foreign key violations (`PRAGMA foreign_key_check`).
- 18 statements run: 16 `SELECT` and 2 `UPDATE`.

| Table | Rows | Table | Rows |
|---|---|---|---|
| Student | 5 | Course | 5 |
| Address | 15 | Goal | 10 |
| Phone | 15 | Course_Goal | 10 |
| Email | 15 | Transcript | 8 |
| Major | 9 | Department | 5 |
| Minor | 2 | | |

Some of the queries, with the output they produce on the sample data:

**Credits accumulated by student 5** (`SUM(credits)` over the courses on that student's transcript):

| total_credits |
|---|
| 40 |

**Goals of the courses on student 2's transcript, with the status stored on the transcript:**

```sql
SELECT Goal.goal_name, Transcript.goal_status
FROM Goal
JOIN Course_Goal ON Goal.goal_id = Course_Goal.goal_id
JOIN Transcript ON Course_Goal.course_id = Transcript.course_id
WHERE Transcript.student_id = 2;
```

| goal_name | goal_status |
|---|---|
| Quantitative Reasoning | Partially Satisfied |
| Critical Thinking | Partially Satisfied |

**Majors of student 3:**

| major_id | student_id | major_type | department_id |
|---|---|---|---|
| 4 | 3 | BS | 2 |
| 5 | 3 | BS | 1 |

### What some queries actually return

Running the queries showed where the SQL and its label differ. These are kept as written.

| # | Label | What it returns |
|---|---|---|
| 10 | Courses that satisfy all goals | All 5 courses. It filters only on the goal `Quantitative Reasoning`, which every course has. |
| 11 | Students that have satisfied all goals | No rows. It compares the number of distinct `goal_status` values per student (at most 2) with the number of goals (10). |
| 14 | Courses that satisfy multiple goals | 10 rows for 5 courses. The extra join to `Course_Goal` repeats each course once per goal. |
| 18 | Update the email of a student | 0 rows changed. The `WHERE` clause says `'Preffered'`, the data says `'Preferred'`. |

## Problems solved along the way

The original single script, `sql/original/DDL.sql`, does not run to the end on a strict engine. Run on SQLite with foreign keys on, these statements fail:

| Statement | Error | Cause |
|---|---|---|
| `INSERT INTO Major`, `INSERT INTO Minor` | foreign key constraint failed | The `Department` rows are inserted after them. |
| `INSERT INTO Goal` | no column named `goal_name` | The table named `Goal` was declared as the course-to-goal junction, with a foreign key to itself. |
| `INSERT INTO Transcript` | unique constraint failed | Two rows use `transcript_id` 1. |
| 3 queries (8, 10, 14) | no such table `Course_Goal` | The junction table was never created under that name. |

The tested copy in `sql/01_schema.sql` and `sql/02_seed_data.sql` makes the smallest changes that let the sample data and the queries run. Each change is labelled `FIX` in a comment:

1. `Department` is created and filled before `Major` and `Minor`.
2. `Goal` becomes a real table (`goal_id`, `goal_name`, `course_id`) and the junction table is created as `Course_Goal`, filled from `Goal.course_id`. Both now record which course a goal belongs to, so that information is stored twice.
3. The second transcript row with `transcript_id` 1 gets id 8.

`sql/03_queries.sql` is the query part of the original, unchanged. Two data details are also left as they were: the `HWS` email addresses start with two spaces, and the column `country` holds `Birmingham`.

## SQL dialect

Plain SQL with no engine-specific syntax: `CREATE TABLE` with primary and foreign keys, `INSERT ... SELECT ... UNION ALL SELECT`, subqueries, `JOIN`, `GROUP BY` and `HAVING`. It was run on SQLite 3.46.1 through Python's `sqlite3` module and nowhere else. It has not been run on MySQL, PostgreSQL or SQL Server. Oracle would need `FROM DUAL` on the `INSERT ... SELECT` rows.

## Repository layout

```
README.md
sql/
  original/DDL.sql       the original single script, unchanged
  01_schema.sql          tables and keys (tested copy)
  02_seed_data.sql       sample data (tested copy)
  03_queries.sql         the 18 statements, unchanged
scripts/
  run_sqlite.py          build the database, run every query, print the results
  make_diagram.py        draw docs/schema.svg from sql/01_schema.sql
docs/
  hero.png, schema.svg   schema diagram
  run_output.png         console output
  query_results.md       every query result table
```

## Requirements and running it

Python 3 with the standard library only (`sqlite3` is included). No packages to install.

```bash
python3 scripts/run_sqlite.py              # results as plain text
python3 scripts/run_sqlite.py --markdown   # results as Markdown tables
python3 scripts/make_diagram.py            # regenerate docs/schema.svg
```

To use another engine, run `sql/01_schema.sql`, then `sql/02_seed_data.sql`, then `sql/03_queries.sql` in order.
