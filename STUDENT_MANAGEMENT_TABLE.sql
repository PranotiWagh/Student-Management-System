-- =========================================
-- STUDENT MANAGEMENT SYSTEM DATABASE
-- MS SQL SERVER
-- =========================================

CREATE DATABASE STUDENT_DB;
GO

USE STUDENT_DB;
GO

-- =========================================
-- 1. CREATE STUDENTS TABLE
-- =========================================

CREATE TABLE STUDENTS(
    STUDENT_ID INT PRIMARY KEY,
    STUDENT_NAME VARCHAR(100) NOT NULL,
    PHONE_NUMBER VARCHAR(15),
    EMAIL VARCHAR(100),
    CITY VARCHAR(50)
);

-- =========================================
-- 2. CREATE COURSES TABLE
-- =========================================

CREATE TABLE COURSES(
    COURSE_ID INT PRIMARY KEY,
    COURSE_NAME VARCHAR(100) NOT NULL,
    DURATION_MONTHS INT,
    FEES DECIMAL(10,2)
);

-- =========================================
-- 3. CREATE TRAINERS TABLE
-- =========================================

CREATE TABLE TRAINERS(
    TRAINER_ID INT PRIMARY KEY,
    TRAINER_NAME VARCHAR(100),
    SPECIALIZATION VARCHAR(100)
);

-- =========================================
-- 4. CREATE BATCHES TABLE
-- =========================================

CREATE TABLE BATCHES(
    BATCH_ID INT PRIMARY KEY,
    COURSE_ID INT,
    TRAINER_ID INT,

    FOREIGN KEY(COURSE_ID)
    REFERENCES COURSES(COURSE_ID),

    FOREIGN KEY(TRAINER_ID)
    REFERENCES TRAINERS(TRAINER_ID)
);

-- =========================================
-- 5. CREATE ENROLLMENTS TABLE
-- =========================================

CREATE TABLE ENROLLMENTS(
    ENROLLMENT_ID INT PRIMARY KEY,
    STUDENT_ID INT,
    BATCH_ID INT,

    FOREIGN KEY(STUDENT_ID)
    REFERENCES STUDENTS(STUDENT_ID),

    FOREIGN KEY(BATCH_ID)
    REFERENCES BATCHES(BATCH_ID)
);

-- =========================================
-- 6. CREATE FEES TABLE
-- =========================================

CREATE TABLE FEES(
    PAYMENT_ID INT PRIMARY KEY,
    STUDENT_ID INT,
    AMOUNT DECIMAL(10,2),

    FOREIGN KEY(STUDENT_ID)
    REFERENCES STUDENTS(STUDENT_ID)
);

-- =========================================
-- 7. CREATE EXAMS TABLE
-- =========================================

CREATE TABLE EXAMS(
    EXAM_ID INT PRIMARY KEY,
    STUDENT_ID INT,
    COURSE_ID INT,

    FOREIGN KEY(STUDENT_ID)
    REFERENCES STUDENTS(STUDENT_ID),

    FOREIGN KEY(COURSE_ID)
    REFERENCES COURSES(COURSE_ID)
);

-- =========================================
-- INSERT STUDENTS
-- =========================================

INSERT INTO STUDENTS VALUES
(1,'AARAV PATIL','9876543210','AARAV@GMAIL.COM','PUNE'),
(2,'SNEHA KULKARNI','9876543211','SNEHA@GMAIL.COM','MUMBAI'),
(3,'ROHAN DESHMUKH','9876543212','ROHAN@GMAIL.COM','NASHIK'),
(4,'PRIYA JADHAV','9876543213','PRIYA@GMAIL.COM','NAGPUR'),
(5,'OMKAR SHINDE','9876543214','OMKAR@GMAIL.COM','AURANGABAD'),
(6,'NEHA JOSHI','9876543215','NEHA@GMAIL.COM','KOLHAPUR'),
(7,'ADITYA PAWAR','9876543216','ADITYA@GMAIL.COM','SATARA'),
(8,'KAVYA MORE','9876543217','KAVYA@GMAIL.COM','SOLAPUR'),
(9,'RAHUL CHAVAN','9876543218','RAHUL@GMAIL.COM','AHMEDNAGAR'),
(10,'POOJA MANE','9876543219','POOJA@GMAIL.COM','THANE');

