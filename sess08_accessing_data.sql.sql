/* Session 08 covers retrieving/fetching/getting data from an SQl Server database, 
   working with typed and untyped XML and XML Schemas. */

-- Demonstrate the use of the 'SELECT' clause without a 'FROM'
-- Pick off/get the first 5 characters from the word 'International'
Select LEFT('International',5) as [First 5 Characters];

-- Pick off/get the last 7 characters from the word 'International'
Select Right('International',7) as [Last 7 Characters];

-- Do some basic math using the 'SELECT' clause
select (7 + 5) as [Sum of 7 and 5];

-- Switch to the AW2025 database
Use AdventureWorks2025;

-- Use the 'Asterisk *' with a select clause to display all columns in the employee table in the HR schema
select * from HumanResources.Employee;

-- When currently working with another database, use the fully qualified name as shown below
select * from AdventureWorks2025.HumanResources.Employee;

-- Display the 'locationid' and 'costrate' from the location table in the production schema
select locationid, costrate from Production.Location;

-- Display the 'name' and 'regioncode' from the salesterritory table in the sales schema
select [Name], countryregioncode from sales.SalesTerritory;

-- Format the above query using constants
select [Name] + ' :' + [countryregioncode] + ' -->' + [group] as [Country Region and Code]
from sales.SalesTerritory;

-- Rename a column name using the as clause
USE AdventureWorks2025
SELECT ModifiedDate as 'ChangedDate' FROM Person.Person
GO

--demonstrate calculations on table colums 
--get a 15% discountn  of the standardcost from the productcosthistory table in the production schema 

select ProductID, standardCost, StandardCost * .15 as [Discount  Amount]
from Productiion.ProductionHistory;

/*Re-write the above query to display the same fields/columns plus discount price. for each of monetory column,result are displayed correct to 2 d.p */

select ProductID,convert(decimal(10,2), StandardCost) as [Standard Cost], convert(decimal(10,2),(Standard) as [Discount Amount], convert (decimal(10,2), StandardCost)
- convert(decimal(10,2), (standardCost * .15)) as  [Discounted Price ]
from Productiion.ProductionHistory;

--Display all the stadardcost from the productiionhistory table in the production schema 
select distinct StandardCost as [Standard Cost]
from Production.ProductionHistory;

--Display only the distict stadardcost from the productiionhistory table in the production schema 
select distinct StandardCost as [Standard Cost]
from Production.ProductionHistory;


--Display only  the first five distinct  stadardcost from the productiionhistory table in the production schema 
select distinct StandardCost as [Standard Cost]
from Production.ProductionHistory;

--switch to the customer databasse
use Cust_db_adse2509;
--Get/fetch records from one table in ADSE2025 and insert/add them in a new table in the customer database

select ProductModelID, name --columns to get values from 
into cust_db_adse2509.dbo.ProductionName  --Destination table where rows/tuples will[dbo.] [storeProduct] be inserted
from Adventureworks2025.Production.ProductionModel; --source table of the records/tuples
--cofirm whether the table above was created and records inserted
select * 
from Cust_db_adse2509.dbo.ProductName


--Filtering records using the 'where' clause
--Fetch records whose end date (completion date) is 29th may

select * 
from Production.ProductCostHistory
where enddate = '2023-05-29 12:00:00 AM'; --save as 'where enddate = '5/29/2022 12:00:00 am'
--Get all the details of the department with an Id less than 10 
select * 
from HumanResource,Department
Where departmentid < 10;
 --Display all the details of the individuals whose suffix start with 'jr' followed by a single character 
 select * 
 from Person.person
 where suffix like 'jr_';

 --Display the title ,firstname and lastname of people whose title is 'Mr.' or 'Ms.'
 select title, firstname, lastname
 from Person.person
 where title like 'M_'; --can be written as *where title like 'Ms.' or 

 --Display the BussinessEntityID and names of individuals whose last name starts with letter '8'
 select BusinessEntitiyID, CONCAT(firstname, ' ' ,middlename) as [firstname and intial], lastname 
 from Person.person 
 where lastname like '8%';

 --Fetch/retrieve all details of transaction from used to currencies
 --starting with  'A' and not followed by an 'r' or an 's'
 select * 
 from sales.currencyrate
 where tocurrencycode like 'a[^r][^s]';

 --Demonstrate the 'group by'clause in a select statement 
 --get/retrieve the number of hours per work order from the workouting 
 -- table  in the production schema
 select workorderid, sum(ActualResourceHRS) 'Hours Per Order'
 from production.workorderrouting
 group by workorderid 
 order by 'Hours Per Order' desc;

 --switch to the customer database 
 use customer_db_adse2509;

 --create a person schema in the cutomer Database
 create schema person;

 --create a phoneBilling table in the persona schema

 create table Person.PhoneBilling 
 (
  Bill_ID int primary key,
  MobileNumber bigint unique,
  callDetails XML
  );




 --add a record  into the PhoneBilling table in the Person Schema 
 Insert into Person.PhoneBilling
 values 
 (100, 9833276605, '<info><call>Local</call><duration>45minutes</duration><charges>200</charges><info>' );
 --Display the call details from the PhoneBilling table in the Person
 --schema
select calldetails from person.PhoneBilling;

--Declare and display the contents of an xml variable 
Declare @xmlVar xml
set @xmlvar = '<Employee name = "ciku"/>';
select @xmlVar as 'contents of xml variable "@xmlVar"';

-- Create and register an XML schema
CREATE XML SCHEMA COLLECTION CricketSchemaCollection
AS N'<xsd:schema xmlns:xsd="http://www.w3.org/2001/XMLSchema" >
<xsd:element name="MatchDetails">
<xsd:complexType>
<xsd:complexContent>
<xsd:restriction base="xsd:anyType">
<xsd:sequence>
<xsd:element name="Team" minOccurs="0" maxOccurs="unbounded">
<xsd:complexType>
<xsd:complexContent>
<xsd:restriction base="xsd:anyType">
<xsd:sequence />
<xsd:attribute name="country" type="xsd:string" />
<xsd:attribute name="score" type="xsd:string" />
</xsd:restriction>
</xsd:complexContent>
</xsd:complexType>
</xsd:element>
</xsd:sequence>
</xsd:restriction>
</xsd:complexContent>
</xsd:complexType>
</xsd:element>
</xsd:schema>';




--create a crickteam with an xml type column and specify the above schema will be used to validate the column

create table CricketTeam 
( TeamID int identity not null, 
 TeamInfo xml(CricketSchemaCollection)
 );
 --insert date to the CricketTeam table 
 insert into CricketTeam (Teaminfo)
 
 values
 ('<matchDetails>
 <Team country="Australia" score="335"></Team>
<Team country="Zi" score="335"></Team>
<Team country="Australia" score="335"></Team>
<matchDetails>');





 --create a typed xml variable using'cricketschemacollection' schema
 Declare @team xml (CircleSchemaCollection)
 set @team = '<MatchDetails><Team country = "Australia"> </Team></MatchDetails>'
 select @team as 'Team';

 --Demonstrate the of exist() method 
 select TeamID 
 from CricketTeam
 where TeamInfo.exist('(/MatchDetails/Team)') = 1;
 --Demonstrate the of query() method 
 select TeamInfo.query('(/MatchDetails/Team)')As info
 from CricketTeam
 
 --Demonstrate the use of value() method 
 select TeamInfo.value('C/MatchDetails/Team/@score)[1]','varchar(20)') as 'score'
 from CricketTeam
 where TeamID =1;


