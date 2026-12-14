# AI Accelerator Hub - SQL Assessment (v4.1)

> DRAFT for trainer review - Days 1 to 7

**Name:** B. SRILATHA  
**Date:** 10-12-2026  
**Total marks:** 100  
**Time:** 2 hours  
**Questions:** 32

---

AI Accelerator Hub - SQL Assessment (v4.1)

DRAFT for trainer review - Days 1 to 7

Name: _B. SRILATHA____    Batch: ____________    Date: _10-12-2026    Engine used (MySQL 8.0 / SQLite 3.25+): ____________

Total marks: 100      Time: 2 hours      Questions: 32

| SETUP - do this first (5 minutes) / 1. Use MySQL 8.0 or SQLite 3.25 or newer. Windows functions and CTEs (WITH) need MySQL 8.0+ or SQLite 3.25+. / 2. Load the matching script: AIAH_SQL_Sample_Data_v4_1_MySQL.sql (MySQL) or AIAH_SQL_Sample_Data_v4_1_SQLite.sql (SQLite). It creates and fills the four tables printed below. / 3. SQLite only: run  PRAGMA foreign_keys = ON;  in every new session, otherwise foreign keys are not checked. / 4. Exact values: Status is written Success or Failed. Account_Type is Savings or Current. Dates are text like 2025-03-31. Customers.City is the customer's CURRENT city. / 5. Treat 2025-07-01 as "today" in every question. Do not use CURDATE() or NOW(), so that everyone gets the same answer. / 6. Where MySQL and SQLite differ, the question says so and you may answer in the engine you chose. Everything else works the same in both. / 7. Percentages: write 100.0 * ... (not 100 *) so the division is not whole-number, and ROUND as the question says. |
| --- |

## Instructions

Answer every question. Marks are shown in brackets; Section C questions carry the most marks.

Write the SQL only; you do not have to paste the output, but run your query on the sample data to check it.

Name output columns exactly as the question says and keep the order asked.

Sort exactly as asked. Use only what was taught in the course (Days 1 to 7).

If two answers are possible (MySQL or SQLite), either is accepted.

## The database

Four tables. Every row is printed here so you can check your answers by hand. Leads has no foreign key on purpose: it is a list from marketing that may hold dirty or unmatched data.

Customers

| Column | Type | Key / rule |
| --- | --- | --- |
| Customer_ID | INT | PK |
| Customer_Name | VARCHAR(100) | NOT NULL |
| City | VARCHAR(50) |  |
| Customer_Type | VARCHAR(20) |  |
| Email | VARCHAR(100) |  |
| Joined_Date | DATE |  |

| Customer_ID | Customer_Name | City | Customer_Type | Email | Joined_Date |
| --- | --- | --- | --- | --- | --- |
| 1 | Asha Rao | Hyderabad | Retail | asha@mail.in | 2024-01-10 |
| 2 | Bharat Kumar | Hyderabad | Business | bharat@mail.in | 2024-02-15 |
| 3 | Chitra Nair | Hyderabad | Retail | NULL | 2024-03-20 |
| 4 | Deepak Shah | Mumbai | Business | deepak@mail.in | 2024-04-18 |
| 5 | Esha Verma | Chennai | Retail | esha@mail.in | 2024-06-01 |
| 6 | Farhan Ali | Mumbai | Retail | NULL | 2024-07-12 |
| 7 | Gita Menon | Hyderabad | Business | gita@mail.in | 2024-09-05 |
| 8 | Hari Prasad | Pune | Retail | NULL | 2025-01-15 |
| 9 | Isha Reddy | Hyderabad | Retail | isha@mail.in | 2025-02-10 |
| 10 | Jai Mehta | Pune | Business | jai@mail.in | 2025-03-01 |

Accounts

| Column | Type | Key / rule |
| --- | --- | --- |
| Account_ID | INT | PK |
| Customer_ID | INT | FK -> Customers(Customer_ID) |
| Account_Type | VARCHAR(20) |  |
| Current_Balance | INT |  |
| Opened_Date | DATE |  |

