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