-- =========================================
-- INSERT COURSES
-- =========================================

INSERT INTO COURSES VALUES
(101,'JAVA FULL STACK',6,45000),
(102,'PYTHON DEVELOPMENT',5,40000),
(103,'DATA SCIENCE',8,60000);

-- =========================================
-- INSERT TRAINERS
-- =========================================

INSERT INTO TRAINERS VALUES
(201,'AMIT SHARMA','JAVA'),
(202,'NEHA VERMA','PYTHON'),
(203,'RAJ MEHTA','DATA SCIENCE');

-- =========================================
-- INSERT BATCHES
-- ONE COURSE → MANY BATCHES
-- =========================================

INSERT INTO BATCHES VALUES
(301,101,201),
(302,101,201),
(303,102,202),
(304,102,202),
(305,103,203);

-- =========================================
-- INSERT ENROLLMENTS
-- ONE BATCH → MANY STUDENTS
-- =========================================

INSERT INTO ENROLLMENTS VALUES
(401,1,301),
(402,2,301),
(403,3,302),
(404,4,302),
(405,5,303),
(406,6,303),
(407,7,304),
(408,8,304),
(409,9,305),
(410,10,305);

-- =========================================
-- INSERT FEES
-- ONE STUDENT → MANY PAYMENTS
-- =========================================

INSERT INTO FEES VALUES
(501,1,25000),
(502,1,20000),

(503,2,20000),
(504,2,25000),

(505,3,30000),
(506,3,30000),

(507,4,25000),
(508,4,30000);

-- =========================================
-- INSERT EXAMS
-- ONE COURSE → MANY EXAMS
-- =========================================

INSERT INTO EXAMS VALUES
(601,1,101),
(602,2,101),
(603,3,101),
(604,4,102),
(605,5,102),
(606,6,102),
(607,7,103),
(608,8,103),
(609,9,103),
(610,10,103);

-- =========================================
-- DISPLAY TABLES
-- =========================================

SELECT * FROM STUDENTS;
SELECT * FROM COURSES;
SELECT * FROM TRAINERS;
SELECT * FROM BATCHES;
SELECT * FROM ENROLLMENTS;
SELECT * FROM FEES;
SELECT * FROM EXAMS;

--COMPLEX JOIN QUERRIES

------------------------------------------------------------
-- 1) FIND COURSE HAVING MAXIMUM STUDENTS ENROLLED
------------------------------------------------------------

SELECT C.COURSE_NAME, COUNT(E.STUDENT_ID) AS TOTAL_STUDENTS
FROM ENROLLMENTS E
JOIN BATCHES B
ON E.BATCH_ID = B.BATCH_ID
JOIN COURSES C
ON B.COURSE_ID = C.COURSE_ID
GROUP BY C.COURSE_NAME
HAVING COUNT(E.STUDENT_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(E.STUDENT_ID) CNT
FROM ENROLLMENTS E
JOIN BATCHES B
ON E.BATCH_ID=B.BATCH_ID
JOIN COURSES C
ON B.COURSE_ID=C.COURSE_ID
GROUP BY C.COURSE_NAME
) X
);

------------------------------------------------------------
-- 2) FIND COURSE HAVING MINIMUM STUDENTS ENROLLED
------------------------------------------------------------

SELECT C.COURSE_NAME,COUNT(E.STUDENT_ID)
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY C.COURSE_NAME
HAVING COUNT(E.STUDENT_ID)=
(
SELECT MIN(CNT)
FROM
(
SELECT COUNT(E.STUDENT_ID) CNT
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY C.COURSE_NAME
) X
);

------------------------------------------------------------
-- 3) DISPLAY BATCH HAVING MAXIMUM STUDENTS
------------------------------------------------------------

SELECT B.BATCH_ID,COUNT(E.STUDENT_ID)
FROM BATCHES B
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY B.BATCH_ID
HAVING COUNT(E.STUDENT_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(STUDENT_ID) CNT
FROM ENROLLMENTS
GROUP BY BATCH_ID
)X
);

------------------------------------------------------------
-- 4) SHOW TRAINER HANDLING MAXIMUM BATCHES
------------------------------------------------------------

