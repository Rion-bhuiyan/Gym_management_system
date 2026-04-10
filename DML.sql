/*

					SQL Project Name : GYM Management System(GMS)
						Trainee Name : Al Arafat Bhuiyan  
						  Trainee ID : 1294365      
						    Batch ID : WADA/PNTL-M/69/01
 --------------------------------------------------------------------------------
Table of Contents: DML
			 => SECTION 01: INSERT DATA USING INSERT INTO KEYWORD		
             => SECTION 02: RETRIEVE DATA USING VIEW
             => SECTION 03: INSERT DATA THROUGH STORED PROCEDURE
             => SECTION 04: RETRIEVE DATA USING USER-DEFINED FUNCTIONS (UDF)   										
             => SECTION 05: USING AN INDEX			
			    SECTION 07: QUERY
                SUB SECTION => 6.01 : SELECT FROM TABLE
				SUB SECTION => 6.02 : SELECT FROM VIEW
				SUB SECTION => 6.03 : SELECT INTO
				SUB SECTION => 6.04 : IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
				SUB SECTION => 6.05 : INNER JOIN WITH GROUP BY CLAUSE
				SUB SECTION => 6.06 : OUTER JOIN
				SUB SECTION => 6.07 : CROSS JOIN
				SUB SECTION => 6.08 : TOP CLAUSE WITH TIES
				SUB SECTION => 6.09 : DISTINCT
				SUB SECTION => 6.10 : COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR
				SUB SECTION => 6.11 : LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
				SUB SECTION => 6.12 : OFFSET FETCH
				SUB SECTION => 6.13 : UNION
				SUB SECTION => 6.14 : EXCEPT INTERSECT
				SUB SECTION => 6.15 : AGGREGATE FUNCTIONS
				SUB SECTION => 6.16 : GROUP BY & HAVING CLAUSE
				SUB SECTION => 6.17 : ROLLUP & CUBE OPERATOR
				SUB SECTION => 6.18 : GROUPING SETS
				SUB SECTION => 6.19 : SUB-QUERIES (INNER, CORRELATED)
				SUB SECTION => 6.20 : EXISTS
				SUB SECTION => 6.21 : CTE
				SUB SECTION => 6.22 : BUILT IN FUNCTION
				SUB SECTION => 6.23 : CASE
				SUB SECTION => 6.24 : IIF
				SUB SECTION => 6.25 : COALESCE & ISNULL
				SUB SECTION => 6.26 : WHILE
				SUB SECTION => 6.27 : GROPING FUNCTION
				SUB SECTION => 6.28 : RANKING FUNCTION
				SUB SECTION => 6.29 : IF ELSE & PRINT
				SUB SECTION => 6.30 : TRY CATCH
				SUB SECTION => 6.31 : GOTO
				SUB SECTION => 6.32 : WAITFOR
				SUB SECTION => 6.33 : sp_helptext
				SUB SECTION => 6.34 : TRANSACTION WITH SAVE POINT	
*/
USE GMSDB;
GO
/*
==============================  SECTION 01  ==============================
				 INSERT DATA USING INSERT INTO KEYWORD	
==========================================================================
*/
-- Employee table insert
/* STEP 1: Purono data remove kora ebong ID reset kora 
Order thik rakha hoyeche jate foreign key error na ashe
*/
DELETE FROM Payment;
DELETE FROM Attendance;
DELETE FROM Subscription;
DELETE FROM VIPSubscription;
DELETE FROM Member;
DELETE FROM Employee;
DELETE FROM Package;
DELETE FROM Discount;

DBCC CHECKIDENT ('Employee', RESEED, 0);
DBCC CHECKIDENT ('Member', RESEED, 0);
DBCC CHECKIDENT ('Package', RESEED, 0);
DBCC CHECKIDENT ('Discount', RESEED, 0);
DBCC CHECKIDENT ('Subscription', RESEED, 0);
DBCC CHECKIDENT ('Attendance', RESEED, 0);
DBCC CHECKIDENT ('VIPSubscription', RESEED, 0);
DBCC CHECKIDENT ('Payment', RESEED, 0);
GO

/* STEP 2: Basic Configuration */
INSERT INTO Package (PackageName, Price, DurationMonths)
VALUES ('Silver', 2000, 1), ('Gold', 5500, 3), ('Platinum', 10000, 6), ('Diamond', 25000, 12);

