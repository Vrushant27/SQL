Create DATABASE BankingDB;

use BankingDB;

create table Customers (
customer_id INT primary key,
First_name varchar(50),
last_name varchar(50),
email varchar(50),
phone int,
AccountCreationDate date
);

describe Customers;

create table Accounts (
AccountID INT,
AccouuntType varchar(20),
Balance Decimal(10,2)
);

Create Table Transactions (
Transaction_ID int,
TransactionDate date,
Amount Decimal(10,2),
TransactionType varchar(20)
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

Alter table Customers
add DatdeofBirth date;

alter table Customers
modify phone varchar(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

drop table AccountBranches;

alter table Customers
ADD primary key (customer_id);

alter table Accounts
Add customer_id int;

alter table Accounts
add constraint FK_Accounts_customers
foreign key (customer_id)
references Customers (customer_id);

alter table Customers
modify FirstName varchar(50) not null;

alter table Customers
ADD constraint uq_email unique (email);

