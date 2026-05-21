-- Switch to the database
USE Cust_db_adse2509;
GO

/* =========================================================
   CREATE tblEmployee TABLE
========================================================= */

-- Create the employee table 'tblEmployee' if it doesn't exist
IF NOT EXISTS
(
    SELECT * 
    FROM INFORMATION_SCHEMA.TABLES 
    WHERE TABLE_NAME = 'tblEmployee'
)
BEGIN
    CREATE TABLE tblEmployee
    (
        EmpID INT NOT NULL PRIMARY KEY,
        Names NVARCHAR(150) NOT NULL,
        Salary DECIMAL(10,2) NOT NULL,
        HomeTown NVARCHAR(80) NOT NULL
    );
END;
GO

/* =========================================================
   INSERT RECORDS INTO tblEmployee
========================================================= */

INSERT INTO dbo.tblEmployee
VALUES
(1, 'Rashley Mumbua', 135000.00, 'Ahero'),
(2, 'Moses Mapena', 20000.00, 'Arusha'),
(3, 'Francis Xavier', 700000.00, 'Sportsview'),
(4, 'Alexandre Mtumba', 1155000.00, 'Ahero'),
(5, 'Alexzander Ndumba', 115000.00, 'Westlands'),
(6, 'Mohamed Said', 120000.00, 'Eastleigh'),
(7, 'Yonatan Teka', 300000.00, 'Mathutini'),
(8, 'Zakaria Yussuf', 200000.00, 'South B'),
(9, 'Mathew Mundi', 250000.00, 'Kilimani');
GO

-- Confirm insertion
SELECT * FROM tblEmployee;
GO

/* =========================================================
   DELETE RECORD
========================================================= */

DELETE
FROM tblEmployee
WHERE EmpID = 1;
GO

/* =========================================================
   CREATE MINIMUM SALARY TRIGGER
========================================================= */

CREATE TRIGGER trg_minSalary
ON dbo.tblEmployee
FOR INSERT
AS
BEGIN
    IF EXISTS
    (
        SELECT *
        FROM inserted
        WHERE Salary < 15000
    )
    BEGIN
        PRINT 'Sorry, you cannot pay employees less than 15000 as it''s below the minimum statutory wage!';
        ROLLBACK;
    END;
END;
GO

-- Test trigger
INSERT INTO dbo.tblEmployee
VALUES
(1, 'Nyanjui Arthur', 13500.00, 'Limuru');
GO

/* =========================================================
   CREATE EmployeeDetails TABLE
========================================================= */

IF OBJECT_ID('EmployeeDetails', 'U') IS NULL
BEGIN
    CREATE TABLE EmployeeDetails
    (
        EmpID INT NOT NULL PRIMARY KEY,
        FirstName NVARCHAR(20) NOT NULL,
        LastName NVARCHAR(20) NOT NULL,
        DateOfBirth DATE NOT NULL,
        Gender NVARCHAR(6) NOT NULL,
        City NVARCHAR(50) NOT NULL
    );
END
ELSE
BEGIN
    PRINT 'The "EmployeeDetails" table already exists and will not be recreated!';
END;
GO

/* =========================================================
   INSERT RECORDS INTO EmployeeDetails
========================================================= */

INSERT INTO dbo.EmployeeDetails
VALUES
(101, 'Andrew', 'Waller', '1994-03-22', 'Male', 'Boston'),
(102, 'AJ', 'Sties', '1992-02-14', 'Female', 'Liverpool'),
(103, 'Sophia', 'Broderrich', '1998-01-01', 'Female', 'Boston'),
(104, 'Sham', 'Roderichs', '1956-09-09', 'Male', 'Texas'),
(105, 'Nyanjui', 'CEO', '1980-01-03', 'Male', 'Dubai');
GO

-- Add more records
INSERT INTO EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City)
VALUES
(1, 'Edin', 'Sangwin', '1978-03-10', 'Female', 'Licuan'),
(2, 'Karen', 'Ivashnyov', '1979-07-30', 'Female', 'Santa Cruz'),
(3, 'Briggs', 'Dameisele', '1971-03-06', 'Male', 'San Mateo'),
(4, 'Janina', 'Van Dijk', '1986-07-25', 'Female', 'Fukuma'),
(5, 'Vivyanne', 'Haggett', '1981-05-16', 'Female', 'Mora'),
(6, 'Clerc', 'Kingcott', '1998-07-28', 'Male', 'Ciudad Bolivia'),
(7, 'Melessa', 'Whitby', '1992-06-05', 'Female', 'Ushi'),
(8, 'Siward', 'Bugden', '1983-04-20', 'Male', 'Hörby'),
(9, 'Brigida', 'Drummond', '1988-11-18', 'Female', 'Liangzeng'),
(10, 'Saxe', 'Ethington', '1977-10-13', 'Male', 'Frutal');
GO

/* =========================================================
   CREATE BIRTHDATE VALIDATION TRIGGER
========================================================= */