| Account_ID | Customer_ID | Account_Type | Current_Balance | Opened_Date |
| --- | --- | --- | --- | --- |
| 101 | 1 | Savings | 150000 | 2024-01-10 |
| 102 | 1 | Current | 50000 | 2024-05-02 |
| 103 | 2 | Current | 500000 | 2024-02-15 |
| 104 | 2 | Savings | 120000 | 2024-02-15 |
| 105 | 3 | Savings | 80000 | 2024-03-20 |
| 106 | 4 | Current | 500000 | 2024-04-18 |
| 107 | 5 | Savings | 25000 | 2024-06-01 |
| 108 | 5 | Savings | 25000 | 2024-08-09 |
| 109 | 6 | Savings | 200000 | 2024-07-12 |
| 110 | 7 | Current | 300000 | 2024-09-05 |
| 111 | 9 | Savings | 90000 | 2025-02-10 |
| 112 | 8 | Savings | 40000 | 2025-01-15 |

Transactions

| Column | Type | Key / rule |
| --- | --- | --- |
| Transaction_ID | INT | PK |
| Account_ID | INT | FK -> Accounts(Account_ID) |
| Transaction_Date | DATE |  |
| Transaction_Type | VARCHAR(20) |  |
| Amount | INT |  |
| Channel | VARCHAR(20) |  |
| Status | VARCHAR(10) |  |

| Transaction_ID | Account_ID | Transaction_Date | Transaction_Type | Amount | Channel | Status |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 101 | 2025-01-05 | Deposit | 20000 | NetBanking | Success |
| 2 | 101 | 2025-01-20 | Withdrawal | 5000 | ATM | Success |
| 3 | 102 | 2025-01-22 | Deposit | 8000 | UPI | Success |
| 4 | 103 | 2025-02-02 | Transfer | 100000 | NetBanking | Success |
| 5 | 103 | 2025-02-10 | Withdrawal | 15000 | ATM | Failed |
| 6 | 104 | 2025-02-14 | Deposit | 30000 | UPI | Success |
| 7 | 105 | 2025-02-18 | Withdrawal | 2000 | ATM | Success |
| 8 | 106 | 2025-03-01 | Transfer | 250000 | NetBanking | Success |
| 9 | 106 | 2025-03-05 | Deposit | 40000 | UPI | Success |
| 10 | 107 | 2025-03-09 | Deposit | 5000 | UPI | Failed |
| 11 | 109 | 2025-03-12 | Deposit | 60000 | UPI | Success |
| 12 | 109 | 2025-03-25 | Withdrawal | 10000 | ATM | Success |
| 13 | 110 | 2025-03-28 | Transfer | 75000 | NetBanking | Success |
| 14 | 101 | 2025-03-30 | Deposit | 12000 | UPI | Success |
| 15 | 104 | 2025-04-08 | Deposit | 45000 | Card | Success |
| 16 | 103 | 2025-04-15 | Transfer | 60000 | NetBanking | Success |
| 17 | 112 | 2025-04-18 | Deposit | 15000 | UPI | Success |
| 18 | 111 | 2025-04-22 | Deposit | 35000 | UPI | Success |
| 19 | 108 | 2025-04-25 | Withdrawal | 3000 | ATM | Failed |
| 20 | 110 | 2025-05-03 | Deposit | 25000 | Card | Success |
| 21 | 110 | 2025-05-10 | Withdrawal | 20000 | ATM | Success |
| 22 | 101 | 2025-05-14 | Deposit | 18000 | UPI | Success |
| 23 | 106 | 2025-05-20 | Transfer | 90000 | NetBanking | Success |
| 24 | 111 | 2025-05-27 | Withdrawal | 5000 | ATM | Success |
| 25 | 102 | 2025-05-30 | Deposit | 7000 | UPI | Success |
| 26 | 103 | 2025-06-04 | Deposit | 80000 | NetBanking | Success |
| 27 | 102 | 2025-06-09 | Withdrawal | 4000 | ATM | Success |
| 28 | 104 | 2025-06-12 | Transfer | 55000 | NetBanking | Failed |
| 29 | 112 | 2025-06-18 | Deposit | 22000 | Card | Success |
| 30 | 110 | 2025-06-21 | Deposit | 30000 | UPI | Success |
| 31 | 111 | 2025-06-25 | Deposit | 40000 | Card | Success |
| 32 | 107 | 2025-06-28 | Deposit | 6000 | UPI | Failed |

