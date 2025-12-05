📘 Student Database SQL Project

This project contains a complete MySQL script that creates a Student Management Database with 50 student records, including marks, total, average, rank, and attendance.
It is useful for learning MySQL, practicing SQL queries, or demonstrating database skills in a portfolio or resume.

📂 Project Overview

The SQL script performs the following operations:

✔ Creates a new database
CREATE DATABASE IF NOT EXISTS stu;
USE stu;

✔ Creates a student table with fields:

id

name

class

dep (department)

sec (section)

subject1 to subject5

total

avg_mark

rank_position

attendance_percentage

✔ Inserts 50 sample student records

Each record includes subject marks and pre-calculated totals, averages, and rank positions.

✔ Provides useful SQL queries like:

Top student

Maximum marks

Minimum marks

Rank calculation

Low attendance students

Top 5 students

📑 Table Structure

The student table is created using:

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    class VARCHAR(10),
    dep VARCHAR(20),
    sec VARCHAR(5),
    subject1 INT,
    subject2 INT,
    subject3 INT,
    subject4 INT,
    subject5 INT,
    total INT,
    avg_mark FLOAT,
    rank_position INT,
    attendance_percentage FLOAT DEFAULT NULL
);

🧾 Sample Data Inserted

The script contains 50 complete records, example:

INSERT INTO student
(id, name, class, dep, sec, subject1, subject2, subject3, subject4, subject5, total, avg_mark, rank_position)
VALUES
(1,'Student1','10','EEE','A',78,82,75,80,79,394,78.8,12),
(2,'Student2','10','ECE','B',85,88,90,86,84,433,86.6,4),
...
(50,'Student50','10','CIVIL','B',60,62,63,61,59,305,61.0,42);

🔍 Useful Queries Included
✔ First rank student
SELECT * FROM student WHERE rank_position = 1;

✔ Student with maximum total marks
SELECT * FROM student
WHERE total = (SELECT MAX(total) FROM student);

✔ Student with minimum total marks
SELECT * FROM student
WHERE total = (SELECT MIN(total) FROM student);

✔ Top 5 students
SELECT * FROM student ORDER BY total DESC LIMIT 5;

✔ Attendance below 75%
SELECT * FROM student WHERE attendance_percentage < 75;

✔ Dynamic rank calculation
SELECT id, name, total,
       RANK() OVER (ORDER BY total DESC) AS computed_rank
FROM student
ORDER BY total DESC;

📊 Purpose of This Project

This SQL script helps you learn:

How to create a database

How to create tables with multiple fields

How to insert bulk data

How to calculate total & average

How to write ranking queries

How to perform analysis on student data

This project is perfect for:

✔ College assignments
✔ Portfolio projects
✔ Interview preparation
✔ MySQL practice

🛠 How to Run the Script

Open MySQL Workbench / XAMPP / phpMyAdmin

Create a new query window

Copy & paste the entire student.sql script

Run the script

Use the provided queries to analyze student performance

🤝 Contributions

If you want to add new features like procedures, functions, triggers, or dashboards—you’re welcome to contribute.

📜 License

This project is open-source and free to use.