SELECT T.TRAINER_NAME,COUNT(B.BATCH_ID)
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
GROUP BY T.TRAINER_NAME
HAVING COUNT(B.BATCH_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(BATCH_ID) CNT
FROM BATCHES
GROUP BY TRAINER_ID
)X
);

------------------------------------------------------------
-- 5) FIND TRAINER TEACHING MAXIMUM STUDENTS
------------------------------------------------------------

SELECT T.TRAINER_NAME,COUNT(E.STUDENT_ID)
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY T.TRAINER_NAME
HAVING COUNT(E.STUDENT_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(E.STUDENT_ID) CNT
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY T.TRAINER_NAME
)X
);

------------------------------------------------------------
-- 6) DISPLAY CITY HAVING MAXIMUM STUDENTS
------------------------------------------------------------

SELECT CITY,COUNT(STUDENT_ID)
FROM STUDENTS
GROUP BY CITY
HAVING COUNT(STUDENT_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(STUDENT_ID) CNT
FROM STUDENTS
GROUP BY CITY
)X
);

------------------------------------------------------------
-- 7) SHOW STUDENT WHO PAID HIGHEST FEES
------------------------------------------------------------

SELECT S.STUDENT_NAME,F.AMOUNT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
WHERE F.AMOUNT=
(
SELECT MAX(AMOUNT)
FROM FEES
);

------------------------------------------------------------
-- 8) SHOW STUDENT WHO PAID MINIMUM FEES
------------------------------------------------------------

SELECT S.STUDENT_NAME,F.AMOUNT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
WHERE F.AMOUNT=
(
SELECT MIN(AMOUNT)
FROM FEES
);

------------------------------------------------------------
-- 9) DISPLAY COURSE GENERATING HIGHEST REVENUE
------------------------------------------------------------

SELECT C.COURSE_NAME,SUM(F.AMOUNT)
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY C.COURSE_NAME
HAVING SUM(F.AMOUNT)=
(
SELECT MAX(TOTAL)
FROM
(
SELECT SUM(F.AMOUNT) TOTAL
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY C.COURSE_NAME
)X
);

------------------------------------------------------------
-- 10) FIND BATCH GENERATING HIGHEST REVENUE
------------------------------------------------------------

SELECT B.BATCH_ID,SUM(F.AMOUNT)
FROM BATCHES B
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY B.BATCH_ID
HAVING SUM(F.AMOUNT)=
(
SELECT MAX(TOTAL)
FROM
(
SELECT SUM(F.AMOUNT) TOTAL
FROM BATCHES B
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY B.BATCH_ID
)X
);

------------------------------------------------------------
-- 11) SHOW TRAINER TEACHING MOST EXPENSIVE COURSE
------------------------------------------------------------

SELECT T.TRAINER_NAME,C.COURSE_NAME,C.FEES
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
JOIN COURSES C
ON B.COURSE_ID=C.COURSE_ID
WHERE C.FEES=
(
SELECT MAX(FEES)
FROM COURSES
);

------------------------------------------------------------
-- 12) DISPLAY STUDENT ENROLLED IN MAXIMUM BATCHES
------------------------------------------------------------

SELECT S.STUDENT_NAME,COUNT(E.BATCH_ID)
FROM STUDENTS S
JOIN ENROLLMENTS E
ON S.STUDENT_ID=E.STUDENT_ID
GROUP BY S.STUDENT_NAME
HAVING COUNT(E.BATCH_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(BATCH_ID) CNT
FROM ENROLLMENTS
GROUP BY STUDENT_ID
)X
);

------------------------------------------------------------
-- 13) FIND COURSE HAVING HIGHEST FEES
------------------------------------------------------------

SELECT COURSE_NAME,FEES
FROM COURSES
WHERE FEES=
(
SELECT MAX(FEES)
FROM COURSES
);

------------------------------------------------------------
-- 14) FIND COURSE HAVING LOWEST FEES
------------------------------------------------------------

SELECT COURSE_NAME,FEES
FROM COURSES
WHERE FEES=
(
SELECT MIN(FEES)
FROM COURSES
);

------------------------------------------------------------
-- 15) SHOW CITY-WISE TOTAL FEE COLLECTION
------------------------------------------------------------

SELECT S.CITY,SUM(F.AMOUNT)
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
GROUP BY S.CITY;

