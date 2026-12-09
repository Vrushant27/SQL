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