INSERT INTO Discount (DiscountName, DiscountPercent)
VALUES ('New Year', 10.00), ('Student', 15.00), ('Festival', 20.00), ('VIP', 25.00);
GO

/* STEP 3: Employees */
INSERT INTO Employee ([Name], [Role], Phone, Email, [Address], City, DoB, Gender, Salary)
VALUES 
('Karim Ahmed','Receptionist','01711000001','karim@email.com','Gulshan','DHK','1990-03-10','Male',25000),
('Rahim Uddin','Trainer','01711000002','rahim@email.com','Dhanmondi','DHK','1985-05-12','Male',45000),
('Mina Akter','Trainer','01711000003','mina@email.com','Uttara','DHK','1992-09-20','Female',40000);
GO

/* STEP 4: Member Table (Puro 50 Jon) */
INSERT INTO Member ([Name], Phone, Email, [Address], City, JoinDate, Shift, DoB, Gender)
VALUES 
('Rahim Uddin','01710000001','rahim1@email.com','Dhanmondi','DHK','2023-01-05','Morning','2003-04-12','Male'),
('Karim Ahmed','01710000002','karim2@email.com','Gulshan','DHK','2023-02-10','Evening','2003-05-20','Male'),
('Sabina Sultana','01710000003','sabina3@email.com','Banani','DHK','2023-03-15','Morning','2003-06-15','Female'),
('Tanvir Alam','01710000004','tanvir4@email.com','Mirpur','DHK','2023-04-01','Evening','2003-07-07','Male'),
('Mina Akter','01710000005','mina5@email.com','Uttara','DHK','2023-01-22','Morning','2003-08-09','Female'),
('Imran Hossain','01710000006','imran6@email.com','Mohakhali','DHK','2023-02-14','Evening','2003-09-02','Male'),
('Rina Begum','01710000007','rina7@email.com','Motijheel','DHK','2023-03-18','Morning','2003-10-11','Female'),
('Arif Chowdhury','01710000008','arif8@email.com','Dhanmondi','DHK','2023-04-12','Evening','2003-11-01','Male'),
('Fariha Akter','01710000009','fariha9@email.com','Gulshan','DHK','2023-02-05','Morning','2003-12-05','Female'),
('Sajib Rahman','01710000010','sajib10@email.com','Banani','DHK','2023-03-23','Evening','2003-01-12','Male'),
('Lina Ahmed','01710000011','lina11@email.com','Mirpur','DHK','2023-04-06','Morning','2006-04-04','Female'),
('Hasan Mia','01710000012','hasan12@email.com','Uttara','DHK','2023-01-30','Evening','2006-06-06','Male'),
('Fatima Khatun','01710000013','fatima13@email.com','Mohakhali','DHK','2023-02-25','Morning','2006-08-08','Female'),
('Tanvir Hossain','01710000014','tanvir14@email.com','Motijheel','DHK','2023-03-12','Evening','2006-09-09','Male'),
('Mimi Akter','01710000015','mimi15@email.com','Dhanmondi','DHK','2023-04-01','Morning','2006-03-03','Female'),
('Arman Islam','01710000016','arman16@email.com','Gulshan','DHK','2023-01-18','Evening','2006-10-10','Male'),
('Rokeya Sultana','01710000017','rokeya17@email.com','Banani','DHK','2023-02-20','Morning','2006-12-12','Female'),
('Shakil Rahman','01710000018','shakil18@email.com','Mirpur','DHK','2023-03-15','Evening','2006-11-11','Male'),
('Nahida Akter','01710000019','nahida19@email.com','Uttara','DHK','2023-04-03','Morning','2006-07-07','Female'),
('Jahid Hasan','01710000020','jahid20@email.com','Mohakhali','DHK','2023-01-09','Evening','2006-05-05','Male'),
('Rakib Chowdhury','01710000021','rakib21@email.com','Motijheel','DHK','1995-02-10','Morning','1995-02-10','Male'),
('Sadia Rahman','01710000022','sadia22@email.com','Dhanmondi','DHK','1995-03-12','Evening','1995-03-12','Female'),
('Munna Hossain','01710000023','munna23@email.com','Gulshan','DHK','1995-04-14','Morning','1995-04-14','Male'),
('Nabila Akter','01710000024','nabila24@email.com','Banani','DHK','1995-05-16','Evening','1995-05-16','Female'),
('Tariq Alam','01710000025','tariq25@email.com','Mirpur','DHK','1995-06-18','Morning','1995-06-18','Male'),
('Rita Sultana','01710000026','rita26@email.com','Uttara','DHK','1995-07-20','Evening','1995-07-20','Female'),
('Fahim Uddin','01710000027','fahim27@email.com','Mohakhali','DHK','1995-08-22','Morning','1995-08-22','Male'),
('Rumana Akter','01710000028','rumana28@email.com','Motijheel','DHK','1995-09-24','Evening','1995-09-24','Female'),
('Arman Hossain','01710000029','arman29@email.com','Dhanmondi','DHK','1995-10-26','Morning','1995-10-26','Male'),
('Shabnam Sultana','01710000030','shabnam30@email.com','Gulshan','DHK','1995-11-28','Evening','1995-11-28','Female'),
('Hasib Rahman','01710000031','hasib31@email.com','Banani','DHK','1980-12-30','Morning','1980-12-30','Male'),
('Nusrat Akter','01710000032','nusrat32@email.com','Mirpur','DHK','1980-01-02','Evening','1980-01-02','Female'),
('Sabbir Alam','01710000033','sabbir33@email.com','Uttara','DHK','1980-02-04','Morning','1980-02-04','Male'),
('Farhana Sultana','01710000034','farhana34@email.com','Mohakhali','DHK','1980-03-06','Evening','1980-03-06','Female'),
('Rakib Hossain','01710000035','rakib35@email.com','Motijheel','DHK','1980-04-08','Morning','1980-04-08','Male'),
('Ritu Akter','01710000036','ritu36@email.com','Dhanmondi','DHK','2007-05-10','Evening','2007-05-10','Female'),
('Sohan Uddin','01710000037','sohan37@email.com','Gulshan','DHK','2007-06-12','Morning','2007-06-12','Male'),
('Rokeya Akter','01710000038','rok38@email.com','Banani','DHK','2007-07-14','Evening','2007-07-14','Female'),
('Faisal Rahman','01710000039','faisal39@email.com','Mirpur','DHK','2007-08-16','Morning','2007-08-16','Male'),
('Sumaiya Akter','01710000040','sumaiya40@email.com','Uttara','DHK','2007-09-18','Evening','2007-09-18','Female'),
('Nazim Hossain','01710000041','nazim41@email.com','Mohakhali','DHK','2001-10-20','Morning','2001-10-20','Male'),
('Tania Sultana','01710000042','tania42@email.com','Motijheel','DHK','2001-11-22','Evening','2001-11-22','Female'),
('Rasel Uddin','01710000043','rasel43@email.com','Dhanmondi','DHK','2001-12-24','Morning','2001-12-24','Male'),
('Shaila Akter','01710000044','shaila44@email.com','Gulshan','DHK','2001-01-26','Evening','2001-01-26','Female'),
('Imtiaz Rahman','01710000045','imtiaz45@email.com','Banani','DHK','2001-01-26','Morning','2001-01-26','Male'),
('Adnan Sami','01710000046','adnan46@email.com','Mirpur','DHK','2023-05-10','Morning','1998-02-15','Male'),
('Jannat Ara','01710000047','jannat47@email.com','Uttara','DHK','2023-06-12','Evening','1999-04-20','Female'),
('Sabbir Khan','01710000048','sabbir48@email.com','Mohakhali','DHK','2023-07-15','Morning','1995-10-05','Male'),
('Nusrat Jahan','01710000049','nusrat49@email.com','Gulshan','DHK','2023-08-20','Evening','2000-01-01','Female'),
('Mahin Islam','01710000050','mahin50@email.com','Banani','DHK','2023-09-25','Morning','1997-12-12','Male');
GO

