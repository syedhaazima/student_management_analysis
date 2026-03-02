create database student_Management_system;

use student_Management_system;

create table students(
student_id int primary key auto_increment,
name varchar(40),
department varchar(50),
year int);

INSERT INTO students (name, department, year) VALUES
('Aisha', 'CSE', 3),
('Rahul', 'ECE', 2),
('Meena', 'CSE', 3);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject VARCHAR(50),
    score INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


INSERT INTO marks (student_id, subject, score) VALUES
(1, 'Maths', 85),
(1, 'DBMS', 90),
(2, 'Maths', 70),
(3, 'DBMS', 95);


-- Find average marks per student

SELECT s.name, AVG(m.score) AS avg_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name;

-- Find topper

SELECT s.name, AVG(m.score) AS avg_score
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY avg_score DESC
LIMIT 1;

SELECT department, AVG(score) AS dept_avg
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY department;