
/*
--------------------------------------------------------------------------------
					SQL Project Name : GYM Management System(GMS)
							    Trainee Name : Al Arafat Bhuiyan  
						    	  Trainee ID : 1294365      
								Batch ID : WADA/PNTL-M/69/01

 --------------------------------------------------------------------------------

Table of Contents: DDL
			=> SECTION 01: Created a Database [FFMS]
			=> SECTION 02: Created Appropriate Tables with column definition related to the project.
			=> SECTION 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
			=> SECTION 04: CREATE CLUSTERED AND NONCLUSTERED INDEX
			=> SECTION 05: CREATE SEQUENCE & ALTER SEQUENCE
			=> SECTION 06: CREATE A VIEW & ALTER VIEW
			=> SECTION 07: CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
			=> SECTION 08: CREATE FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED) & ALTER FUNCTION
			=> SECTION 09: CREATE TRIGGER (FOR/AFTER TRIGGER)
			=> SECTION 10: CREATE TRIGGER (INSTEAD OF TRIGGER)
*/


/*
==============================  SECTION 01  ==============================
	   CHECK DATABASE EXISTANCE & CREATE DATABASE WITH ATTRIBUTES
==========================================================================
*/

USE master;
GO

-- Check if database exists
IF DB_ID('GMSDB') IS NOT NULL
BEGIN
    -- Set single user mode to force disconnect all connections
    ALTER DATABASE GMSDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    
    -- Drop database
    DROP DATABASE GMSDB;
END
GO

-- Create database
CREATE DATABASE GMSDB
/*
ON
(
    NAME = 'GmsDbData_1',
    FILENAME = 'C:\Idb\sql_project\GmsDbData_1.mdf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5%
)
LOG ON
(
    NAME = 'GmsDBLog_1',
    FILENAME = 'C:\Idb\sql_project\GMSDBLog_1.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5%
);
*/
Go

-- Set database back to multi-user mode
ALTER DATABASE GMSDB SET MULTI_USER;
GO




/*
==============================  SECTION 02  ==============================
		         Created Appropriate Tables with column definition related to the project
==========================================================================
*/

--============== Table with IDENTITY, PRIMARY KEY & nullability CONSTRAINT... ============--
USE GMSDB;
GO

-- 1️. Drop Child Tables First
IF OBJECT_ID('dbo.Payment', 'U') IS NOT NULL DROP TABLE dbo.Payment; --Here 'U' means User Table
IF OBJECT_ID('dbo.VIPSubscription', 'U') IS NOT NULL DROP TABLE dbo.VIPSubscription;
IF OBJECT_ID('dbo.Attendance', 'U') IS NOT NULL DROP TABLE dbo.Attendance;
IF OBJECT_ID('dbo.Subscription', 'U') IS NOT NULL DROP TABLE dbo.Subscription;
GO
-- 2️.Drop Parent Tables
IF OBJECT_ID('dbo.Discount', 'U') IS NOT NULL DROP TABLE dbo.Discount;
IF OBJECT_ID('dbo.Package', 'U') IS NOT NULL DROP TABLE dbo.Package;
IF OBJECT_ID('dbo.Member', 'U') IS NOT NULL DROP TABLE dbo.Member;
IF OBJECT_ID('dbo.Employee', 'U') IS NOT NULL DROP TABLE dbo.Employee;
GO

-- 3️.Create Parent Tables
CREATE TABLE Employee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY, --Here (1,1) means seed and Increment
    [Name] NVARCHAR(100) NOT NULL,
    [Role] NVARCHAR(50),
    Phone NVARCHAR(20),
    AltPhone NVARCHAR(20),
    Email NVARCHAR(100) UNIQUE,
    [Address] NVARCHAR(200),
    City NVARCHAR(50),
    DoB DATE,
    Gender NVARCHAR(10),
    Salary DECIMAL(10,2)
);
GO

CREATE TABLE [Member] (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    [Name] NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
     check (len(phone) between 11 and 14),
    Email NVARCHAR(100) UNIQUE,
    [Address] NVARCHAR(200),
    City NVARCHAR(50),
    JoinDate DATE,
    [Shift] NVARCHAR(20),
      Check ([shift] IN('Morning','Evening')),
    DoB DATE,
    Gender NVARCHAR(10)
     Check (Gender IN ('Male','Female'))
);
GO

CREATE TABLE Package (
    PackageID INT IDENTITY(1,1) PRIMARY KEY,
    PackageName NVARCHAR(50),
    Price DECIMAL(10,2),
    check(price>0),
    DurationMonths INT
   
);
GO

CREATE TABLE Discount (
    DiscountID INT IDENTITY(1,1) PRIMARY KEY,
    DiscountName NVARCHAR(50),
    DiscountPercent DECIMAL(5,2)
);
GO
-- 4️.Create Child Tables
CREATE TABLE Subscription (
    SubscriptionID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    PackageID INT NOT NULL,
    DiscountID INT NULL,
    StartDate DATE,
   
    EndDate DATE,
    CONSTRAINT FK_Subscription_Member FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    CONSTRAINT FK_Subscription_Package FOREIGN KEY (PackageID) REFERENCES Package(PackageID),
    CONSTRAINT FK_Subscription_Discount FOREIGN KEY (DiscountID) REFERENCES Discount(DiscountID)
);
GO

CREATE TABLE Attendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    AttendanceDate DATE,
    [Status] NVARCHAR(20),
    CheckInTime TIME,
    CheckOutTime TIME,
    CONSTRAINT FK_Attendance_Member FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);
GO

CREATE TABLE VIPSubscription (
    VIPID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT NOT NULL,
    PackageID INT NOT NULL,
    VIPLevel NVARCHAR(20),
    StartDate DATE,
    EndDate DATE,
    CONSTRAINT FK_VIP_Member FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
    CONSTRAINT FK_VIP_Package FOREIGN KEY (PackageID) REFERENCES Package(PackageID)
);
GO

CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriptionID INT NULL,
    VIPSubscriptionID INT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATE NOT NULL,
    PaymentMethod NVARCHAR(50),
    CONSTRAINT FK_Payment_Subscription FOREIGN KEY (SubscriptionID) REFERENCES Subscription(SubscriptionID),
    CONSTRAINT FK_Payment_VIP FOREIGN KEY (VIPSubscriptionID) REFERENCES VIPSubscription(VIPID),
    CONSTRAINT CHK_OnlyOneSubscription CHECK (
        (SubscriptionID IS NOT NULL AND VIPSubscriptionID IS NULL) OR
        (SubscriptionID IS NULL AND VIPSubscriptionID IS NOT NULL)
    )
);
GO



/*
==============================  SECTION 03  ==============================
		          ALTER, DROP AND MODIFY TABLES & COLUMNS
==========================================================================
*/
Use GMSDB
go
--1️. ALTER TABLE – Adding new columns
-- Add MembershipType column to Member table
ALTER TABLE [Member]
ADD MembershipType NVARCHAR(50);
GO
--2.ALTER TABLE – Modifying column size
-- Increase size of Phone column in Employee table
ALTER TABLE Employee
ALTER COLUMN Phone NVARCHAR(25);
GO
--another Example
-- Increase size of Shift column in Member table
ALTER TABLE [Member]
ALTER COLUMN [Shift] NVARCHAR(40);
GO

--3️. ALTER TABLE – Dropping unnecessary columns
--Drop MembershipType column from Member table (if needed)
ALTER TABLE [Member]
DROP COLUMN MembershipType;
GO

/*
==============================  SECTION 04  ==============================
		          CREATE CLUSTERED AND NONCLUSTERED INDEX
==========================================================================
*/
USE GMSDB;
GO
-- The table already has a clustered index on the Primary Key. 
-- Member table Nonclustered Index (Email)
IF EXISTS (SELECT name 
           FROM sys.indexes 
           WHERE name = 'IX_Member_Email' 
             AND object_id = OBJECT_ID('dbo.Member'))
BEGIN
    DROP INDEX IX_Member_Email ON Member;
END
GO

CREATE NONCLUSTERED INDEX IX_Member_Email
ON Member(Email);
GO
/*
==============================  SECTION 05  ==============================
							 CREATE SEQUENCE
==========================================================================
*/

-- MemberID  (Sequence)
IF OBJECT_ID('dbo.Seq_MemberID', 'SO') IS NOT NULL
    DROP SEQUENCE dbo.Seq_MemberID;
GO

CREATE SEQUENCE Seq_MemberID
    START WITH 1001
    INCREMENT BY 1
    MINVALUE 1001
    MAXVALUE 9999
    CYCLE
    CACHE 10;
GO
-- Sequence Alter 

ALTER SEQUENCE Seq_MemberID
    INCREMENT BY 2;
GO