/* STEP 5: Subscriptions */
INSERT INTO Subscription (MemberID, PackageID, DiscountID, StartDate, EndDate)
VALUES
(1, 1, 1, '2025-12-01', '2026-01-01'),
(2, 2, 2, '2025-12-03', '2026-03-03'),
(3, 3, NULL, '2025-12-05', '2026-06-05'),
(4, 4, 1, '2025-12-07', '2026-12-07'),
(35, 3, 2, '2026-02-07', '2026-08-07');
GO

/* STEP 6: Attendance Table (Error free because Member 1-50 exists) */
INSERT INTO Attendance (MemberID, AttendanceDate, [Status], CheckInTime, CheckOutTime) VALUES
(1, '2025-12-01', 'Present', '08:00', '10:00'),
(2, '2025-12-01', 'Present', '08:10', '10:10'),
(45, '2025-12-01', 'Absent', NULL, NULL),
(46, '2025-12-01', 'Present', '08:00', '10:00'),
(47, '2025-12-01', 'Present', '08:10', '10:10'),
(48, '2025-12-01', 'Absent', NULL, NULL),
(49, '2025-12-01', 'Present', '08:05', '10:05'),
(50, '2025-12-01', 'Present', '08:15', '10:15');
GO

/* STEP 7: VIP Subscriptions */
INSERT INTO VIPSubscription (MemberID, PackageID, VIPLevel, StartDate, EndDate)
VALUES
(36, 1, 'Gold', '2025-12-01', '2026-05-31'),
(50, 4, 'Diamond', '2025-12-15', '2026-12-14');
GO

