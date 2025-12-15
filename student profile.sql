-- STEP 1: Drop table if exists
DROP TABLE IF EXISTS Students_Subjects;

-- STEP 2: Create new table
CREATE TABLE Students_Subjects (
    Roll_no INT,
    Name VARCHAR(100),
    Grade CHAR(1),
    Subject VARCHAR(50),
    Course_Code VARCHAR(10),
    Credit_Hours INT,
    Classroom_No VARCHAR(10),
    Instructor_Name VARCHAR(100)
);

-- STEP 3: Insert data
INSERT INTO Students_Subjects (Roll_no, Name, Grade, Subject, Course_Code, Credit_Hours, Classroom_No, Instructor_Name) VALUES
(1,'Sheheryar','A','Database Systems','CS101',3,'C101','Dr. Khan'),
(1,'Sheheryar','A','Data Structures','CS102',4,'C102','Dr. Ali'),
(1,'Sheheryar','A','Operating Systems','CS103',3,'C103','Dr. Ahmed'),
(2,'Ali','B','Database Systems','CS101',3,'C101','Dr. Khan'),
(2,'Ali','B','Computer Networks','CS104',4,'C104','Dr. Salman'),
(3,'Ahmed','C','Programming Fundamentals','CS105',3,'C105','Dr. Faiza'),
(3,'Ahmed','C','Software Engineering','CS106',3,'C106','Dr. Sara');

-- STEP 4: Show table with Subjects_Taken included
SELECT 
    Roll_no,
    Name,
    Grade,
    Subject,
    Course_Code,
    Credit_Hours,
    Classroom_No,
    Instructor_Name,
    COUNT(*) OVER (PARTITION BY Roll_no) AS Subjects_Taken
FROM Students_Subjects
ORDER BY Roll_no, Subject;
