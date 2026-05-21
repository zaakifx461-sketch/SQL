


--create the employee table 'tbEmployee' is it doesn't exist
if not exists
(select * from  INFORMATION_SCHEMA.TABLES where TABLE_NAME like 'tblEmployee')
begin 
CREATE Table tblEmployee
(
EmpID int not null Primary Key,
Names nvarchar (150) not null,
Salary Decimal(10,2) not null,
HomeTown nvarchar (80) not null
)
End;

--Insert/add records to the 'tblEmployee' table 
insert into dbo.tblEmployee 
values

(1, 'Rashley Mumbua', 135000.00, 'Ahero'),
(2, 'Moses Mapena', 20000.00, 'Arusha'),
(3, 'Francis Xavier', 700000.00, 'Sportsview'),
(4, 'alexandre mtumba', 1155000, 'Ahero'),
(5, 'Alexzander Ndumba', 115000.00, 'Westlands'),
(6, 'Mohamed Said', 120000.00, 'Eastleigh'),
(7, 'Yonatan Teka', 300000.00, 'Mathutini'),
(8, 'Zakaria Yussuf', 200000.00, 'South B'),
 (9, 'Mathew Mundi', 250000, 'Kilimani')



--COnfirm the insertion of the above records 
select * from tblEmployee;

--delete the 1st record the 'tblEmployee' table
delete 
from tblEmployee
where EmpID = 1;

/*create an insert trigger on the 'tblEmployee' table to prevent insert of salary amounts less than 15,000 */
create trigger trg_minSalary
on dbo.tblEmployee
for insert 
as 
if (select salary from inserted) < 15000
Begin 
print 'Sorry , you cannot pay employees less than 15000 as it''s below teh minimum statutory wage!'
rollback
End;
--insert a record thal will violate teh minimum wage statutory law
insert into dbo.tblEmployee
values
(1, 'Nyanjui Arthur' , 13500.00, 'limuru');

-- Create an employeedetails table if it doesn't exist
if OBJECT_ID('EmployeeDetails','u') is null
Create table EmployeeDetails
(
    EmpID int not null primary key,
    FirstName nvarchar(20) not null,
    LastName nvarchar(20) not null,
    DateOfBirth date not null,
    Gender nvarchar(6) not null,
    City nvarchar
)
else 
print ('The "Employee" table already exists and will not be recreated')

--Add records into the 'EmployeeDetails' table
insert into dbo.EmployeeDetails 
values
(101, 'Andrew', 'Waller', '1994-03-22', 'Male', 'Bostan'),
(102, 'AJ', 'Sties', '1992-02-14', 'Female' , 'Liverpool'),
(103, 'Sophia' , 'Broderrich', '1998', 'Female', 'Boston'),
(104, 'Sham' , 'Roderichs' , '1956-9-09' , 'male', 'Texas');

--Add records into the 'EmployeeDetails' table
insert into dbo.EmployeeDetails 
values
(105, 'Nyanjui' , 'CE0' , '1980-01-03', 'Male', 'Dubai')




-- Add/insert more records into the employeedetails table
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (1, 'Edin', 'Sangwin', '1978-03-10', 'Female', 'Licuan');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (2, 'Karen', 'Ivashnyov', '1979-07-30', 'Female', 'Santa Cruz');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (3, 'Briggs', 'Dameisele', '1971-03-06', 'Male', 'San Mateo');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (4, 'Janina', 'Van Dijk', '1986-07-25', 'Female', 'Fukuma');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (5, 'Vivyanne', 'Haggett', '1981-05-16', 'Female', 'Mora');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (6, 'Clerc', 'Kingcott', '1998-07-28', 'Male', 'Ciudad Bolivia');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (7, 'Melessa', 'Whitby', '1992-06-05', 'Female', 'Ushi');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (8, 'Siward', 'Bugden', '1983-04-20', 'Male', 'Hörby');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (9, 'Brigida', 'Drummond', '1988-11-18', 'Female', 'Liangzeng');
insert into EmployeeDetails (EmpID, FirstName, LastName, DateOfBirth, Gender, City) values (10, 'Saxe', 'Ethington', '1977-10-13', 'Male', 'Frutal');
--Create a trigger that will prevent entering birthDate greater tahn today's Date

