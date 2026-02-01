CREATE TABLE CustomerAccountsummary(
AccountNumber INTEGER,
AccountHoldername VARCHAR(20),
TransactionDate Date,
TransactionType VARCHAR(20),
TransactionAmount NUMERIC( 10,2 ))

SELECT* FROM CustomerAccountsummary;

INSERT INTO CustomerAccountsummary (AccountNumber,AccountHoldername,TransactionDate,TransactionType,TransactionAmount) VALUES (1001,'Ravi Sharma','2023-07-01','Deposit',5000.00),(1001,'Ravi Sharma','2023-07-05','Withdrawal',1000.00),(1001,'Ravi Sharma','2023-07-10','Deposit',2000.00),(1002,'Priya Gupta','2023-07-02','Deposit',3000.00),(1002,'Priya Gupta','2023-07-08','Withdrawal',500.00),(1003,'Vikram Patel','2023-07-04','Deposit',10000.00),(1003,'Vikram Patel','2023-07-09','Withdrawal',2000.00)

SELECT * FROM CustomerAccountsummary

--results

SELECT AccountNumber,AccountHoldername,to_char(sum(CASE WHEN TransactionType LIKE 'Deposit' THEN TransactionAmount WHEN TransactionType LIKE 'Withdrawal' THEN - TransactionAmount ELSE 0 END),'FM999990.00') AS Totalbalance FROM CustomerAccountsummary GROUP BY AccountNumber,AccountHoldername ORDER BY AccountNumber  

