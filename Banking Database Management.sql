use BankingDB;
CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);

describe Customers;

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

Describe Accounts;
Describe Transactions;
describe Branches;
describe AccountBranches;
describe Loans;

ALTER TABLE Customers
ADD DateOfBirth DATE;

describe Customers;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

#########################################
-- Add Primary Keys
ALTER TABLE Accounts
ADD CONSTRAINT PK_Accounts
PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD CONSTRAINT PK_Transactions
PRIMARY KEY (TransactionID);

ALTER TABLE Branches
ADD CONSTRAINT PK_Branches
PRIMARY KEY (BranchID);

ALTER TABLE Loans
ADD CONSTRAINT PK_Loans
PRIMARY KEY (LoanID);

alter table Accounts
add BranchID int;

alter table Accounts
add constraint FK_accounts_branches
foreign key (BranchID)
references Branches(BranchID);

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Transactions
ADD PRIMARY KEY (Transaction_ID);

describe Transactions;

alter table Transactions
add AccountID int;

alter table Transactions
add constraint FK_Transactions_accounts
foreign key(AccountID)
references Accounts(AccountID);

alter table Loans
add customers_id int;

describe Customers;

alter table Loans
add constraint FK_Loans_customers
foreign key(customers_id)
references Customers (customer_id);

-- lab 3
describe Customers;

Insert into Customers
(customer_id, First_name,last_name, email, phone , DatdeofBirth)
values
(101, "Rahul" , "Sharmma", "rahul@gmail.com", "9999999999", "1998-04-15");

select * from Customers;

select * from Accounts;

insert into Accounts
(AccountID,customer_id,	AccouuntType, Balance)
values
(210, 101, "savings", 25000);

insert into Customers
(customer_id,First_name, last_name, email , phone , DatdeofBirth)
values
(102,"anjali", "Arora", "anjali@gmail.com", "8888888888", "2000-04-15"),
(103,"Abhishek", "Bhosale", "abhi@gmail.com", "7777777777","2011-05-09"),
(104,"harshal","baglane","harshal@gmail.com", "9898989898","2007-06-11"),
(105,"sanket","barguje","sanket@gmail.com","8787878787","2008-07-18");

insert into  Accounts
(AccountID, customer_id , AccouuntType, Balance )
values
(211,102,"savings",10000),
(212,103,"credit",25000),
(213,104,"zero balance",30000),
(214,105,"credit",50000);

select * from Transactions;

insert into Transactions
(Transaction_ID,TransactionDate,Amount,TransactionType)
values
(101,"2000-05-11" , 2000, "UPI"),
(102,"2005-03-22",5000,"check"),
(103,"2004-05-03", 6000, "UPI"),
(104,"2002-08-25",1000,"Net banking"),
(105,"2026-09-21",14000,"UPI");

select * from Branches;

insert into Branches
(BranchID,BranchName,BranchAddress,BranchPhone)
values
(1,"kotakpune","pune",9999999999),
(2,"SBIchennai","chennai",9854789654),
(3,"BOBbaramati","Baramati",9632145789),
(4,"HDFCmumbai","Mumbai",9988547456),
(5,"kotaknashik","Nashik",9988774563);

select * from loans;

insert into loans
(LoanID,LoanAmount,InterestRate,StartDate,EndDate)
values
(1,25000,"12","2000-08-09","2000-11-21"),
(2,35000,"14","2002-12-03","2003-09-22"),
(3,45000,"9","2005-05-08","2010-06-22"),
(4,80000,"12","2023-07-15","2024-09-12"),
(5,150000,"15","2025-08-21","2026-12-22");

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET phone='9999999999'
WHERE customer_id=101;

select * from Customers
where customer_id = 101;

update Customers
SET email ='rahul.sharma@gmail.com'
where customer_id=101;

select * from Customers
where customer_id =101;

update Accounts
SET Balance = 30000
where AccountID = 211;

select * from Accounts
where AccountID = 211;

Delete from Transactions
where Transaction_ID = 104;

select * from Transactions;

delete from Accounts
where AccountID = 212;

select * from Accounts;

delete from Transactions
where Transaction_ID = 101;

select * from Transactions;

-- lab4 

use bankingdb;

select * from customers;

Select First_name , last_name , email , phone
from customers;

select * from Accounts;

select AccountID , AccouuntType , Balance
from Accounts;

select * from Accounts
where AccouuntType = "savings";

select * from Accounts
where Balance > 25000;

select * from Transactions;

select * from Transactions
where Amount Between 5000 And 20000;

select * from customers
where customer_id in (101,102,103);

select * from customers
where First_name like "R%";

select AccountID , AccouuntType, Balance , customer_id , BranchID
from Accounts;

select * from Transactions
where Amount between 1000 and 10000;

select * from customers
where customer_id in (104,105);

select * from customers
where last_name like "%e";

select * from customers
order by First_name asc;

select * from Accounts
order by Balance desc;

select distinct AccouuntType
from Accounts;

select * from Accounts
order by Balance desc
limit 3;

select * from Transactions
limit 5 offset 2;

select * from customers 
order by last_name asc;

select * from Transactions
order by Amount desc limit 5;

select distinct TransactionType
from Transactions;

select * from Transactions
limit 4 offset 3;

select * from customers
where phone is null;

select * from customers
where email is not null;

select * from customers
where email is null;

select * from Accounts
where Balance is not null;

select AccountId
	Balance,
    case
		when Balance >= 50000 then "Premium Account"
        when Balance >= 250000 then "Standard Account"
        else "Basic Account"
	End as AccountCategory
From Accounts;

