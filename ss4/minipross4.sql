create database mini;

use mini;

CREATE TABLE Teacher (
    teacher_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(50) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE Course (
    course_id VARCHAR(50) PRIMARY KEY,
    course_name VARCHAR(200) NOT NULL,
    description TEXT,
    number_of_sessions INT,
    teacher_id VARCHAR(50),
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id) 
);

CREATE TABLE Enrollment (
    student_id VARCHAR(50),
    course_id VARCHAR(50),
    enrollment_date DATETIME DEFAULT CURRENT_TIMESTAMP, 
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Score (
    student_id VARCHAR(50),
    course_id VARCHAR(50),
    midterm_score FLOAT CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score FLOAT CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) REFERENCES Enrollment(student_id, course_id),
    unique (student_id,course_id)
);


INSERT INTO Teacher (teacher_id, full_name, email)
 VALUES('T01', 'Nguyen Van A', 'vana@university.edu.vn'),
('T02', 'Tran Thi B', 'thib@university.edu.vn'),
('T03', 'Le Van C', 'vanc@university.edu.vn'),
('T04', 'Pham Minh D', 'minhd@university.edu.vn'),
('T05', 'Hoang Anh E', 'anhe@university.edu.vn');

INSERT INTO Student (student_id, full_name, date_of_birth, email) 
VALUES('S01', 'Nguyen Hoang Long', '2004-05-12', 'longnh@student.com'),
('S02', 'Le Minh Tu', '2004-11-20', 'tulm@student.com'),
('S03', 'Tran Bao Ngoc', '2005-01-15', 'ngoctb@student.com'),
('S04', 'Vo Van Nam', '2003-08-30', 'namvv@student.com'),
('S05', 'Bui Thi Xuan', '2004-03-25', 'xuanbt@student.com');

INSERT INTO Course (course_id, course_name, description, number_of_sessions, teacher_id)
VALUES('C01', 'Cơ sở dữ liệu', 'Học về SQL và thiết kế DB', 15, 'T01'),
('C02', 'Lập trình Java', 'Cơ bản đến nâng cao Java', 20, 'T02'),
('C03', 'Cấu trúc dữ liệu', 'Giải thuật và cấu trúc dữ liệu', 18, 'T03'),
('C04', 'Phát triển Web', 'HTML, CSS, JS và React', 25, 'T04'),
('C05', 'Trí tuệ nhân tạo', 'Nhập môn AI và Machine Learning', 30, 'T05');

INSERT INTO Enrollment (student_id, course_id)
VALUES('S01', 'C01'),
('S01', 'C02'),
('S02', 'C01'),
('S03', 'C03'),
('S04', 'C04'),
('S05', 'C05');

INSERT INTO Score (student_id, course_id, midterm_score, final_score) 
VALUES('S01', 'C01', 8.5, 9.0),
('S01', 'C02', 7.0, 8.0),
('S02', 'C01', 6.5, 7.5),
('S03', 'C03', 9.0, 8.5),
('S04', 'C04', 5.5, 6.0),
('S05', 'C05', 8.0, 8.5);


UPDATE Student 
SET email = 'new_long_email@student.com' 
WHERE student_id = 'S01';

UPDATE Course 
SET description = 'Học về SQL nâng cao và tối ưu hóa truy vấn' 
WHERE course_id = 'C01';

UPDATE Score 
SET final_score = 9.5 
WHERE student_id = 'S01' AND course_id = 'C01';



DELETE FROM Score 
WHERE student_id = 'S04' AND course_id = 'C04';


DELETE FROM Enrollment 
WHERE student_id = 'S04' AND course_id = 'C04';


SELECT * FROM Student;

SELECT * FROM Teacher;

SELECT * FROM Course;


select * from Enrollment ;

select * from Score ;

