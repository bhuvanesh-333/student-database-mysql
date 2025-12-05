
CREATE DATABASE IF NOT EXISTS stu;
USE stu;

-- remove existing table (optional but ensures clean state)
DROP TABLE IF EXISTS student;

-- Create student table (includes attendance_percentage column)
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

-- Insert 50 sample records
-- NOTE: we explicitly list the columns we are inserting (excluding attendance)
INSERT INTO student
(id, name, class, dep, sec, subject1, subject2, subject3, subject4, subject5, total, avg_mark, rank_position) VALUES
(1,'Student1','10','EEE','A',78,82,75,80,79,394,78.8,12),
(2,'Student2','10','ECE','B',85,88,90,86,84,433,86.6,4),
(3,'Student3','10','CSE','A',92,90,94,89,95,460,92.0,1),
(4,'Student4','10','MECH','C',70,72,68,75,73,358,71.6,25),
(5,'Student5','10','CIVIL','B',66,64,70,68,72,340,68.0,32),
(6,'Student6','10','EEE','A',80,82,85,79,81,407,81.4,9),
(7,'Student7','10','ECE','B',77,74,79,80,76,386,77.2,15),
(8,'Student8','10','CSE','A',90,88,92,87,90,447,89.4,3),
(9,'Student9','10','MECH','C',72,70,74,71,73,360,72.0,24),
(10,'Student10','10','CIVIL','B',65,68,64,67,66,330,66.0,34),
(11,'Student11','10','EEE','A',81,83,82,80,84,410,82.0,8),
(12,'Student12','10','ECE','B',69,72,70,71,68,350,70.0,29),
(13,'Student13','10','CSE','A',94,96,92,95,93,470,94.0,2),
(14,'Student14','10','MECH','C',73,75,78,72,74,372,74.4,22),
(15,'Student15','10','CIVIL','B',60,62,58,64,61,305,61.0,40),
(16,'Student16','10','EEE','A',86,84,88,83,87,428,85.6,5),
(17,'Student17','10','ECE','B',79,77,75,81,78,390,78.0,14),
(18,'Student18','10','CSE','A',88,86,89,87,90,440,88.0,6),
(19,'Student19','10','MECH','C',71,69,70,72,68,350,70.0,28),
(20,'Student20','10','CIVIL','B',63,65,67,62,66,323,64.6,36),
(21,'Student21','10','EEE','A',82,80,84,81,79,406,81.2,10),
(22,'Student22','10','ECE','B',75,78,76,77,74,380,76.0,18),
(23,'Student23','10','CSE','A',89,90,91,88,87,445,89.0,4),
(24,'Student24','10','MECH','C',68,70,66,72,69,345,69.0,30),
(25,'Student25','10','CIVIL','B',58,60,55,59,57,289,57.8,45),
(26,'Student26','10','EEE','A',84,86,88,85,83,426,85.2,7),
(27,'Student27','10','ECE','B',76,74,78,75,77,380,76.0,19),
(28,'Student28','10','CSE','A',91,93,90,92,94,460,92.0,2),
(29,'Student29','10','MECH','C',70,73,72,71,74,360,72.0,23),
(30,'Student30','10','CIVIL','B',62,64,66,65,63,320,64.0,37),
(31,'Student31','10','EEE','A',83,85,87,86,84,425,85.0,8),
(32,'Student32','10','ECE','B',74,76,75,77,73,375,75.0,20),
(33,'Student33','10','CSE','A',95,94,96,97,93,475,95.0,1),
(34,'Student34','10','MECH','C',69,71,70,68,72,350,70.0,27),
(35,'Student35','10','CIVIL','B',59,61,63,60,62,305,61.0,41),
(36,'Student36','10','EEE','A',87,85,84,86,88,430,86.0,6),
(37,'Student37','10','ECE','B',78,80,79,77,81,395,79.0,13),
(38,'Student38','10','CSE','A',90,92,91,89,88,450,90.0,3),
(39,'Student39','10','MECH','C',72,74,73,71,70,360,72.0,26),
(40,'Student40','10','CIVIL','B',61,63,64,62,60,310,62.0,39),
(41,'Student41','10','EEE','A',85,87,86,84,88,430,86.0,6),
(42,'Student42','10','ECE','B',73,75,74,76,72,370,74.0,21),
(43,'Student43','10','CSE','A',92,94,93,91,95,465,93.0,2),
(44,'Student44','10','MECH','C',67,69,68,70,66,340,68.0,31),
(45,'Student45','10','CIVIL','B',56,58,57,59,55,285,57.0,46),
(46,'Student46','10','EEE','A',88,90,87,89,91,445,89.0,3),
(47,'Student47','10','ECE','B',79,81,80,78,77,395,79.0,12),
(48,'Student48','10','CSE','A',93,95,94,92,91,465,93.0,2),
(49,'Student49','10','MECH','C',71,73,75,70,72,361,72.2,25),
(50,'Student50','10','CIVIL','B',60,62,63,61,59,305,61.0,42);

-- (Optional) If you want to set attendance values in a single run, you can update them. Example:
UPDATE student SET attendance_percentage = 95 WHERE id = 1;
UPDATE student SET attendance_percentage = 88 WHERE id = 2;
UPDATE student SET attendance_percentage = 92 WHERE id = 3;
-- Add more UPDATE lines as needed, or run a bulk UPDATE to set random/default values.

-- Useful queries:

-- 1) Retrieve student(s) who have rank_position = 1 (first rank)
SELECT * FROM student WHERE rank_position = 1;

-- 2) Student(s) with maximum total marks (topper by total)
SELECT * FROM student
WHERE total = (SELECT MAX(total) FROM student);

-- 3) Student(s) with minimum total marks
SELECT * FROM student
WHERE total = (SELECT MIN(total) FROM student);

-- 4) Top N students by total (example top 5)
SELECT * FROM student ORDER BY total DESC LIMIT 5;

-- 5) Students with attendance less than 75%
SELECT * FROM student WHERE attendance_percentage < 75;

-- 6) To compute rank dynamically (if you want to recalc ranks based on total)
--    This will create a temporary table with calculated ranks (ties get same rank)
SELECT id, name, total,
       RANK() OVER (ORDER BY total DESC) AS computed_rank
FROM student
ORDER BY total DESC;



select * from student; 
