# Schema Explanation

## Introduction

The CodeJudge dataset contains information about students, courses, contests, submissions, attendance, and problem-solving activities. The relational schema was designed to organize the data into normalized tables while maintaining data integrity and reducing redundancy.

---

# Table Descriptions

## 1. batches

Purpose:
Stores information about student batches or cohorts.

Important Columns:

* batch_id (Primary Key)
* batch_name

Relationship:

* One batch can contain many students.

---

## 2. students

Purpose:
Stores student information.

Important Columns:

* student_id (Primary Key)
* student_name
* email
* batch_id (Foreign Key)

Relationship:

* Many students belong to one batch.
* One student can have many submissions and enrollments.

---

## 3. courses

Purpose:
Stores information about available courses.

Important Columns:

* course_id (Primary Key)
* course_name

Relationship:

* One course can have many enrolled students.

---

## 4. enrollments

Purpose:
Acts as a bridge table between students and courses.

Important Columns:

* student_id
* course_id
* enrollment_date

Relationship:

* Many-to-many relationship between students and courses.

Composite Key:

* (student_id, course_id)

---

## 5. contests

Purpose:
Stores coding contest details.

Important Columns:

* contest_id (Primary Key)
* contest_name

Relationship:

* One contest can contain multiple problems.

---

## 6. contest_problems

Purpose:
Maps contests and problems.

Important Columns:

* contest_id
* problem_id

Relationship:

* Many-to-many relationship between contests and problems.

---

## 7. problems

Purpose:
Stores programming problem details.

Important Columns:

* problem_id (Primary Key)
* problem_title
* difficulty_level

Relationship:

* One problem can have many submissions and test cases.

---

## 8. test_cases

Purpose:
Stores test cases for problems.

Important Columns:

* test_case_id (Primary Key)
* problem_id (Foreign Key)

Relationship:

* One problem can have multiple test cases.

---

## 9. submissions

Purpose:
Stores student code submissions.

Important Columns:

* submission_id (Primary Key)
* student_id (Foreign Key)
* problem_id (Foreign Key)
* score

Relationship:

* One student can submit many solutions.
* One problem can receive many submissions.

---

## 10. test_results

Purpose:
Stores execution results of submissions against test cases.

Important Columns:

* submission_id
* test_case_id
* result_status

Relationship:

* One submission can have multiple test results.

---

## 11. sessions

Purpose:
Stores class or lab session information.

Important Columns:

* session_id (Primary Key)
* course_id (Foreign Key)

Relationship:

* One course can contain many sessions.

---

## 12. attendance

Purpose:
Stores student attendance records.

Important Columns:

* attendance_id (Primary Key)
* student_id (Foreign Key)
* session_id (Foreign Key)
* attendance_status

Relationship:

* One session can contain attendance records for many students.

---

## 13. plagiarism_flags

Purpose:
Stores plagiarism detection information.

Important Columns:

* flag_id (Primary Key)
* submission_id (Foreign Key)
* similarity_percent

Relationship:

* One submission may have plagiarism flags.

---

## 14. regrade_requests

Purpose:
Stores requests for re-evaluation of submissions.

Important Columns:

* request_id (Primary Key)
* submission_id (Foreign Key)

Relationship:

* One submission can have multiple regrade requests.

---

# Schema Design Goals

The schema was designed to:

* reduce redundancy
* improve consistency
* maintain referential integrity
* support efficient SQL querying
* normalize repeated information

The design uses:

* primary keys
* foreign keys
* composite keys
* constraints
* bridge tables for many-to-many relationships
