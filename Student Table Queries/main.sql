CREATE TABLE Students (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    marks INTEGER,
    city TEXT
);

INSERT INTO Students (name, age, marks, city)
VALUES 
('Rahul', 14, 85, 'Delhi'),
('Ananya', 15, 92, 'Mumbai'),
('Karan', 14, 67, 'Delhi'),
('Meera', 16, 74, 'Chennai');

SELECT * FROM Students
WHERE marks > 80;

SELECT * FROM Students
WHERE city = 'Delhi' AND marks > 70;


SELECT * FROM Students
WHERE marks BETWEEN 70 AND 90;


SELECT * FROM Students
WHERE name LIKE 'R%';