select * from Transactions;

select Transaction_ID 
	Amount,
    case
		when Amount >=5000 then "High Transaction"
        when Amount >=3000 then "Medium Transaction"
        else "Low Transaction"
	End as TransactionAmount
from Transactions;

select * from accounts;

select AccountID,
		balance,
        Rank() over(order by balance desc)
from Accounts;

select Transaction_ID
	Amount,
    sum(Amount) over(order by TransactionDate) as RunningTotal
from Transactions;

select Transaction_ID
	Amount,
    avg(Amount) over () as AverageTransaction
From Transactions;

select * from customers;

select 
	Balance,
    rank() over (order by balance) as customerRank
from accounts;

select * from Transactions;

select AccountID
	Balance,
    sum(Balance) over() as runningtotal
from accounts;

select Transaction_ID,
	max(Amount) over() as Maximumtransaction
from Transactions;

-- lab 5
select * from customers;

SELECT *
FROM customers
WHERE First_name LIKE 'A%';

select *
from customers
where email like '%gmail%';

select *
from customers
where last_name like '%e';

select *
from customers
where First_name like "R%";

select *
from customers
where email like "%@gmail%";

select *
from customers
where last_name like "%P";

select *
from customers
where phone like "%99";

select * 
from accounts
where AccouuntType IN ('saving','credit');

select * from Transactions;

select * 
from Transactions
where TransactionType in ("check","Withdrawl");

select *
from customers
where customer_id in (101,102,105);

select * from accounts;

select *
from accounts
where AccouuntType in ("salary","savings");

select *
from transactions
where TransactionType in ("Payment","Deposit");

select *
from customers
where customer_id in (103,104);

select * 
from accounts
where AccountID in (210,211,213);

select *
from customers
order by last_name asc;

select *
from accounts
order by balance desc;

select *
from transactions
order by TransactionDate desc;

select * 
from customers
order by First_name asc;

select *
from accounts
order by AccouuntType asc;

select * 
from transactions
order by Amount desc;

select *
from customers
order by DatdeofBirth;

select *
from accounts
order by Balance desc
limit 5;

select *
from customers
limit 3;

select *
from transactions
limit 5 offset 3;

select *
from transactions
order by Amount desc
limit 3;

select * 
from customers
limit 4;

select * 
from customers
limit 3 offset 2;

select *
from transactions
limit 5;

select *
from accounts
where AccouuntType = "savings"
order by Balance desc;

select *
from customers
where First_name like "A%"
limit 5;

select *
from transactions
where TransactionType in ("savings","Deposits")
order by TransactionDate desc;

-- lab 6 

select * from customers;


select 
First_name,
upper(First_name) as upeerCaseName
from customers;

select 
First_name,
lower(First_name) as lowercaseName
from customers;

select 
First_name,
length(First_name) as  NameLength
from customers;

select 
First_name,
Left(First_name,3) as initials
from  customers;

select 
concat(First_name,' - ',last_name) as FullName
from customers;

select Round(1256.75) as Rounded_Value;

select ceil(1256.25) as ceiling_value;

select floor(1256.75) as floor_value;

select abs(-2500) as Absolute_value;

select mod(25,4) as remainder;

select * from customers;

select curdate();

select now();

select 
customer_id,
year(datdeofbirth) as birthyear
from customers;

select
customer_id,
month(datdeofbirth) as Birthmonth
from customers;

select 
customer_id,
datediff(current_date(),datdeofbirth) as days
from customers;

select
	First_name,
    datdeofbirth,
    if(year(datdeofbirth) <= 1995,
    "Adult",
    "young") as category
from customers;

select 
	First_name,
    ifnull(phone,"Not available") as phonenumber
from customers;

SELECT 
GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    First_name,
    NULLIF(First_name,'Priya') AS Result
FROM Customers;
    
select sum(Balance) as total_balance
from accounts;

select avg(Balance) as avg_balance1
from accounts;

select max(Balance) as max_balance
from accounts;

select min(Balance) as min_balance
from accounts;

select count(*) as total_accounts
from accounts;

select 
	AccouuntType,
    sum(Balance) as total_balance
from accounts
group by AccouuntType;

select * from accounts;

SELECT 
    AccouuntType,
    SUM(Balance) AS TotalBalance
FROM accounts
GROUP BY AccouuntType
HAVING SUM(Balance) > 25000;

-- lab 7

Select
    LoanID,
    customers_id, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

select * from loans;

SELECT
    LoanID,
    customers_id,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    customers_id,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    customers_id,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY customers_id
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, customers_id,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    customers_id,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, customers_id, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;

-- lab 8
select * from Transactions;

select a.AccountID,a.AccouuntType,a.Balance,
		t.Transaction_ID,t.TransactionDate,t.TransactionType,t.Amount
from Accounts a
inner join Transactions t
on a.AccountID = t.AccountID;

select a.AccountID,a.AccouuntType,a.Balance,
		t.Transaction_ID,t.TransactionDate,t.TransactionType,t.Amount
from accounts a
left join Transactions t
on a.AccountID = t.AccountID;

select 
	a.AccountID,a.AccouuntType,a.Balance,
	t.Transaction_ID,t.TransactionDate,t.TransactionType,t.Amount
from accounts a
inner join transactions t
on a.AccountID = t.AccountID
where t.TransactionType = "Deposit";

select 
	a.AccountID,a.AccouuntType,a.Balance,
	t.Transaction_ID,t.TransactionDate,t.TransactionType,t.Amount
from accounts a
inner join transactions t
on a.AccountID = t.AccountID
where a.Balance > 30000
order by a.Balance desc;