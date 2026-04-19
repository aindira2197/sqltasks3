CREATE TABLE Users (
  id INT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  address VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20) NOT NULL
);

CREATE TABLE Accounts (
  id INT PRIMARY KEY,
  user_id INT NOT NULL,
  account_number VARCHAR(20) NOT NULL,
  account_type VARCHAR(50) NOT NULL,
  balance DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE Transactions (
  id INT PRIMARY KEY,
  account_id INT NOT NULL,
  transaction_type VARCHAR(50) NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  date DATE NOT NULL,
  FOREIGN KEY (account_id) REFERENCES Accounts(id)
);

CREATE TABLE Loans (
  id INT PRIMARY KEY,
  user_id INT NOT NULL,
  loan_amount DECIMAL(10,2) NOT NULL,
  interest_rate DECIMAL(5,2) NOT NULL,
  loan_term INT NOT NULL,
  payment_status VARCHAR(50) NOT NULL,
  FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE Payments (
  id INT PRIMARY KEY,
  loan_id INT NOT NULL,
  payment_amount DECIMAL(10,2) NOT NULL,
  payment_date DATE NOT NULL,
  FOREIGN KEY (loan_id) REFERENCES Loans(id)
);

INSERT INTO Users (id, name, email, password, address, phone_number) 
VALUES (1, 'John Doe', 'johndoe@example.com', 'password123', '123 Main St', '1234567890');

INSERT INTO Accounts (id, user_id, account_number, account_type, balance) 
VALUES (1, 1, '1234567890', 'Checking', 1000.00);

INSERT INTO Transactions (id, account_id, transaction_type, amount, date) 
VALUES (1, 1, 'Deposit', 500.00, '2022-01-01');

INSERT INTO Loans (id, user_id, loan_amount, interest_rate, loan_term, payment_status) 
VALUES (1, 1, 5000.00, 6.00, 60, 'Pending');

INSERT INTO Payments (id, loan_id, payment_amount, payment_date) 
VALUES (1, 1, 100.00, '2022-01-15');

SELECT * FROM Users;
SELECT * FROM Accounts;
SELECT * FROM Transactions;
SELECT * FROM Loans;
SELECT * FROM Payments;

SELECT u.name, a.account_number, t.transaction_type, t.amount 
FROM Users u 
JOIN Accounts a ON u.id = a.user_id 
JOIN Transactions t ON a.id = t.account_id;

SELECT l.loan_amount, l.interest_rate, p.payment_amount, p.payment_date 
FROM Loans l 
JOIN Payments p ON l.id = p.loan_id;

SELECT SUM(t.amount) AS total_balance 
FROM Transactions t 
WHERE t.transaction_type = 'Deposit';

SELECT COUNT(l.id) AS total_loans 
FROM Loans l 
WHERE l.payment_status = 'Pending';

SELECT AVG(p.payment_amount) AS average_payment 
FROM Payments p;

SELECT MAX(l.loan_amount) AS max_loan_amount 
FROM Loans l;

SELECT MIN(l.loan_amount) AS min_loan_amount 
FROM Loans l;

SELECT u.name, a.account_number, SUM(t.amount) AS total_balance 
FROM Users u 
JOIN Accounts a ON u.id = a.user_id 
JOIN Transactions t ON a.id = t.account_id 
GROUP BY u.name, a.account_number;

SELECT l.loan_amount, p.payment_amount, p.payment_date 
FROM Loans l 
JOIN Payments p ON l.id = p.loan_id 
WHERE l.payment_status = 'Pending';

SELECT u.name, a.account_number, t.transaction_type, t.amount 
FROM Users u 
JOIN Accounts a ON u.id = a.user_id 
JOIN Transactions t ON a.id = t.account_id 
WHERE t.transaction_type = 'Withdrawal';

SELECT l.loan_amount, l.interest_rate, p.payment_amount, p.payment_date 
FROM Loans l 
JOIN Payments p ON l.id = p.loan_id 
WHERE l.loan_term > 60;

SELECT SUM(t.amount) AS total_transactions 
FROM Transactions t 
WHERE t.date BETWEEN '2022-01-01' AND '2022-12-31';

SELECT u.name, a.account_number, SUM(t.amount) AS total_balance 
FROM Users u 
JOIN Accounts a ON u.id = a.user_id 
JOIN Transactions t ON a.id = t.account_id 
WHERE t.date BETWEEN '2022-01-01' AND '2022-12-31' 
GROUP BY u.name, a.account_number;

SELECT l.loan_amount, l.interest_rate, SUM(p.payment_amount) AS total_payments 
FROM Loans l 
JOIN Payments p ON l.id = p.loan_id 
WHERE l.payment_status = 'Pending' 
GROUP BY l.loan_amount, l.interest_rate;