Leads

| Column | Type | Key / rule |
| --- | --- | --- |
| Lead_ID | INT | PK |
| Lead_Name | VARCHAR(100) |  |
| City | VARCHAR(50) |  |
| Source | VARCHAR(20) |  |
| Customer_ID | INT |  |

| Lead_ID | Lead_Name | City | Source | Customer_ID |
| --- | --- | --- | --- | --- |
| 1 | Asha Rao | Hyderabad | Web | 1 |
| 2 | Kiran Patel | Pune | WEB | NULL |
| 3 | Deepak Shah | Mumbai | referral | 4 |
| 4 | Lakshmi Iyer | Chennai | Referral | NULL |
| 5 | Hari Prasad | Pune | web | 8 |
| 6 | Manoj Gupta | Mumbai | event | 99 |
| 7 | Neha Singh | Hyderabad | EVENT | NULL |
| 8 | Kiran Patel | Pune | web | NULL |

## Section A - Foundations (Days 1 to 4)  (6 questions, 9 marks)

### Q1.  [1 mark]  (Day 1)

A bank manager asks: "Which of our customers are likely to stop using the app next month?" Which type of analytics is this?

- A.  Descriptive: what happened

- B.  Diagnostic: why it happened

- C.  Predictive: what may happen

- D.  Prescriptive: what we should do

Your answer:

### Q2.  [1 mark]  (Day 2)

The Leads table has the same source written as " Web", "WEB " and "web", and the same person entered twice. In the analytics lifecycle, which stage fixes this before analysis?

- A.  Clean

- B.  Collect

- C.  Visualise

- D.  Report

Your answer:

### Q3.  [1 mark]  (Day 3)

A mobile app sends one customer together with a nested list of that customer's orders to a server. Which file format fits this best?

- A.  CSV

- B.  Excel (.xlsx)

- C.  JSON

- D.  Plain TXT

Your answer:

### Q4.  [1 mark]  (Day 4)

Accounts.Customer_ID is a FOREIGN KEY to Customers.Customer_ID. You INSERT an account with Customer_ID = 99 but there is no customer 99. What happens?

- A.  The row is saved and Customer_ID becomes NULL

- B.  The INSERT is rejected with a foreign-key error

- C.  The row is saved and customer 99 is created automatically

- D.  The row is saved but hidden from SELECT

Your answer:

### Q5.  [1 mark]  (Day 4)

A student can take many courses and a course has many students. How does a relational database model this?

- A.  Put all the course names in one cell of the Students table

- B.  Put one Student_ID column in Courses and one Course_ID column in Students

- C.  Repeat the student's details in every row of Courses

- D.  Add a third table, Enrolments, holding Student_ID and Course_ID as foreign keys

Your answer:

### Q6.  [4 marks]  (Day 4)

Write CREATE TABLE statements for two tables. Branches: Branch_ID (whole number, primary key), Branch_Name (text up to 100, required, and no two branches may share a name), City (text up to 50, default "Hyderabad"). Staff: Staff_ID (whole number, primary key), Staff_Name (text up to 100, required), Branch_ID (whole number) that must refer to Branches. Create them in the right order.

Your answer:

## Section B - Core SQL (Days 5 to 7)  (19 questions, 42 marks)

### Q7.  [1 mark]  (Day 5)

Which cities have Business customers, leaving out Pune? Show each city once (column City), in alphabetical order.

Your answer:

### Q8.  [2 marks]  (Day 5)

List Customer_Name and City of Retail customers whose name does NOT start with the letter A and who live in Hyderabad or Chennai. Sort by Customer_Name.

Your answer:

### Q9.  [2 marks]  (Day 5)

Among Success transactions made through UPI or Card, dated from 2025-04-01 to 2025-06-30 (both days included) with Amount from 20000 to 100000 (both included), show the three biggest. Columns: Transaction_ID, Transaction_Date, Amount, Channel. Biggest first.

Your answer:

### Q10.  [1 mark]  (Day 5)

Some customers have no email on file. List Customer_ID and Customer_Name of customers whose Email is missing, in Customer_ID order.

Your answer:

### Q11.  [2 marks]  (Day 6)

In ONE query on Customers return three numbers: All_Rows (how many customers), With_Email (how many have an email) and Cities (how many different cities).

Your answer:

### Q12.  [2 marks]  (Day 2 + Day 6)

Data cleaning check: the same lead may have been entered twice. List each Lead_Name and City that appears more than once in Leads, with Times (how many times).

Your answer:

### Q13.  [3 marks]  (Day 6)

For Success transactions only, show for each Channel: Txns (how many), Total (sum of Amount), Average (average Amount rounded to 2 decimals), Smallest and Largest. Keep only channels with at least 5 transactions. Biggest Total first.

Your answer:

### Q14.  [2 marks]  (Day 6)

List the Success UPI transactions with the customer who made them. Columns: Customer_Name, Account_Type, Transaction_ID, Amount. Sort by Transaction_ID.

Your answer:

### Q15.  [3 marks]  (Day 6)

Show EVERY customer, even one with no account. Columns: Customer_Name, Accounts (how many accounts), Total_Balance (sum of Current_Balance, 0 if none). Biggest Total_Balance first; ties by Customer_Name.

Your answer:

### Q16.  [3 marks]  (Day 6)

Leads comes from marketing; Leads.Customer_ID is empty for people who are not customers yet, and lead 6 points to a customer number that does not exist. (a) [1] Show EVERY lead with the customer name if there is a match: Lead_ID, Lead_Name, Customer_Name. Sort by Lead_ID. (b) [2] Show EVERY customer and EVERY lead, matched where possible: Customer_Name, Lead_ID, Lead_Name. Sort by Customer_Name, then Lead_ID. Neither MySQL nor older SQLite has a FULL JOIN keyword; use the Day 6 workaround.

Your answer:

### Q17.  [2 marks]  (Day 7)

Which customers have at least one account with a balance ABOVE the average balance of all accounts? Show Customer_Name once each, alphabetical. Use a subquery.

Your answer:

### Q18.  [2 marks]  (Day 7)

Use EXISTS to list the customers who have at least one Failed transaction on any of their accounts. Show Customer_ID and Customer_Name, in Customer_ID order.

Your answer:

### Q19.  [3 marks]  (Day 7)

Show the accounts whose Current_Balance is above the AVERAGE balance of their OWN customer's accounts. Columns: Account_ID, Customer_ID, Current_Balance. Sort by Account_ID. Use a correlated subquery.

Your answer:

### Q20.  [2 marks]  (Day 7)

(a) [1] Write ONE query that lists Customer_Name of customers who live in Hyderabad together with Customer_Name of customers whose Customer_Type is Business, so a customer who is both appears only once. Sort by Customer_Name. (b) [1] How many rows would the same query return if you used UNION ALL instead?

Your answer:

### Q21.  [2 marks]  (Day 7)

Label each account with a Band: High if Current_Balance is 300000 or more, Medium if it is 100000 or more (but below 300000), otherwise Low. Show Account_ID, Current_Balance, Band, sorted by Account_ID.

Your answer:

### Q22.  [2 marks]  (Day 7)

Rank the accounts inside each Account_Type by balance, highest first. Columns: Account_Type, Account_ID, Current_Balance, Row_No (ROW_NUMBER, ties broken by smaller Account_ID first), Rnk (RANK), Dense_Rnk (DENSE_RANK). Sort by Account_Type, then Row_No.

Your answer:

### Q23.  [2 marks]  (Day 7)