/*
==============================  SECTION 06  ==============================
							  CREATE A VIEW
==========================================================================
*/
-- Member Full Details View
IF OBJECT_ID('dbo.vw_MemberFullDetails', 'V') IS NOT NULL
    DROP VIEW dbo.vw_MemberFullDetails;
GO

CREATE VIEW vw_MemberFullDetails
AS
SELECT 
    m.MemberID,
    m.Name AS MemberName,
    m.Email,
    m.Phone,
    s.SubscriptionID,
    s.StartDate,
    s.EndDate,
    p.PackageID,
    p.PackageName,
    p.Price AS PackagePrice,
    d.DiscountID,
    d.DiscountName,
    d.DiscountPercent
FROM Member m
JOIN Subscription s
    ON m.MemberID = s.MemberID
JOIN Package p
    ON s.PackageID = p.PackageID
LEFT JOIN Discount d
    ON s.DiscountID = d.DiscountID;
GO

/*
==============================  SECTION 07  ==============================
							 STORED PROCEDURE
==========================================================================
*/
-- 1️.READ / SELECT Stored Procedure
IF OBJECT_ID('dbo.sp_GetMemberSubscriptions', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_GetMemberSubscriptions;
GO

CREATE PROCEDURE sp_GetMemberSubscriptions
    @MemberID INT
AS
BEGIN
    SELECT 
        m.MemberID,
        m.Name AS MemberName,
        s.SubscriptionID,
        s.StartDate,
        s.EndDate,
        p.PackageName,
        p.Price
    FROM Member m
    JOIN Subscription s ON m.MemberID = s.MemberID
    JOIN Package p ON s.PackageID = p.PackageID
    WHERE m.MemberID = @MemberID;
END;
GO
-- 2️.INSERT Stored Procedure
IF OBJECT_ID('dbo.sp_InsertMember', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_InsertMember;
GO

CREATE PROCEDURE sp_InsertMember
    @Name NVARCHAR(50),
    @Email NVARCHAR(50),
    @Phone NVARCHAR(15)
AS
BEGIN
    INSERT INTO Member (Name, Email, Phone)
    VALUES (@Name, @Email, @Phone);
END;
GO
-- 3️.UPDATE Stored Procedure
IF OBJECT_ID('dbo.sp_UpdateMember', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_UpdateMember;
GO

CREATE PROCEDURE sp_UpdateMember
    @MemberID INT,
    @Name NVARCHAR(50),
    @Email NVARCHAR(50),
    @Phone NVARCHAR(15)
AS
BEGIN
    UPDATE Member
    SET Name = @Name,
        Email = @Email,
        Phone = @Phone
    WHERE MemberID = @MemberID;
END;
GO
-- 4️. DELETE Stored Procedure
IF OBJECT_ID('dbo.sp_DeleteMember', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_DeleteMember;
GO

CREATE PROCEDURE sp_DeleteMember
    @MemberID INT
AS
BEGIN
    DELETE FROM Member
    WHERE MemberID = @MemberID;
END;
GO
--5. Output Procedure
IF OBJECT_ID('dbo.sp_GetMembers', 'P') IS NOT NULL
    DROP PROCEDURE dbo.sp_GetMembers;
GO
CREATE PROCEDURE dbo.sp_CheckMemberExists
    @Email NVARCHAR(100),
    @Exists BIT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (SELECT 1 FROM dbo.Member WHERE Email = @Email)
        SET @Exists = 1;
    ELSE
        SET @Exists = 0;
END;
GO



/*
==============================  SECTION 08  ==============================
								 FUNCTION
==========================================================================
*/

--Scalar Function
--1️. Scalar Function (Drop & Create)
IF OBJECT_ID('dbo.fn_CalculateDiscountPrice', 'FN') IS NOT NULL
    DROP FUNCTION dbo.fn_CalculateDiscountPrice;
GO

CREATE FUNCTION dbo.fn_CalculateDiscountPrice
(
    @Price DECIMAL(10,2),
    @DiscountPercent DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @DiscountedPrice DECIMAL(10,2);

    SET @DiscountedPrice = @Price - (@Price * @DiscountPercent / 100);

    RETURN @DiscountedPrice;
END;
GO
-- 2️.Inline Table-Valued Function (Drop & Create)
IF OBJECT_ID('dbo.fn_GetMemberSubscriptions', 'IF') IS NOT NULL
    DROP FUNCTION dbo.fn_GetMemberSubscriptions;
GO

CREATE FUNCTION dbo.fn_GetMemberSubscriptions(@MemberID INT)
RETURNS TABLE
AS
RETURN
(
    SELECT s.SubscriptionID, s.StartDate, s.EndDate, p.PackageName, p.Price AS PackagePrice
    FROM Subscription s
    JOIN Package p ON s.PackageID = p.PackageID
    WHERE s.MemberID = @MemberID
);
GO
-- 3️. Multistatement Table-Valued Function (Drop & Create)
IF OBJECT_ID('dbo.fn_GetActiveSubscriptions', 'TF') IS NOT NULL
    DROP FUNCTION dbo.fn_GetActiveSubscriptions;
GO

CREATE FUNCTION dbo.fn_GetActiveSubscriptions()
RETURNS @ActiveSubs TABLE
(
    MemberID INT,
    SubscriptionID INT,
    PackageName NVARCHAR(50),
    EndDate DATE
)
AS
BEGIN
    INSERT INTO @ActiveSubs
    SELECT s.MemberID, s.SubscriptionID, p.PackageName, s.EndDate
    FROM Subscription s
    JOIN Package p ON s.PackageID = p.PackageID
    WHERE s.EndDate >= GETDATE();

    RETURN;
END;
GO
/*
==============================  SECTION 09  ==============================
					CREATE TRIGGER (FOR/AFTER TRIGGER)
==========================================================================
*/
-- 1️.Drop log table if exists
IF OBJECT_ID('dbo.MemberLog', 'U') IS NOT NULL
    DROP TABLE dbo.MemberLog;
GO
-- 2️.Create log table
CREATE TABLE MemberLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    MemberID INT,
    Name NVARCHAR(100),
    Email NVARCHAR(100),
    InsertedAt DATETIME DEFAULT GETDATE()
);
GO
-- 3️.Drop trigger if exists
IF OBJECT_ID('dbo.trg_AfterInsert_Member', 'TR') IS NOT NULL
    DROP TRIGGER dbo.trg_AfterInsert_Member;
GO
-- 4️.Create AFTER INSERT Trigger
CREATE TRIGGER trg_AfterInsert_Member
ON dbo.Member
AFTER INSERT
AS
BEGIN
    INSERT INTO MemberLog (MemberID, Name, Email)
    SELECT MemberID, Name, Email
    FROM inserted;
END;
GO
/*
==============================  SECTION 10  ==============================
							INSTEAD OF TRIGGER
==========================================================================
*/
-- 1️.Drop trigger if exists
IF OBJECT_ID('dbo.trg_InsteadOfInsert_Member', 'TR') IS NOT NULL
    DROP TRIGGER dbo.trg_InsteadOfInsert_Member;
GO
-- 2️.Create INSTEAD OF INSERT Trigger
CREATE TRIGGER trg_InsteadOfInsert_Member
ON dbo.Member
INSTEAD OF INSERT
AS
BEGIN
    -- Insert only if Email does not exist already
    INSERT INTO dbo.Member (Name, Phone, Email, Address, City, JoinDate, Shift, DoB, Gender)
    SELECT i.Name, i.Phone, i.Email, i.Address, i.City, i.JoinDate, i.Shift, i.DoB, i.Gender
    FROM inserted i
    WHERE NOT EXISTS (
        SELECT 1 
        FROM dbo.Member m
        WHERE m.Email = i.Email
    );
END;
GO
--2.View With INSTEAD OF INSERT Trigger
-- Drop view if it already exists
IF OBJECT_ID('dbo.vw_MemberInfo', 'V') IS NOT NULL
    DROP VIEW dbo.vw_MemberInfo;
GO

-- Create the view
CREATE VIEW dbo.vw_MemberInfo
AS
SELECT 
    MemberID,
    Name,
    Phone,
    Email,
    City,
    Shift
FROM dbo.Member;
GO

-- Drop trigger if exists
IF OBJECT_ID('dbo.trg_Insert_MemberView', 'TR') IS NOT NULL
    DROP TRIGGER dbo.trg_Insert_MemberView;
GO

-- Create INSTEAD OF INSERT Trigger on VIEW
CREATE TRIGGER trg_Insert_MemberView
ON vw_MemberInfo
INSTEAD OF INSERT
AS
BEGIN
   
    INSERT INTO dbo.Member (Name, Phone, Email, City, Shift)
    SELECT i.Name, i.Phone, i.Email, i.City, i.Shift
    FROM inserted i
    WHERE NOT EXISTS (
        SELECT 1 
        FROM dbo.Member m
        WHERE m.Email = i.Email
    );
END;
GO


















