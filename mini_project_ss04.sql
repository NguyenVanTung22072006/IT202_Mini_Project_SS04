create database mini_project_04;
use mini_project_04;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description VARCHAR(255),
    total_lessons INT CHECK (total_lessons > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    mid_score FLOAT CHECK (mid_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Nguyen Van A', '2002-01-01', 'a@gmail.com'),
(2, 'Tran Thi B', '2001-02-02', 'b@gmail.com'),
(3, 'Le Van C', '2003-03-03', 'c@gmail.com'),
(4, 'Pham Thi D', '2002-04-04', 'd@gmail.com'),
(5, 'Hoang Van E', '2001-05-05', 'e@gmail.com');

INSERT INTO Instructor VALUES
(1, 'Thay Nam', 'nam@gmail.com'),
(2, 'Co Hoa', 'hoa@gmail.com'),
(3, 'Thay Minh', 'minh@gmail.com'),
(4, 'Co Lan', 'lan@gmail.com'),
(5, 'Thay Tuan', 'tuan@gmail.com');

INSERT INTO Course VALUES
(101, 'SQL Co Ban', 'Hoc SQL tu co ban', 10, 1),
(102, 'Java Co Ban', 'Lap trinh Java', 15, 2),
(103, 'Python', 'Lap trinh Python', 12, 3),
(104, 'Web HTML', 'Thiet ke web', 8, 4),
(105, 'C++', 'Lap trinh C++', 14, 5);

INSERT INTO Enrollment VALUES
(1, 101, '2024-09-01'),
(1, 102, '2024-09-02'),
(2, 101, '2024-09-03'),
(3, 103, '2024-09-04');

INSERT INTO Result VALUES
(1, 101, 7.5, 8.0),
(1, 102, 6.5, 7.0),
(2, 101, 8.0, 8.5),
(3, 103, 9.0, 9.5);

UPDATE Student SET email = 'new_email@gmail.com' WHERE student_id = 1;

UPDATE Course SET description = 'Khoa hoc SQL nang cao' WHERE course_id = 101;

UPDATE Result SET final_score = 9.0 WHERE student_id = 1 AND course_id = 101;

DELETE FROM Enrollment WHERE student_id = 3 AND course_id = 103;

DELETE FROM Result WHERE student_id = 3 AND course_id = 103;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;