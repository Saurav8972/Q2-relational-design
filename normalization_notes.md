# Normalization Notes

# Introduction

The CodeJudge dataset contains information related to students, courses, contests, submissions, attendance, and coding activities. The relational schema was designed using normalization principles to reduce redundancy, improve consistency, and maintain data integrity.

The schema is approximately normalized up to Third Normal Form (3NF).

---

# 1. Repeated or Redundant Data Examples

## Example 1: Student and Course Information

If course information were stored directly inside the students table, student records would repeat for every enrolled course.

Example of bad design:

student_id | student_name | course_name

This causes:

* duplicate student data
* update anomalies
* storage inefficiency

Solution:
Separate tables were created:

* students
* courses
* enrollments

The enrollments table acts as a bridge table.

---

## Example 2: Contest and Problem Information

A contest can contain multiple problems, and a problem can appear in multiple contests.

Without normalization:

* contest details would repeat for every problem row

Solution:
A separate mapping table was created:

* contest_problems

This reduces redundancy and supports many-to-many relationships.

---

## Example 3: Attendance Records

Student information would repeat in every attendance record if attendance stored full student details.

Solution:
The attendance table stores only:

* attendance_id
* student_id
* session_id
* attendance_status

Student details remain inside the students table.

---

# 2. Table Separation Improvements

## Example 1: enrollments Table

The enrollments table separates the many-to-many relationship between students and courses.

Benefits:

* avoids repeated columns
* supports multiple enrollments
* improves scalability

---

## Example 2: test_results Table

Test execution results are stored separately from submissions.

Benefits:

* one submission can have many test results
* easier test-case evaluation
* avoids repeating submission information

---

# 3. Functional Dependencies

## Example 1

student_id → student_name, email, batch_id

Meaning:
The student_id uniquely determines all student attributes.

---

## Example 2

problem_id → problem_title, difficulty_level

Meaning:
The problem_id uniquely determines problem details.

---

## Example 3

(submission_id, test_case_id) → result_status

Meaning:
The combination of submission and test case determines the execution result.

---

# 4. Partial Dependency Example

In a badly designed enrollments table:

(student_id, course_id) → course_name

Here:

* course_name depends only on course_id
* not on the full composite key

Solution:
Store course_name separately inside the courses table.

This helps achieve Second Normal Form (2NF).

---

# 5. First Normal Form (1NF)

The schema satisfies 1NF because:

* each column contains atomic values
* no repeating groups exist
* each row is uniquely identifiable

Example:
attendance_status stores a single value such as:

* present
* absent

---

# 6. Second Normal Form (2NF)

The schema satisfies 2NF because:

* all non-key attributes fully depend on the entire primary key
* many-to-many relationships are separated into bridge tables

Example:

* enrollments
* contest_problems

---

# 7. Third Normal Form (3NF)

The schema satisfies 3NF because:

* no transitive dependencies exist
* descriptive attributes are stored in their proper tables

Example:
Batch information is stored inside the batches table instead of repeating inside students records.

---

# 8. Benefits of Normalization

Normalization improves:

* consistency
* scalability
* integrity
* maintainability

It also reduces:

* data duplication
* insertion anomalies
* deletion anomalies
* update anomalies

---

# 9. Trade-Offs of Normalization

Advantages:

* reduced redundancy
* better integrity
* easier maintenance

Disadvantages:

* increased JOIN operations
* more complex analytical queries
* slightly slower query execution in some cases

The schema prioritizes data integrity and consistency over denormalized performance optimization.

---

# Conclusion

The final relational schema follows normalization principles and provides a structured, scalable, and maintainable database design for the CodeJudge platform dataset.
