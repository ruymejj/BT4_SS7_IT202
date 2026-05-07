CREATE DATABASE bai4_db;

USE bai4_db;

CREATE TABLE Courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100)
);

CREATE TABLE Enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Courses(course_name) VALUES
('SQL Basic'),
('MySQL Advanced'),
('Java Backend'),
('Data Analyst');

INSERT INTO Enrollments(course_id) VALUES
(1),
(2),
(NULL);

SELECT * FROM Courses
WHERE course_id NOT IN (SELECT course_id  FROM Enrollments
				WHERE course_id IS NOT NULL);
                
SELECT * FROM Courses s 
WHERE NOT EXISTS(SELECT course_id FROM Enrollments e 
				WHERE s.course_id = e.course_id);