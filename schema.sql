CREATE TABLE batches (
    batch_id TEXT PRIMARY KEY,
    batch_name TEXT NOT NULL
);

CREATE TABLE students (
    student_id TEXT PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE,
    batch_id TEXT,
    FOREIGN KEY(batch_id)
        REFERENCES batches(batch_id)
);

CREATE TABLE courses (
    course_id TEXT PRIMARY KEY,
    course_name TEXT NOT NULL
);

CREATE TABLE enrollments (
    student_id TEXT,
    course_id TEXT,
    enrollment_date DATE,
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id)
        REFERENCES students(student_id),
    FOREIGN KEY(course_id)
        REFERENCES courses(course_id)

);
CREATE TABLE contests (
contest_id TEXT PRIMARY KEY,
contest_name TEXT NOT NULL
);

CREATE TABLE problems (
problem_id TEXT PRIMARY KEY,
problem_title TEXT NOT NULL,
difficulty_level TEXT
);

CREATE TABLE contest_problems (
contest_id TEXT,
problem_id TEXT,
PRIMARY KEY(contest_id, problem_id),
FOREIGN KEY(contest_id)
REFERENCES contests(contest_id),
FOREIGN KEY(problem_id)
REFERENCES problems(problem_id)
);

CREATE TABLE test_cases (
test_case_id TEXT PRIMARY KEY,
problem_id TEXT,
input_data TEXT,
expected_output TEXT,
FOREIGN KEY(problem_id)
REFERENCES problems(problem_id)
);

CREATE TABLE submissions (
submission_id TEXT PRIMARY KEY,
student_id TEXT,
problem_id TEXT,
score INTEGER CHECK(score >= 0),
submission_time TIMESTAMP,
FOREIGN KEY(student_id)
REFERENCES students(student_id),
FOREIGN KEY(problem_id)
REFERENCES problems(problem_id)
);

CREATE TABLE test_results (
submission_id TEXT,
test_case_id TEXT,
result_status TEXT,
execution_time REAL,
PRIMARY KEY(submission_id, test_case_id),
FOREIGN KEY(submission_id)
REFERENCES submissions(submission_id),
FOREIGN KEY(test_case_id)
REFERENCES test_cases(test_case_id)
);

CREATE TABLE sessions (
session_id TEXT PRIMARY KEY,
course_id TEXT,
session_date DATE,
FOREIGN KEY(course_id)
REFERENCES courses(course_id)
);

CREATE TABLE attendance (
attendance_id TEXT PRIMARY KEY,
session_id TEXT,
student_id TEXT,
attendance_status TEXT
CHECK(attendance_status IN ('present', 'absent')),
marked_at TIMESTAMP,
FOREIGN KEY(session_id)
REFERENCES sessions(session_id),
FOREIGN KEY(student_id)
REFERENCES students(student_id)
);

CREATE TABLE plagiarism_flags (
flag_id TEXT PRIMARY KEY,
submission_id TEXT,
similarity_percent REAL
CHECK(similarity_percent BETWEEN 0 AND 100),
FOREIGN KEY(submission_id)
REFERENCES submissions(submission_id)
);

CREATE TABLE regrade_requests (
request_id TEXT PRIMARY KEY,
submission_id TEXT,
request_reason TEXT,
FOREIGN KEY(submission_id)
REFERENCES submissions(submission_id)
);
