CREATE DATABASE miniprj_ss04;
USE miniprj_ss04;
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_code VARCHAR(10) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Teacher (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_code VARCHAR(10) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(10) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    teacher_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (teacher_id)
    REFERENCES Teacher(teacher_id)
    ON DELETE CASCADE
);
CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
    REFERENCES Student(student_id)
    ON DELETE CASCADE,

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id)
    ON DELETE CASCADE
);
CREATE TABLE Score (
    student_id INT,
    course_id INT,
    mid_score DECIMAL(3,1)
        CHECK (mid_score BETWEEN 0 AND 10),

    final_score DECIMAL(3,1)
        CHECK (final_score BETWEEN 0 AND 10),

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id, course_id)
    REFERENCES Enrollment(student_id, course_id)
    ON DELETE CASCADE
);
INSERT INTO Student
(student_code, full_name, birth_date, email)
VALUES
('SV001', 'Nguyễn Văn A', '2002-05-10', 'a@gmail.com'),
('SV002', 'Trần Thị B', '2001-08-15', 'b@gmail.com'),
('SV003', 'Lê Văn C', '2003-01-20', 'c@gmail.com'),
('SV004', 'Phạm Thị D', '2002-12-01', 'd@gmail.com'),
('SV005', 'Hoàng Văn E', '2001-03-25', 'e@gmail.com');

INSERT INTO Teacher
(teacher_code, full_name, email)
VALUES
('GV001', 'Nguyễn Phạm A', 'nguyena@gmail.com'),
('GV002', 'Trần Văn B', 'tranb@gmail.com'),
('GV003', 'Lê Hoàng C', 'acbc@gmail.com'),
('GV004', 'Phạm Thái D', 'phamd@gmail.com'),
('GV005', 'Hoàng Xuân E', 'hoange@gmail.com');

INSERT INTO Course
(course_code, course_name, description, total_sessions, teacher_id)
VALUES
('C001', 'Cơ sở dữ liệu', 'Học về SQL và CSDL', 15, 1),
('C002', 'Lập trình Java', 'Lập trình hướng đối tượng', 20, 2),
('C003', 'Lập trình Web', 'HTML, CSS, JS', 18, 3),
('C004', 'Mạng máy tính', 'Kiến thức mạng', 14, 4),
('C005', 'Hệ điều hành', 'Nguyên lý HĐH', 16, 5);
INSERT INTO Enrollment
(student_id, course_id, enroll_date)
VALUES
(1, 1, '2024-01-10'),
(1, 2, '2024-01-11'),
(2, 1, '2024-01-12'),
(3, 3, '2024-01-13'),
(4, 4, '2024-01-14');
INSERT INTO Score
(student_id, course_id, mid_score, final_score)
VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.5, 7.0),
(2, 1, 8.0, 8.5),
(3, 3, 7.0, 7.5),
(4, 4, 6.0, 6.5);
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;
UPDATE Course
SET description = 'Học SQL từ cơ bản đến nâng cao'
WHERE course_id = 1;
UPDATE Score
SET final_score = 9.0
WHERE student_id = 2
AND course_id = 1;
DELETE FROM Enrollment
WHERE student_id = 4
AND course_id = 4;
SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Score;
SELECT 
    s.student_code,
    s.full_name AS student_name,
    c.course_name,
    e.enroll_date
FROM Enrollment e
JOIN Student s
    ON e.student_id = s.student_id
JOIN Course c
    ON e.course_id = c.course_id;
SELECT
    s.full_name AS student_name,
    c.course_name,
    sc.mid_score,
    sc.final_score,
    ROUND((sc.mid_score + sc.final_score) / 2, 2) AS average_score
FROM Score sc
JOIN Student s
    ON sc.student_id = s.student_id
JOIN Course c
    ON sc.course_id = c.course_id;
SELECT
    c.course_code,
    c.course_name,
    t.full_name AS teacher_name
FROM Course c
JOIN Teacher t
    ON c.teacher_id = t.teacher_id;
SELECT
    s.full_name,
    ROUND(AVG((sc.mid_score + sc.final_score) / 2), 2) AS avg_score
FROM Score sc
JOIN Student s
    ON sc.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING avg_score >= 8;
SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM Course c
LEFT JOIN Enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_students
FROM Course c
JOIN Enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_students DESC
LIMIT 1;

CREATE VIEW Student_Result_View AS
SELECT
    s.student_code,
    s.full_name AS student_name,
    c.course_name,
    sc.mid_score,
    sc.final_score,
    ROUND((sc.mid_score + sc.final_score) / 2, 2) AS average_score
FROM Score sc
JOIN Student s
    ON sc.student_id = s.student_id
JOIN Course c
    ON sc.course_id = c.course_id;

-- VIEW RESULT
SELECT * FROM Student_Result_View;
DELIMITER $$

CREATE PROCEDURE AddStudent(
    IN p_student_code VARCHAR(10),
    IN p_full_name VARCHAR(100),
    IN p_birth_date DATE,
    IN p_email VARCHAR(100)
)
BEGIN
    INSERT INTO Student
    (student_code, full_name, birth_date, email)
    VALUES
    (p_student_code, p_full_name, p_birth_date, p_email);
END $$

DELIMITER ;

-- CALL PROCEDURE
CALL AddStudent(
    'SV006',
    'Nguyễn Văn F',
    '2002-10-10',
    'f@gmail.com'
);
DELIMITER $$

CREATE TRIGGER before_insert_score
BEFORE INSERT ON Score
FOR EACH ROW
BEGIN

    IF NEW.mid_score < 0 OR NEW.mid_score > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Mid score must be between 0 and 10';
    END IF;

    IF NEW.final_score < 0 OR NEW.final_score > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Final score must be between 0 and 10';
    END IF;

END $$

DELIMITER ;