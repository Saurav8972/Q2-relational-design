# CodeJudge Relational Database Design

## Overview

This project is a relational database design assignment based on the CodeJudge coding platform dataset. The objective of this assignment is to analyze raw CSV datasets and design a normalized relational schema using DBMS concepts such as entities, relationships, keys, constraints, and normalization.

The dataset contains information related to:

* students
* batches
* courses
* enrollments
* coding contests
* programming problems
* submissions
* attendance
* test cases
* test results
* plagiarism reports
* regrade requests

The database schema is designed to maintain data integrity, reduce redundancy, and support efficient querying.

---

## Files Included

| File Name                 | Description                                         |
| ------------------------- | --------------------------------------------------- |
| schema.sql                | SQL DDL statements for creating all database tables |
| schema_explanation.md     | Explanation of schema design and tables             |
| keys_and_relationships.md | Description of keys, constraints, and relationships |
| normalization_notes.md    | Normalization analysis and reasoning                |
| assumptions.md            | Assumptions made during schema design               |
| erd.png                   | Entity Relationship Diagram                         |

---

## Main Entities

The following main entities were identified from the dataset:

* Students
* Batches
* Courses
* Enrollments
* Sessions
* Attendance
* Contests
* Problems
* Contest Problems
* Test Cases
* Submissions
* Test Results
* Plagiarism Flags
* Regrade Requests

---

## Relationships

The schema includes:

* One-to-Many relationships
* Many-to-Many relationships using bridge tables
* Foreign key constraints
* Composite keys where required

Examples:

* One batch contains many students.
* One student can submit multiple problem solutions.
* Students and courses are connected through enrollments.
* Contests and problems are connected through contest_problems.

---

## Normalization

The schema is designed approximately up to Third Normal Form (3NF).

The design minimizes:

* duplicate data
* insertion anomalies
* update anomalies
* deletion anomalies

Normalization improves consistency and maintains proper relational structure.

---

## Tools Used

* SQLite
* DB Browser for SQLite
* Visual Studio Code
* GitHub

---

## Notes

The raw CSV files may contain inconsistent or redundant records. Reasonable assumptions and normalization decisions were applied while designing the final relational schema.

All schema decisions, constraints, and relationships are explained in the accompanying documentation files.