------------------------------------------------------------
-- 16) DISPLAY STUDENTS WHO APPEARED FOR MAXIMUM EXAMS
------------------------------------------------------------

SELECT S.STUDENT_NAME,COUNT(E.EXAM_ID)
FROM STUDENTS S
JOIN EXAMS E
ON S.STUDENT_ID=E.STUDENT_ID
GROUP BY S.STUDENT_NAME
HAVING COUNT(E.EXAM_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(EXAM_ID) CNT
FROM EXAMS
GROUP BY STUDENT_ID
)X
);

------------------------------------------------------------
-- 17) SHOW COURSE WITH MAXIMUM EXAMS CONDUCTED
------------------------------------------------------------

SELECT C.COURSE_NAME,COUNT(E.EXAM_ID)
FROM COURSES C
JOIN EXAMS E
ON C.COURSE_ID=E.COURSE_ID
GROUP BY C.COURSE_NAME
HAVING COUNT(E.EXAM_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(EXAM_ID) CNT
FROM EXAMS
GROUP BY COURSE_ID
)X
);

------------------------------------------------------------
-- 18) DISPLAY TRAINERS NOT ASSIGNED TO ANY BATCH
------------------------------------------------------------

SELECT TRAINER_NAME
FROM TRAINERS
WHERE TRAINER_ID NOT IN
(
SELECT TRAINER_ID
FROM BATCHES
);

------------------------------------------------------------
-- 19) SHOW STUDENTS NOT ENROLLED IN ANY BATCH
------------------------------------------------------------

SELECT STUDENT_NAME
FROM STUDENTS
WHERE STUDENT_ID NOT IN
(
SELECT STUDENT_ID
FROM ENROLLMENTS
);

------------------------------------------------------------
-- 20) FIND BATCHES WITHOUT STUDENTS
------------------------------------------------------------

SELECT BATCH_ID
FROM BATCHES
WHERE BATCH_ID NOT IN
(
SELECT BATCH_ID
FROM ENROLLMENTS
);

------------------------------------------------------------
-- 21) DISPLAY STUDENTS WHO HAVE NOT PAID FEES
------------------------------------------------------------

SELECT STUDENT_NAME
FROM STUDENTS
WHERE STUDENT_ID NOT IN
(
SELECT STUDENT_ID
FROM FEES
);

------------------------------------------------------------
-- 22) SHOW STUDENTS WHO PAID MORE THAN AVERAGE AMOUNT
------------------------------------------------------------

SELECT S.STUDENT_NAME,F.AMOUNT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
WHERE F.AMOUNT>
(
SELECT AVG(AMOUNT)
FROM FEES
);

------------------------------------------------------------
-- 23) DISPLAY COURSES HAVING FEES GREATER THAN AVERAGE FEES
------------------------------------------------------------

SELECT COURSE_NAME,FEES
FROM COURSES
WHERE FEES>
(
SELECT AVG(FEES)
FROM COURSES
);

------------------------------------------------------------
-- 24) FIND SECOND HIGHEST COURSE FEES
------------------------------------------------------------

SELECT MAX(FEES) AS SECOND_HIGHEST_FEES
FROM COURSES
WHERE FEES<
(
SELECT MAX(FEES)
FROM COURSES
);

------------------------------------------------------------
-- 25) SHOW SECOND HIGHEST PAYMENT AMOUNT
------------------------------------------------------------

SELECT MAX(AMOUNT) AS SECOND_HIGHEST_PAYMENT
FROM FEES
WHERE AMOUNT<
(
SELECT MAX(AMOUNT)
FROM FEES
);

------------------------------------------------------------
-- 26) DISPLAY TRAINER HANDLING MORE THAN ONE BATCH
------------------------------------------------------------

SELECT T.TRAINER_NAME,
COUNT(B.BATCH_ID) AS TOTAL_BATCHES
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
GROUP BY T.TRAINER_NAME
HAVING COUNT(B.BATCH_ID)>1;

------------------------------------------------------------
-- 27) SHOW COURSES HAVING MORE THAN ONE BATCH
------------------------------------------------------------

SELECT C.COURSE_NAME,
COUNT(B.BATCH_ID) AS TOTAL_BATCHES
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
GROUP BY C.COURSE_NAME
HAVING COUNT(B.BATCH_ID)>1;