create trigger trg_CheckBirthDate
on dbo.EmployeeDetails
for update as 
if (select dateofbirth from inserted ) > GETDATE()
begin 
print 'Sorry , the date of birth cannot be after today''s date!'

rollback
End;

--try to update clerc Kingcotts's birth Date to 24th august 2022
update dbo.employeeDetails
set dateofbirth = '2032-08-24'
where empId = 6;


--create the Student table if it doesn't exist
if not exists
(select * from  INFORMATION_SCHEMA.TABLES where TABLE_NAME like 'StudentDetails')
begin 
CREATE Table  studentDetails
(
ID int not null Primary Key,
Names nvarchar (150) not null,
Age int,
Email varchar(100)
)
End;

-- Insert/add records to the 'tblEmployee' table
insert into dbo.StudentDetails(ID,Name ,Age,Email)
values
(1,'Abigail',20,'abigail@edulink.ac.ke'),
(2,'Brian',22,'brian@edulink.ac.ke'),
(3,'Charlie',21,'charlie@edulink.ac.ke'),
(4,'David',20,'david@edulink.ac.ke'),
(5,'Eve',20,'eve@edulink.ac.ke');

-- Confirm the above insertion
Select * from StudentDetails;
--create a table to store deleted student details
Create table deleted_students
( 
ID int primary key, 
deleted_name VARCHAR(50),
deleted_age INT,
deleted_email VARCHAR(100),
deleted_date DATETIME default GETDATE()
);

--Create trigger for delete operations on the 'StudentDetails' table
create trigger trg_delete_studentDetails
on dbo.StudentDetails
for delete as 
Begin 
 set nocount on;

 Insert into 
 deleted_students(id,deleted_name,deleted_age,deleted_email)
 select id, name, age,email
 from deleted;

 --variable to be used in the delete trigger
 declare @deletedID int = (select id from deleted)
 declare @deletedName nvarchar(50) = (select name from deleted)

 --Display the ID and name of the student whose details were deleted
 print 'The details of student id' + convert(nvarchar(30), @deletedID) + ' ' + @deletedName + ', have been deleted from the studentdetails table!'

 set nocount off;
 End;

 --Deleted Charle's Details from the studentDetails table 
 delete from StudentDetails
 where id = 3;

 --Create an after trigger for the employee details table
 create trigger trgCheckEmpDelete on EmployeeDetails
 after delete as 
 Begin
  declare @num int; --local variable to hold the number of deleted records
  select @num = count(*) from deleted 
  print 'The number of employee(s) fired ' + convert(nchar,@num)
  End;

  --Relative some employees of their duties
  delete from dbo.EmployeeDetails
  where EmpID >= 6 and EmpID < 10;
  --view the definition of the 'trgCheckEmpDelete trigger
  exec sp_helptext 'trgCheckEmpDelete':

  --Demonstrate creating an encrep
  -- Demonstrate creating an encrypted trigger and deleting it

CREATE TRIGGER trg2Delete
ON EmployeeDetails
WITH ENCRYPTION
AFTER DELETE
AS
BEGIN
    -- Local variable to hold the number of deleted records
    DECLARE @num INT;

    SELECT @num = COUNT(*) 
    FROM deleted;

    PRINT 'The number employee(s) fired is ' + CONVERT(NCHAR, @num);
END;
GO

-- View the definition of the trg2Delete trigger
EXEC sp_helptext 'trg2Delete';
GO

-- Drop the trg2Delete trigger
DROP TRIGGER trg2Delete;

--create a DDL trigger that will prevent the deletion or modification of database tables
create trigger trgSecure
on Database --Created on our customer database
with enc



--create a dummy table to delete it 
Create table deleted_students
( 
DummyID int primary key, 
Dummyname VARCHAR(50),
Dummyage INT,
Dummyemail VARCHAR(100)

);

--Try to remove tblDummy;
drop table tblDummy;

--Disable the Database DDL 'trgSecure' trigger to allows us to delete the tblDummy table 
disable trigger trgSecure on database;

--Enable the Database DDL 'trgSecure' trigger to prevent table modification and deletion
Enable trigger trgSecure on database;