CREATE TRIGGER trg_CheckBirthDate
ON dbo.EmployeeDetails
FOR UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT *
        FROM inserted
        WHERE DateOfBirth > GETDATE()
    )
    BEGIN
        PRINT 'Sorry, the date of birth cannot be after today''s date!';
        ROLLBACK;
    END;
END;
GO

-- Test trigger
UPDATE dbo.EmployeeDetails
SET DateOfBirth = '2032-08-24'
WHERE EmpID = 6;
GO

/* =========================================================
   CREATE StudentDetails TABLE
========================================================= */

IF NOT EXISTS
(
    SELECT *
    FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_NAME = 'StudentDetails'
)
BEGIN
    CREATE TABLE StudentDetails
    (
        ID INT NOT NULL PRIMARY KEY,
        Names NVARCHAR(150) NOT NULL,
        Age INT,
        Email VARCHAR(100)
    );
END;
GO

/* =========================================================
   INSERT RECORDS INTO StudentDetails
========================================================= */

INSERT INTO dbo.StudentDetails (ID, Names, Age, Email)
VALUES
(1, 'Abigail', 20, 'abigail@edulink.ac.ke'),
(2, 'Brian', 22, 'brian@edulink.ac.ke'),
(3, 'Charlie', 21, 'charlie@edulink.ac.ke'),
(4, 'David', 20, 'david@edulink.ac.ke'),
(5, 'Eve', 20, 'eve@edulink.ac.ke');
GO

-- Confirm insertion
SELECT * FROM StudentDetails;
GO

/* =========================================================
   CREATE deleted_students TABLE
========================================================= */

CREATE TABLE deleted_students
(
    ID INT PRIMARY KEY,
    deleted_name VARCHAR(50),
    deleted_age INT,
    deleted_email VARCHAR(100),
    deleted_date DATETIME DEFAULT GETDATE()
);
GO

/* =========================================================
   CREATE DELETE TRIGGER
========================================================= */

CREATE TRIGGER trg_delete_studentDetails
ON dbo.StudentDetails
FOR DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO deleted_students
    (
        ID,
        deleted_name,
        deleted_age,
        deleted_email
    )
    SELECT
        ID,
        Names,
        Age,
        Email
    FROM deleted;

    DECLARE @deletedID INT =
    (
        SELECT ID
        FROM deleted
    );

    DECLARE @deletedName NVARCHAR(50) =
    (
        SELECT Names
        FROM deleted
    );

    PRINT 'The details of student ID '
        + CONVERT(NVARCHAR(30), @deletedID)
        + ' '
        + @deletedName
        + ', have been deleted from the StudentDetails table!';

    SET NOCOUNT OFF;
END;
GO

-- Delete Charlie's details
DELETE FROM StudentDetails
WHERE ID = 3;
GO

/* =========================================================
   CREATE AFTER DELETE TRIGGER
========================================================= */

CREATE TRIGGER trgCheckEmpDelete
ON EmployeeDetails
AFTER DELETE
AS
BEGIN
    DECLARE @num INT;

    SELECT @num = COUNT(*)
    FROM deleted;

    PRINT 'The number of employee(s) fired is '
        + CONVERT(NCHAR, @num);
END;
GO

-- Relieve some employees of duties
DELETE FROM dbo.EmployeeDetails
WHERE EmpID >= 6
AND EmpID < 10;
GO

-- View trigger definition
EXEC sp_helptext 'trgCheckEmpDelete';
GO

/* =========================================================
   CREATE ENCRYPTED TRIGGER
========================================================= */

CREATE TRIGGER trg2Delete
ON EmployeeDetails
WITH ENCRYPTION
AFTER DELETE
AS
BEGIN
    DECLARE @num INT;

    SELECT @num = COUNT(*)
    FROM deleted;

    PRINT 'The number of employee(s) fired is '
        + CONVERT(NCHAR, @num);
END;
GO

-- View encrypted trigger
EXEC sp_helptext 'trg2Delete';
GO

-- Drop trigger
DROP TRIGGER trg2Delete;
GO

/* =========================================================
   CREATE DDL TRIGGER
========================================================= */

CREATE TRIGGER trgSecure
ON DATABASE
WITH ENCRYPTION
FOR DROP_TABLE, ALTER_TABLE
AS
BEGIN
    PRINT 'Sorry, you cannot delete or modify this table until you disable/delete the trgSecure trigger!';
    ROLLBACK;
END;
GO

/* =========================================================
   CREATE DUMMY TABLE
========================================================= */

CREATE TABLE tblDummy
(
    DummyID INT PRIMARY KEY,
    Dummyname VARCHAR(50),
    Dummyage INT,
    Dummyemail VARCHAR(100)
);
GO

-- Try dropping the table
DROP TABLE tblDummy;
GO

/* =========================================================
   DISABLE / ENABLE DDL TRIGGER
========================================================= */

-- Disable trigger
DISABLE TRIGGER trgSecure ON DATABASE;
GO

-- Enable trigger
ENABLE TRIGGER trgSecure ON DATABASE;
GO