------------------------------------------------------------
-- 28) FIND STUDENTS ENROLLED IN SQL SERVER COURSE
------------------------------------------------------------

SELECT S.STUDENT_NAME
FROM STUDENTS S
JOIN ENROLLMENTS E
ON S.STUDENT_ID=E.STUDENT_ID
JOIN BATCHES B
ON E.BATCH_ID=B.BATCH_ID
JOIN COURSES C
ON B.COURSE_ID=C.COURSE_ID
WHERE C.COURSE_NAME='SQL SERVER';

------------------------------------------------------------
-- 29) DISPLAY TRAINER NAMES TEACHING COURSE ID 101
------------------------------------------------------------

SELECT T.TRAINER_NAME
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
WHERE B.COURSE_ID=101;

------------------------------------------------------------
-- 30) SHOW TOTAL STUDENTS COURSE-WISE
------------------------------------------------------------

SELECT C.COURSE_NAME,
COUNT(E.STUDENT_ID) AS TOTAL_STUDENTS
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY C.COURSE_NAME;

------------------------------------------------------------
-- 31) DISPLAY TOTAL STUDENTS BATCH-WISE
------------------------------------------------------------

SELECT B.BATCH_ID,
COUNT(E.STUDENT_ID) AS TOTAL_STUDENTS
FROM BATCHES B
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY B.BATCH_ID;

------------------------------------------------------------
-- 32) FIND AVERAGE FEES COURSE-WISE
------------------------------------------------------------

SELECT COURSE_NAME,
AVG(FEES) AS AVERAGE_FEES
FROM COURSES
GROUP BY COURSE_NAME;

------------------------------------------------------------
-- 33) SHOW MAXIMUM PAYMENT CITY-WISE
------------------------------------------------------------

SELECT S.CITY,
MAX(F.AMOUNT) AS MAX_PAYMENT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
GROUP BY S.CITY;

------------------------------------------------------------
-- 34) DISPLAY TOTAL REVENUE GENERATED BY EACH COURSE
------------------------------------------------------------

SELECT C.COURSE_NAME,
SUM(F.AMOUNT) AS TOTAL_REVENUE
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY C.COURSE_NAME;

------------------------------------------------------------
-- 35) FIND COURSE HAVING LEAST REVENUE
------------------------------------------------------------

SELECT C.COURSE_NAME,
SUM(F.AMOUNT) AS REVENUE
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY C.COURSE_NAME
HAVING SUM(F.AMOUNT)=
(
SELECT MIN(TOTAL)
FROM
(
SELECT SUM(F.AMOUNT) TOTAL
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
JOIN FEES F
ON E.STUDENT_ID=F.STUDENT_ID
GROUP BY C.COURSE_NAME
)X
);

------------------------------------------------------------
-- 36) DISPLAY STUDENT NAME WITH COURSE NAME
------------------------------------------------------------

SELECT S.STUDENT_NAME,
C.COURSE_NAME
FROM STUDENTS S
JOIN ENROLLMENTS E
ON S.STUDENT_ID=E.STUDENT_ID
JOIN BATCHES B
ON E.BATCH_ID=B.BATCH_ID
JOIN COURSES C
ON B.COURSE_ID=C.COURSE_ID;

------------------------------------------------------------
-- 37) SHOW STUDENT, BATCH AND TRAINER DETAILS
------------------------------------------------------------

SELECT S.STUDENT_NAME,
B.BATCH_ID,
T.TRAINER_NAME
FROM STUDENTS S
JOIN ENROLLMENTS E
ON S.STUDENT_ID=E.STUDENT_ID
JOIN BATCHES B
ON E.BATCH_ID=B.BATCH_ID
JOIN TRAINERS T
ON B.TRAINER_ID=T.TRAINER_ID;

------------------------------------------------------------
-- 38) DISPLAY ALL STUDENTS APPEARING FOR SQL SERVER EXAM
------------------------------------------------------------

SELECT S.STUDENT_NAME,
C.COURSE_NAME
FROM STUDENTS S
JOIN EXAMS E
ON S.STUDENT_ID=E.STUDENT_ID
JOIN COURSES C
ON E.COURSE_ID=C.COURSE_ID
WHERE C.COURSE_NAME='SQL SERVER';

