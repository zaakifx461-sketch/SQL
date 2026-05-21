/* Session 13 covers various programming aspects of T-SQL. */

-- Switch to the customer database
use Customer_db_adse2509;
/*DEMONSTRATING WORKING WITH A BATCH*/
--create a batch
Begin Transaction
--create the 'company' table if it doesn't exist
if OBJECT_ID ('company') is null
create Table company
(
IDnum int identity(100,5),
CompanyName nvarchar(100)
);
else
print 'The "Company" table already exists and will not be recreated'

--insert rows to the company table 
Insert into Company
	values
	('A Bike Store'),
	('Progressive Sports'),
	('Modular Cycle Streams'),
	('Advanced Bike Components'),
	('Metropolitan Sports Supple'),
	('Aerobics Exercise Company'),
	('Associated Bikes'),
	('Exemplary Cycles')
	--Display the above companies in ascending order
	select IDNum 'company ID' , companyName as 'name of company'
	from company 
	order by companyName
commit; --Rollback

--Declare and use a local variable in a select statement/query
Declare @find nvarchar(30) = 'Man'; --used to find locate the last name of persons' that start with 'Man'
select P.FirstName, P.LastName, PP.phoneNumber
from AdventureWorks2025.Person.Person P
join adventureWorks2025.Person.PersonPhone PP
on P.BusinessEntityID = PP.BusinessEntityID
where P.lastName like @find;

-- Declare a variable and assign it a value using the SET keyword
DECLARE @myVar CHAR(40); -- Assigned 'NULL' by default

SET @myVar = 'This is a test variable'; -- Assign some text to the variable

SELECT @myVar AS 'Content of @myVar'; -- Display the contents of @myVar
/*--Use the select keyword to give/assign a value to a variable 
declare @var1 nvarchar(30);
select @var1 = 'unnamed company' --assigment statement
select @var1 = name
select AdventureWorks2025.sales.Store
where BusinessEntityID = 10;

select @var1 'company Name'; --query the name of the store with bussinessEntityId 10 stored in '@var1' Variable*/
-- Use the SELECT keyword to assign a value to a variable
DECLARE @var1 NVARCHAR(30);

-- Assign a default value
SELECT @var1 = 'Unnamed Company';

-- Get the company/store name from the Store table
SELECT @var1 = Name
FROM AdventureWorks2025.Sales.Store
WHERE BusinessEntityID = 10;

-- Display the value stored in the variable
SELECT @var1 AS 'Company Name';

-------------------------------------------------------------
-- Demonstrate working with object synonyms
-------------------------------------------------------------

-- Create a synonym for the 'Company' table using T-SQL code
CREATE SYNONYM [Kampuni] FOR dbo.Company;


--Display the first 5 products and companies from the products and company tables using their synonyms

select top(5) [name] from wanafunzi;

select top(5) [CompanyName] from Kampuni;
 