/* STEP 8: Payments */
INSERT INTO Payment (SubscriptionID, VIPSubscriptionID, Amount, PaymentDate, PaymentMethod) VALUES
(1, NULL, 2000, '2025-12-01', 'Cash'),
(2, NULL, 5500, '2025-12-02', 'bKash'),
(NULL, 1, 2000, '2025-12-05', 'Cash');
GO
/*
==============================  SECTION 02  ==============================
				 SECTION 02: RETRIEVE DATA USING VIEW	
==========================================================================
*/
if OBJECT_ID('newviewData','V') is NOT NULL
Drop view newviewData
Go
Create view newviewData
As
Select MemberID,[Name],Phone, [Address],City,[Shift], DoB, Gender 
from Member
Go
Select * from  newviewData
Go
/*
==============================  SECTION 03  ==============================
				 INSERT DATA THROUGH STORED PROCEDURE	
==========================================================================
*/
-- Safe Stored Procedure (No Duplicate, No Error)
-- Drop procedure if it already exists
-- Drop procedure if exists
IF OBJECT_ID('anotherProcedure','P') IS NOT NULL
    DROP PROCEDURE anotherProcedure;
GO

-- Create procedure
CREATE PROCEDURE anotherProcedure
    @NAME    NVARCHAR(50),
    @PHONE   NVARCHAR(20),
    @EMAIL   NVARCHAR(30),
    @ADDRESS NVARCHAR(50),
    @CITY    NVARCHAR(30),
    @SHIFT   NVARCHAR(10),
    @DOB     DATE,
    @GENDER  NVARCHAR(10)
AS
BEGIN
    -- Check if the email already exists
    IF NOT EXISTS(SELECT 1 FROM [Member] WHERE Email = @EMAIL)
    BEGIN
        -- Insert new member with current date as JoinDate
        INSERT INTO Member ([Name], [Phone], [Email], [Address], [City], [JoinDate], [Shift], [DoB], [Gender])
        VALUES (@NAME, @PHONE, @EMAIL, @ADDRESS, @CITY, GETDATE(), @SHIFT, @DOB, @GENDER)
    END
END
GO

/*
==============================  SECTION 04  ==============================
		 RETRIEVE DATA USING USER-DEFINED FUNCTIONS (UDF)	
==========================================================================
*/
-- Drop function if exists 
IF OBJECT_ID('dbo.fn_GetAge', 'FN') IS NOT NULL
    DROP FUNCTION dbo.fn_GetAge;
GO

