# Q 1 . CUSTOMER TABLE 
# CREATING DATABASE FOR TABLE
CREATE DATABASE data_transformer;

# USING TABLE 
USE data_transformer;

# CREATING TABLE NAME CUSTOMERS 
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

# INSERTING DATA INTO TABLE
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John', 'Doe',   'john.doe@email.com',   '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Rohan', 'Mehta', 'rohan.mehta@example.com', '2025-03-19'),
(4, 'Ananya', 'Desai', 'ananya.desai@example.com', '2025-04-27'),
(5, 'Vikram', 'Nair', 'vikram.nair@example.com', '2025-06-08'),
(6, 'Meera', 'Iyer', 'meera.iyer@example.com', '2025-07-15'),
(7, 'Kabir', 'Verma', 'kabir.verma@example.com', '2025-09-02'),
(8, 'Sneha', 'Kulkarni', 'sneha.kulkarni@example.com', '2025-10-21'),
(9, 'Arjun', 'Joshi', '  arjun.joshi@example.com  ', '2025-11-30'),
(10, 'Neha', 'Rao', 'neha.rao@example.com', '2026-01-14');

# RETREVING ALL CUSTOMERS FROM DATA
SELECT * FROM CUSTOMERS;


# Q 2. ORDERS TABLE 
# CREATING TABLE NAME ORDERS
CREATE TABLE ORDERS (
ORDERID INT PRIMARY KEY ,
CUSTOMERID INT,
ORDERDATE DATE ,
TOTALAMOUNT DECIMAL(10,2),
FOREIGN KEY (CUSTOMERID) REFERENCES CUSTOMERS (CUSTOMERID)

);

# INSERTING DATA INTO TABLE 
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2025-03-25', 640.75),
(104, 1, '2025-05-04', 4120.00),
(105, 4, '2025-06-11', 999.99),
(106, 5, '2025-07-22', 5350.25),
(107, 6, '2025-09-10', 1249.00),
(108, 7, '2025-10-29', 3180.50),
(109, 8, '2025-12-05', 799.00),
(110, 10, '2026-02-02', 6450.80);

# RETREVING ALL ORDERS FROM DATTA
SELECT * FROM ORDERS;

# Q 3 EMPLOYEE TABLE 
# CREATING TABLE NAME EMPLOYEES
CREATE TABLE EMPLOYEES (
EMPLOYEEID INT PRIMARY KEY,
FIRSTNAME varchar(20),
LASTNAME varchar(20),
DEPARTMENT varchar(20),
HIREDATE DATE,
SALARY DECIMAL(10,2)
);

# INSERTING DATA INTO TABLE 
INSERT INTO EMPLOYEES (EMPLOYEEID,FIRSTNAME,LASTNAME,DEPARTMENT,HIREDATE,SALARY) VALUES
(1, "MARK", "JOHNSON", "SALES" , "2020-01-15" , 50000.00),
(2 , "SUSAN" , "LEE", "HR" , "2021-03-20" , 55000.00),
(3, 'Rahul', 'Desai', 'Sales', '2023-01-10', 62000.00),
(4, 'Pooja', 'Trivedi', 'HR', '2023-04-18', 54000.50),
(5, 'Karan', 'Joshi', 'Engineering', '2023-08-22', 91000.00),
(6, 'Divya', 'Modi', 'Finance', '2024-01-05', 73500.75),
(7, 'Siddharth', 'Rana', 'Marketing', '2024-05-14', 60500.00),
(8, 'Ritu', 'Chauhan', 'Sales', '2024-09-30', 66000.25),
(9, 'Harsh', 'Vyas', 'Support', '2025-02-11', 48500.00),
(10, 'Kavita', 'Bhatt', 'Engineering', '2025-06-25', 88000.00);

# RETREVING ALL EMPLOYEES FROM DATA
SELECT * FROM EMPLOYEES;

# Use case: Retrieve only those orders that have matching customer records. (Q1 - INNER JOIN)
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName, c.Email
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;


# Use case: Retrieve all customers, whether or not they have placed an order. (Q2 - LEFT JOIN)
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

# Use case: Retrieve all orders, whether or not a matching customer exists. (Q3 - RIGHT JOIN)
SELECT o.OrderID, o.OrderDate, o.TotalAmount,
       c.CustomerID, c.FirstName, c.LastName
FROM Customers c
RIGHT JOIN Orders o ON o.CustomerID = c.CustomerID;

# Use case: Retrieve all customers and all orders, including unmatched records. (Q4 - FULL OUTER JOIN)
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;

# Use case: Find customers whose orders are above the average order amount. (Q5 - Subquery)
SELECT * FROM Customers
WHERE CustomerID IN (
SELECT CustomerID FROM Orders
WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);

# Use case: Find employees whose salary is above the average salary. (Q6 - Subquery)
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

# Use case: Extract year and month from the order date. (Q7 - Date Functions)
SELECT OrderID, OrderDate,YEAR(OrderDate) AS  OrderYear,
MONTH(OrderDate) AS OrderMonth FROM Orders;

 # Use case: Find the number of days between the order date and the current date. (Q8 - Date Functions)
 SELECT OrderID, OrderDate,
DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

# Use case: Display the order date in a readable format. (Q9 - Date Formatting)
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedOrderDate FROM Orders;

# Use case: Combine first name and last name into a full name. (Q10 - CONCAT)
SELECT CustomerID,CONCAT(FirstName, ' ', LastName) AS FullName FROM Customers;

# Use case: Replace part of a string with another value. (Q11 - REPLACE)
SELECT CustomerID, FirstName,
       REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;

# Use case: Convert first name to uppercase and last name to lowercase. (Q12 - UPPER/LOWER)
SELECT CustomerID,
       UPPER(FirstName) AS FirstName_Upper,
       LOWER(LastName)  AS LastName_Lower
FROM Customers;

# Use case: Remove extra spaces from the email field. (Q13 - TRIM)
SELECT CustomerID, Email, TRIM(Email) AS TrimmedEmail FROM Customers;	

# Use case: Calculate the running total of order amounts. (Q14 - Window Function)
SELECT OrderID, OrderDate, TotalAmount,SUM(TotalAmount) OVER (ORDER BY OrderDate, OrderID) AS RunningTotal FROM Orders;

# Use case: Rank orders by total amount. (Q15 - RANK)
SELECT OrderID, TotalAmount,RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank FROM Orders;

# Use case: Assign a discount category based on the total amount. (Q16 - CASE)
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500  THEN '5% off'
           ELSE 'No discount'
       END AS Discount
FROM Orders;

# Use case: Categorize employee salaries as High, Medium, or Low. (Q17 - CASE)
SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 55000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;