------------------------------------------------------------
-- 39) FIND TRAINER TEACHING MAXIMUM COURSES
------------------------------------------------------------

SELECT T.TRAINER_NAME,
COUNT(B.COURSE_ID) TOTAL_COURSES
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
GROUP BY T.TRAINER_NAME
HAVING COUNT(B.COURSE_ID)=
(
SELECT MAX(CNT)
FROM
(
SELECT COUNT(COURSE_ID) CNT
FROM BATCHES
GROUP BY TRAINER_ID
)X
);

------------------------------------------------------------
-- 40) SHOW COURSE DURATION-WISE STUDENT COUNT
------------------------------------------------------------

SELECT C.DURATION_MONTHS,
COUNT(E.STUDENT_ID) TOTAL_STUDENTS
FROM COURSES C
JOIN BATCHES B
ON C.COURSE_ID=B.COURSE_ID
JOIN ENROLLMENTS E
ON B.BATCH_ID=E.BATCH_ID
GROUP BY C.DURATION_MONTHS;

------------------------------------------------------------
-- 41) DISPLAY CITY-WISE AVERAGE FEE PAYMENT
------------------------------------------------------------

SELECT S.CITY,
AVG(F.AMOUNT) AS AVERAGE_PAYMENT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
GROUP BY S.CITY;

------------------------------------------------------------
-- 42) SHOW TRAINER SPECIALIZATION-WISE BATCH COUNT
------------------------------------------------------------

SELECT T.SPECIALIZATION,
COUNT(B.BATCH_ID) AS BATCH_COUNT
FROM TRAINERS T
JOIN BATCHES B
ON T.TRAINER_ID=B.TRAINER_ID
GROUP BY T.SPECIALIZATION;

------------------------------------------------------------
-- 43) FIND STUDENT WHO APPEARED IN MULTIPLE EXAMS
------------------------------------------------------------

SELECT S.STUDENT_NAME,
COUNT(E.EXAM_ID) TOTAL_EXAMS
FROM STUDENTS S
JOIN EXAMS E
ON S.STUDENT_ID=E.STUDENT_ID
GROUP BY S.STUDENT_NAME
HAVING COUNT(E.EXAM_ID)>1;

------------------------------------------------------------
-- 44) DISPLAY COURSES WITHOUT EXAMS
------------------------------------------------------------

SELECT C.COURSE_NAME
FROM COURSES C
LEFT JOIN EXAMS E
ON C.COURSE_ID=E.COURSE_ID
WHERE E.EXAM_ID IS NULL;

------------------------------------------------------------
-- 45) SHOW STUDENTS WHOSE NAME STARTS WITH A
------------------------------------------------------------

SELECT *
FROM STUDENTS
WHERE STUDENT_NAME LIKE 'A%';

------------------------------------------------------------
-- 46) DISPLAY TRAINER NAMES ENDING WITH K
------------------------------------------------------------

SELECT *
FROM TRAINERS
WHERE TRAINER_NAME LIKE '%K';

------------------------------------------------------------
-- 47) SHOW COURSES CONTAINING WORD SQL
------------------------------------------------------------

SELECT *
FROM COURSES
WHERE COURSE_NAME LIKE '%SQL%';

------------------------------------------------------------
-- 48) FIND STUDENTS FROM PUNE CITY
------------------------------------------------------------

SELECT *
FROM STUDENTS
WHERE CITY='PUNE';

------------------------------------------------------------
-- 49) DISPLAY STUDENTS WHOSE FEE IS ABOVE AVERAGE
------------------------------------------------------------

SELECT S.STUDENT_NAME,
F.AMOUNT
FROM STUDENTS S
JOIN FEES F
ON S.STUDENT_ID=F.STUDENT_ID
WHERE F.AMOUNT>
(
SELECT AVG(AMOUNT)
FROM FEES
);

------------------------------------------------------------
-- 50) FIND MAXIMUM ENROLLMENT COUNT AMONG ALL BATCHES
------------------------------------------------------------

SELECT MAX(STUDENT_COUNT) AS MAX_ENROLLMENT
FROM
(
SELECT COUNT(STUDENT_ID) AS STUDENT_COUNT
FROM ENROLLMENTS
GROUP BY BATCH_ID
);