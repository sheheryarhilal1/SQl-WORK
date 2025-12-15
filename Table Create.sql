CREATE TABLE IF NOT EXISTS 
test1 ( Roll_no INT,
 Name VARCHAR(100),
 Grade CHAR(1)
 );

ALTER TABLE test1 ADD COLUMN Subject2 VARCHAR(50);
ALTER TABLE test1 ADD COLUMN Credit_Hours2 INT;
ALTER TABLE test1 ADD COLUMN Classroom_No2 VARCHAR(10);
ALTER TABLE test1 ADD COLUMN Instructor_Name2 VARCHAR(100);

TRUNCATE TABLE test1;
INSERT INTO test1 (Roll_no, Name, Grade, Subject1, Credit_Hours2)
VALUES
(1,'Sheheryar','A','Database Systems',3),
(1,'Sheheryar','A','Data Structures',4),
(1,'Sheheryar','A','Operating Systems',3),

(2,'Ali','B','Database Systems',3),
(2,'Ali','B','Computer Networks',4),

(3,'Ahmed','C','Programming Fundamentals',3),
(3,'Ahmed','C','Software Engineering',3);



 SELECT * FROM test1