For the Success transactions of accounts 101 and 103, show Account_ID, Transaction_ID, Transaction_Date, Amount, Prev_Amount (the Amount of the account's previous Success transaction), Next_Amount (the Amount of its next Success transaction) and Amount_Change (Amount minus Prev_Amount). Sort by Account_ID, Transaction_Date.

Your answer:

### Q24.  [3 marks]  (Day 7)

For leads 1, 2, 3 and 5 show: Lead_ID; Clean_Source (the Source with spaces trimmed from both ends and in lower case); First_Name (the part of Lead_Name before the first space); Name_Length (number of characters in Lead_Name); Label (Lead_Name, then " - ", then City); Short_City (City with "Hyderabad" replaced by "HYD"). Use the string functions of the engine you chose.

Your answer:

### Q25.  [3 marks]  (Day 7)

Treat 2025-07-01 as "today". For customers 1, 4 and 8 show: Customer_ID; Joined_On (Joined_Date as dd-mm-yyyy); Joined_Year; Days_With_Bank (days from Joined_Date to today); Years_With_Bank (whole years from Joined_Date to today); Review_Date (Joined_Date plus 30 days). Use the date functions of the engine you chose.

Your answer:

## Section C - Big analytics questions (Days 5 to 7 combined)  (7 questions, 49 marks)

Each question is a real business question. Use CTEs, joins, subqueries, CASE, window functions and aggregates together in ONE query. Marks are for: correct rows, correct output columns and order, and a clear, correct method.

### Q26.  [7 marks]  (Days 5-7)  Monthly revenue trend

BUSINESS QUESTION: The head of payments wants the month-by-month trend of successful money moved. For each month that has Success transactions, show Txn_Month (text like 2025-02), Total (sum of Amount), Prev_Total (the previous month's Total), Month_Change (Total minus Prev_Total), Change_Pct (Month_Change as a percentage of Prev_Total, rounded to 1 decimal) and Trend (First month for the first row, otherwise Up, Down or Flat). Sort by Txn_Month.

Tables used: Transactions  (columns, keys and all rows are printed in the Database section).

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Txn_Month, Total, Prev_Total, Month_Change, Change_Pct, Trend (sorted by Txn_Month)

Your answer:

### Q27.  [7 marks]  (Days 5-7)  Top 2 customers in every city

BUSINESS QUESTION: The regional heads want to reward the two best customers in each city. Using Success transactions only, find each customer's total (Total_Success) across all their accounts, then keep the top 2 customers per city. Show City, City_Rank (1 or 2), Customer_Name and Total_Success. Rank by Total_Success, highest first; if two customers tie, the one whose name comes first alphabetically ranks higher. Customers with no Success transaction do not appear. Sort by City, then City_Rank.

Tables used: Customers, Accounts, Transactions  (columns, keys and all rows are printed in the Database section).

Customers(Customer_ID, Customer_Name, City, Customer_Type, Email, Joined_Date)

Accounts(Account_ID, Customer_ID, Account_Type, Current_Balance, Opened_Date)

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: City, City_Rank, Customer_Name, Total_Success (sorted by City, City_Rank)

Your answer:

### Q28.  [8 marks]  (Days 5-7)  Customer value segments

BUSINESS QUESTION: Marketing wants to segment ALL customers by how much successful money they moved. For every customer (including those with no Success transaction) show Customer_Name, Txn_Count (number of Success transactions), Total_Success (sum of Success Amount, 0 if none), Segment (Platinum if Total_Success is 300000 or more, Gold if 100000 or more, Silver if above 0, otherwise Inactive), Above_Avg (Yes if Total_Success is above the average Total_Success of ALL customers, including those with 0; otherwise No) and Value_Rank (RANK by Total_Success, highest first). Sort by Value_Rank, then Customer_Name.

Tables used: Customers, Accounts, Transactions  (columns, keys and all rows are printed in the Database section).

Customers(Customer_ID, Customer_Name, City, Customer_Type, Email, Joined_Date)

Accounts(Account_ID, Customer_ID, Account_Type, Current_Balance, Opened_Date)

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Customer_Name, Txn_Count, Total_Success, Segment, Above_Avg, Value_Rank (sorted by Value_Rank, Customer_Name)

Your answer:

### Q29.  [7 marks]  (Days 5-7)  Latest transaction per account

BUSINESS QUESTION: Operations wants to see, for each account, its most recent Success transaction and how long ago it was (treat 2025-07-01 as "today"). Show Customer_Name, Account_ID, Last_Txn_Date, Transaction_Type, Amount and Days_Since (days from Last_Txn_Date to today). Accounts with no Success transaction do not appear. If an account has two transactions on the same date, the one with the larger Transaction_ID is the latest. Sort by Account_ID. Use the date function of the engine you chose.

Tables used: Customers, Accounts, Transactions  (columns, keys and all rows are printed in the Database section).

Customers(Customer_ID, Customer_Name, City, Customer_Type, Email, Joined_Date)

Accounts(Account_ID, Customer_ID, Account_Type, Current_Balance, Opened_Date)

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Customer_Name, Account_ID, Last_Txn_Date, Transaction_Type, Amount, Days_Since (sorted by Account_ID)

Your answer:

### Q30.  [7 marks]  (Days 5-7)  Customers gone quiet (anti-join)

BUSINESS QUESTION: The retention team wants customers who HAVE an account but have made NO Success transaction in the last 90 days (on or after 2025-04-02; treat 2025-07-01 as "today"). Show Customer_Name, City, Total_Balance (sum of Current_Balance over all their accounts) and Last_Success (the date of their most recent Success transaction ever, or the word Never if they have none). Biggest Total_Balance first. Use NOT EXISTS.

Tables used: Customers, Accounts, Transactions  (columns, keys and all rows are printed in the Database section).

Customers(Customer_ID, Customer_Name, City, Customer_Type, Email, Joined_Date)

Accounts(Account_ID, Customer_ID, Account_Type, Current_Balance, Opened_Date)

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Customer_Name, City, Total_Balance, Last_Success (sorted by Total_Balance, biggest first)

Your answer:

### Q31.  [6 marks]  (Days 5-7)  Activation by joining-year cohort

BUSINESS QUESTION: Growth wants to know how many customers of each joining-year cohort became active. A customer is "active" if they have at least one Success transaction. For each Join_Year (the year of Joined_Date, as a number or text) and Customer_Type show Customers (how many customers), Active_Customers (how many of them are active), Active_Pct (Active_Customers as a percentage of Customers, rounded to 1 decimal) and Total_Success (sum of their Success Amount, 0 if none). Count each customer once even if they have many accounts and transactions. Sort by Join_Year, then Customer_Type.

Tables used: Customers, Accounts, Transactions  (columns, keys and all rows are printed in the Database section).

Customers(Customer_ID, Customer_Name, City, Customer_Type, Email, Joined_Date)

Accounts(Account_ID, Customer_ID, Account_Type, Current_Balance, Opened_Date)

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Join_Year, Customer_Type, Customers, Active_Customers, Active_Pct, Total_Success (sorted by Join_Year, Customer_Type)

Your answer:

### Q32.  [7 marks]  (Days 5-7)  Channel mix by month

BUSINESS QUESTION: The payments team wants to see how the channels share each month and how each channel grows. Using Success transactions, for every month and Channel show Txn_Month (text like 2025-02), Channel, Total (sum of Amount), Month_Share_Pct (this channel's Total as a percentage of ALL channels' Total in that month, rounded to 1 decimal), Month_Rank (RANK of the channel inside the month, biggest Total = 1) and Running_Total (the channel's cumulative Total from the first month up to this month). Sort by Txn_Month, then Channel.

Tables used: Transactions  (columns, keys and all rows are printed in the Database section).

Transactions(Transaction_ID, Account_ID, Transaction_Date, Transaction_Type, Amount, Channel, Status)

Output columns and order: Txn_Month, Channel, Total, Month_Share_Pct, Month_Rank, Running_Total (sorted by Txn_Month, Channel)

Your answer:
