# Assumptions

# Introduction

While designing the relational schema for the CodeJudge dataset, several assumptions were made because the raw CSV files may contain inconsistent, incomplete, or redundant information.

These assumptions help maintain normalization, integrity, and consistency in the final database schema.

---

# Assumptions Made

## 1. Student IDs Are Unique

Assumption:

* Each student is uniquely identified using student_id.

Reason:

* Prevent duplicate student records.
* Maintain proper relationships across tables.

---

## 2. Email Addresses Should Be Unique

Assumption:

* Every student email address is unique.

Constraint Used:

* UNIQUE(email)

Reason:

* Prevent duplicate accounts.
* Improve identity consistency.

---

## 3. One Student Belongs to One Batch

Assumption:

* A student belongs to only one batch at a time.

Relationship:

* Many students can belong to one batch.

---

## 4. Attendance Status Has Limited Values

Assumption:

* attendance_status can contain only:

  * present
  * absent

Constraint Used:

* CHECK(attendance_status IN ('present', 'absent'))

Reason:

* Prevent invalid attendance entries.

---

## 5. Scores Cannot Be Negative

Assumption:

* Submission scores must be greater than or equal to zero.

Constraint Used:

* CHECK(score >= 0)

Reason:

* Prevent invalid grading data.

---

## 6. Similarity Percentage Must Be Valid

Assumption:

* plagiarism similarity percentage must remain between 0 and 100.

Constraint Used:

* CHECK(similarity_percent BETWEEN 0 AND 100)

Reason:

* Maintain realistic plagiarism evaluation.

---

## 7. One Submission Belongs to One Student and One Problem

Assumption:

* Each submission is associated with:

  * one student
  * one programming problem

Reason:

* Maintain clear ownership of submissions.

---

## 8. One Problem Can Have Multiple Test Cases

Assumption:

* A programming problem may contain many test cases.

Relationship:

* One-to-many relationship between problems and test_cases.

---

## 9. One Submission Can Have Multiple Test Results

Assumption:

* A submission is evaluated against multiple test cases.

Relationship:

* One-to-many relationship between submissions and test_results.

---

## 10. Many-to-Many Relationships Require Mapping Tables

Assumption:

* Direct many-to-many relationships are avoided.

Implemented Using:

* enrollments
* contest_problems

Reason:

* Maintain normalization and scalability.

---

# Data Cleaning Assumptions

The raw dataset may contain:

* duplicate records
* missing values
* inconsistent formatting

Reasonable cleaning and normalization decisions were assumed while designing the final relational schema.

---

# Conclusion

These assumptions help ensure:

* data integrity
* consistency
* normalization
* scalability
* maintainability

The assumptions also support efficient relational modeling for the CodeJudge platform database.