-- Create scalar function
CREATE FUNCTION dbo.fn_GetAge(@DoB DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(YEAR, @DoB, GETDATE())
END
GO

-- Data retrieve using the function
SELECT Name, DoB, dbo.fn_GetAge(DoB) AS Age
FROM Member;
GO


-- Drop function if exists
DROP FUNCTION IF EXISTS dbo.fn_GetMembersByCity;
GO

CREATE FUNCTION dbo.fn_GetMembersByCity(@City NVARCHAR(50))
RETURNS TABLE
AS
RETURN
(
    SELECT MemberID, Name, Phone, Email, City
    FROM Member
    WHERE City = @City
);
GO

-- Data retrieve using the function
SELECT *
FROM dbo.fn_GetMembersByCity('DHK');
GO
/*
==============================  SECTION 05  ==============================
		                     USING AN INDEX		
==========================================================================
*/

-- Usually, clustered index already exists on primary key
-- Clustered index on MemberID is auto if MemberID is PK

--NonClustered Index

-- Non-clustered index on Email
IF NOT EXISTS (SELECT 1 FROM sys.indexes 
               WHERE name = 'idx_Member_Email' 
                 AND object_id = OBJECT_ID('dbo.Member'))
BEGIN
    CREATE NONCLUSTERED INDEX idx_Member_Email
    ON dbo.Member(Email);
END
GO

-- Non-clustered index on City + Shift
IF NOT EXISTS (SELECT 1 FROM sys.indexes 
               WHERE name = 'idx_Member_City_Shift' 
                 AND object_id = OBJECT_ID('dbo.Member'))
BEGIN
    CREATE NONCLUSTERED INDEX idx_Member_City_Shift
    ON dbo.Member(City, Shift);
END
GO
/*
==============================  SECTION 06  ==============================
								QUERY
==========================================================================
*/
-- 6.01 : SELECT FROM TABLE
SELECT * FROM Member;
SELECT Name, Email, City FROM Member;
Go
--6.02 : SELECT FROM VIEW
SELECT * FROM member;
SELECT Name, Email FROM member WHERE City='DHK'
Go
--6.03 : SELECT INTO
IF OBJECT_ID('MemberBackup','U') is NOT NULL
   Drop table MemberBackup
SELECT MemberID, Name, Email
INTO MemberBackup
FROM Member;
Go
--6.04 : IMPLICIT JOIN WITH WHERE, ORDER BY
SELECT m.Name, p.PackageName
FROM Member m, Subscription s, Package p
WHERE m.MemberID = s.MemberID
  AND s.PackageID = p.PackageID
ORDER BY m.Name;
GO
--6.05 : INNER JOIN WITH GROUP BY
SELECT p.PackageName, COUNT(s.MemberID) AS TotalMembers
FROM Subscription s
INNER JOIN Package p ON s.PackageID = p.PackageID
GROUP BY p.PackageName;
Go
--6.06 : OUTER JOIN
-- LEFT OUTER JOIN
SELECT m.Name, s.SubscriptionID
FROM Member m
LEFT JOIN Subscription s ON m.MemberID = s.MemberID;
go
--6.07 : CROSS JOIN
SELECT m.Name, p.PackageName
FROM Member m
CROSS JOIN Package p;
Go
--6.08 : TOP CLAUSE WITH TIES
SELECT TOP 3 WITH TIES Name, JoinDate
FROM Member
ORDER BY JoinDate;
Go
--6.09 : DISTINCT
SELECT DISTINCT City FROM Member;
Go
--6.10 : COMPARISON, LOGICAL & BETWEEN
SELECT * FROM Member
WHERE City='DHK' AND Gender='Male';

SELECT * FROM Member
WHERE DoB BETWEEN '2000-01-01' AND '2005-12-31';
Go
--6.11 : LIKE, IN, NOT IN, IS NULL
SELECT * FROM Member WHERE Name LIKE 'R%';
SELECT * FROM Member WHERE City IN ('DHK','CTG');
SELECT * FROM Member WHERE Email IS NULL;
GO
--Not in
SELECT * 
FROM Member 
WHERE City NOT IN ('DHK', 'CTG');
GO
--6.12 : OFFSET FETCH
SELECT * FROM Member
ORDER BY MemberID
OFFSET 5 ROWS 
FETCH NEXT 10 ROWS ONLY;
GO
--6.13 : UNION
SELECT Name, City FROM Member
UNION
SELECT Name, City FROM Employee;
GO
--6.14 : EXCEPT, INTERSECT
-- INTERSECT
SELECT Name FROM Member
INTERSECT
SELECT Name FROM Employee;
GO
-- EXCEPT
SELECT Name FROM Member
EXCEPT
SELECT Name FROM Employee;
GO
--6.15 : AGGREGATE FUNCTIONS
SELECT COUNT(*) AS TotalMembers, AVG(Price) AS AvgPrice
FROM Member m
JOIN Subscription s ON m.MemberID = s.MemberID
JOIN Package p ON s.PackageID = p.PackageID;
GO
--6.16 : GROUP BY & HAVING
SELECT p.PackageName, COUNT(s.MemberID) AS TotalMembers
FROM Subscription s
JOIN Package p ON s.PackageID = p.PackageID
GROUP BY p.PackageName
HAVING COUNT(s.MemberID) > 5;
GO
--6.17 : ROLLUP & CUBE
SELECT City, [Shift], COUNT(MemberID) AS TotalMembers
FROM Member
GROUP BY ROLLUP(City, [Shift]);
GO
--6.18 : GROUPING SETS
SELECT City, Shift, COUNT(MemberID) AS TotalMembers
FROM Member
GROUP BY GROUPING SETS((City, [Shift]));
GO
--6.19 : SUB-QUERIES (INNER, CORRELATED)
-- Inner subquery
SELECT Name FROM Member
WHERE MemberID IN (SELECT MemberID FROM Subscription WHERE PackageID=1);
GO
-- Correlated subquery
SELECT Name FROM Member m
WHERE EXISTS (SELECT 1 FROM Subscription s WHERE s.MemberID = m.MemberID );
GO
--6.20 : EXISTS
SELECT Name FROM Member m
WHERE EXISTS (SELECT 1 FROM Subscription s WHERE s.MemberID = m.MemberID);
GO
--6.21 : CTE
WITH MemberCTE AS (
    SELECT MemberID, Name, City FROM Member
)
SELECT * FROM MemberCTE WHERE City='DHK';
GO
--6.22 : BUILT IN FUNCTION
SELECT UPPER(Name) AS UpperName, LEN(Name) AS NameLength FROM Member;
GO
SELECT GETDATE() AS Today;
GO
--6.23 : CASE
SELECT Name,
       CASE WHEN Gender='Male' THEN 'Mr.'
            ELSE 'MS.'
			END AS Title
FROM Member;
GO
--6.24 : IF
SELECT Name, IIF(Gender='Male','Mr.','Ms.') AS Title FROM Member;
GO
--6.25 : COALESCE & ISNULL
SELECT Name, COALESCE(name, shift, Phone, 'No Phone') AS ContactNumber
FROM Member;


-- ISNULL : 
SELECT Name, ISNULL(Phone, 'No Num') AS ContactNumber
FROM Member;
Go
--6.26 : WHILE
DECLARE @i INT = 1;
WHILE @i <= 5
BEGIN
    PRINT 'Counter: ' + CAST(@i AS NVARCHAR);
    SET @i = @i + 1;
END
GO
--6.27 : GROUPING FUNCTION
SELECT City, Shift, COUNT(MemberID) AS TotalMembers,
       GROUPING(City) AS CityGrouping
FROM Member
GROUP BY ROLLUP(City, Shift);
GO
DECLARE @Counter INT = 1;
WHILE @Counter <= 5
BEGIN
    PRINT 'Counter value: ' + CAST(@Counter AS NVARCHAR(5));
    SET @Counter = @Counter + 1;
END
GO

--6.27 : GROUPING FUNCTION (GROUPING)
SELECT City, [Shift], COUNT(MemberID) AS TotalMembers,
       GROUPING(City) AS IsCityTotal,
       GROUPING([Shift]) AS IsShiftTotal
FROM Member
GROUP BY ROLLUP(City, [Shift]);
GO

--6.28 : RANKING FUNCTION
SELECT Name, City, DoB,
       RANK() OVER (PARTITION BY City ORDER BY DoB ASC) AS RankByAge,
       DENSE_RANK() OVER (PARTITION BY City ORDER BY DoB ASC) AS DenseRankByAge,
       NTILE(4) OVER (ORDER BY DoB ASC) AS Quartile
FROM Member;
GO

--6.29 : IF ELSE & PRINT
DECLARE @TestCity NVARCHAR(50) = 'DHK';
IF EXISTS (SELECT 1 FROM Member WHERE City = @TestCity)
    PRINT 'Members exist in ' + @TestCity;
ELSE
    PRINT 'No Members in ' + @TestCity;
GO

--6.30 : TRY CATCH
BEGIN TRY
    -- Trying to insert duplicate primary key
    INSERT INTO Member (MemberID, Name, Phone, Email, [Address], City, JoinDate, Shift, DoB, Gender)
    VALUES (1, 'Test Member','01710009999','test@email.com','Test Address','DHK','2025-12-27','Morning','2000-01-01','Male');
END TRY
BEGIN CATCH
    PRINT 'Error Occurred: ' + ERROR_MESSAGE();
END CATCH;
GO

--6.31 : GOTO Example
DECLARE @i INT = 1;
LabelStart:
IF @i <= 3
BEGIN
    PRINT 'Iteration: ' + CAST(@i AS NVARCHAR(5));
    SET @i = @i + 1;
    GOTO LabelStart;
END
GO

--6.32 : WAITFOR Example
PRINT 'Start Waiting...';
WAITFOR DELAY '00:00:03';  -- 3 seconds delay
PRINT 'End Waiting';
GO

--6.33 : sp_helptext Example
-- View the text of stored procedure
EXEC sp_helptext 'anotherProcedure';
GO






