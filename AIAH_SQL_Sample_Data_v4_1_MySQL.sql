-- AI Accelerator Hub SQL Assessment v4.1: sample data (fictional). Load this file exactly; do not edit the rows.
-- For MySQL 8.0 or newer. Run in MySQL Workbench or: mysql -u root -p < AIAH_SQL_Sample_Data_v4_1_MySQL.sql
CREATE DATABASE IF NOT EXISTS aiah_bank;
USE aiah_bank;
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Leads;
DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Accounts;
DROP TABLE IF EXISTS Customers;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Customers (
  Customer_ID INT PRIMARY KEY, Customer_Name VARCHAR(100) NOT NULL, City VARCHAR(50), Customer_Type VARCHAR(20), Email VARCHAR(100), Joined_Date DATE);
CREATE TABLE Accounts (
  Account_ID INT PRIMARY KEY, Customer_ID INT, Account_Type VARCHAR(20), Current_Balance INT, Opened_Date DATE,
  FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID));
CREATE TABLE Transactions (
  Transaction_ID INT PRIMARY KEY, Account_ID INT, Transaction_Date DATE, Transaction_Type VARCHAR(20), Amount INT, Channel VARCHAR(20), Status VARCHAR(10),
  FOREIGN KEY (Account_ID) REFERENCES Accounts(Account_ID));
CREATE TABLE Leads (
  Lead_ID INT PRIMARY KEY, Lead_Name VARCHAR(100), City VARCHAR(50), Source VARCHAR(20), Customer_ID INT);
-- Leads.Customer_ID has NO foreign key on purpose: it is NULL for people who are not customers yet, and lead 6 points to a customer id (99) that does not exist.

INSERT INTO Customers VALUES
(1,'Asha Rao','Hyderabad','Retail','asha@mail.in','2024-01-10'),
(2,'Bharat Kumar','Hyderabad','Business','bharat@mail.in','2024-02-15'),
(3,'Chitra Nair','Hyderabad','Retail',NULL,'2024-03-20'),
(4,'Deepak Shah','Mumbai','Business','deepak@mail.in','2024-04-18'),
(5,'Esha Verma','Chennai','Retail','esha@mail.in','2024-06-01'),
(6,'Farhan Ali','Mumbai','Retail',NULL,'2024-07-12'),
(7,'Gita Menon','Hyderabad','Business','gita@mail.in','2024-09-05'),
(8,'Hari Prasad','Pune','Retail',NULL,'2025-01-15'),
(9,'Isha Reddy','Hyderabad','Retail','isha@mail.in','2025-02-10'),
(10,'Jai Mehta','Pune','Business','jai@mail.in','2025-03-01');
INSERT INTO Accounts VALUES
(101,1,'Savings',150000,'2024-01-10'),
(102,1,'Current',50000,'2024-05-02'),
(103,2,'Current',500000,'2024-02-15'),
(104,2,'Savings',120000,'2024-02-15'),
(105,3,'Savings',80000,'2024-03-20'),
(106,4,'Current',500000,'2024-04-18'),
(107,5,'Savings',25000,'2024-06-01'),
(108,5,'Savings',25000,'2024-08-09'),
(109,6,'Savings',200000,'2024-07-12'),
(110,7,'Current',300000,'2024-09-05'),
(111,9,'Savings',90000,'2025-02-10'),
(112,8,'Savings',40000,'2025-01-15');
INSERT INTO Transactions VALUES
(1,101,'2025-01-05','Deposit',20000,'NetBanking','Success'),
(2,101,'2025-01-20','Withdrawal',5000,'ATM','Success'),
(3,102,'2025-01-22','Deposit',8000,'UPI','Success'),
(4,103,'2025-02-02','Transfer',100000,'NetBanking','Success'),
(5,103,'2025-02-10','Withdrawal',15000,'ATM','Failed'),
(6,104,'2025-02-14','Deposit',30000,'UPI','Success'),
(7,105,'2025-02-18','Withdrawal',2000,'ATM','Success'),
(8,106,'2025-03-01','Transfer',250000,'NetBanking','Success'),
(9,106,'2025-03-05','Deposit',40000,'UPI','Success'),
(10,107,'2025-03-09','Deposit',5000,'UPI','Failed'),
(11,109,'2025-03-12','Deposit',60000,'UPI','Success'),
(12,109,'2025-03-25','Withdrawal',10000,'ATM','Success'),
(13,110,'2025-03-28','Transfer',75000,'NetBanking','Success'),
(14,101,'2025-03-30','Deposit',12000,'UPI','Success'),
(15,104,'2025-04-08','Deposit',45000,'Card','Success'),
(16,103,'2025-04-15','Transfer',60000,'NetBanking','Success'),
(17,112,'2025-04-18','Deposit',15000,'UPI','Success'),
(18,111,'2025-04-22','Deposit',35000,'UPI','Success'),
(19,108,'2025-04-25','Withdrawal',3000,'ATM','Failed'),
(20,110,'2025-05-03','Deposit',25000,'Card','Success'),
(21,110,'2025-05-10','Withdrawal',20000,'ATM','Success'),
(22,101,'2025-05-14','Deposit',18000,'UPI','Success'),
(23,106,'2025-05-20','Transfer',90000,'NetBanking','Success'),
(24,111,'2025-05-27','Withdrawal',5000,'ATM','Success'),
(25,102,'2025-05-30','Deposit',7000,'UPI','Success'),
(26,103,'2025-06-04','Deposit',80000,'NetBanking','Success'),
(27,102,'2025-06-09','Withdrawal',4000,'ATM','Success'),
(28,104,'2025-06-12','Transfer',55000,'NetBanking','Failed'),
(29,112,'2025-06-18','Deposit',22000,'Card','Success'),
(30,110,'2025-06-21','Deposit',30000,'UPI','Success'),
(31,111,'2025-06-25','Deposit',40000,'Card','Success'),
(32,107,'2025-06-28','Deposit',6000,'UPI','Failed');
INSERT INTO Leads VALUES
(1,'Asha Rao','Hyderabad',' Web',1),
(2,'Kiran Patel','Pune','WEB ',NULL),
(3,'Deepak Shah','Mumbai','referral',4),
(4,'Lakshmi Iyer','Chennai','Referral',NULL),
(5,'Hari Prasad','Pune','web',8),
(6,'Manoj Gupta','Mumbai','event',99),
(7,'Neha Singh','Hyderabad','EVENT ',NULL),
(8,'Kiran Patel','Pune','web',NULL);
