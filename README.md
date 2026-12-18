# 🔄 Data Transformer: Advanced SQL Project

A comprehensive **MySQL** project that simulates a **Corporate Data Analysis System**.
It covers **Joins, Subqueries, Date Functions, String Functions, Window Functions and the CASE expression**, which are the skills needed to transform and analyse data for reporting.

![MySQL](https://img.shields.io/badge/MySQL-8.0+-blue?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Tables](https://img.shields.io/badge/Tables-3-green)
![Queries](https://img.shields.io/badge/Queries-17-purple)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## 📌 Project Overview

The system has three core parts:

1. **Customer Information Management**
2. **Sales Transaction Processing**
3. **Employee Performance Data**

**Database name:** `data_transformer`

---

## 🗂️ Database Design

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places

    CUSTOMERS {
        int CustomerID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date RegistrationDate
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        date OrderDate
        decimal TotalAmount
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar FirstName
        varchar LastName
        varchar Department
        date HireDate
        decimal Salary
    }
```

| Table | Rows | Description |
|---|---|---|
| **Customers** | 10 | Customer details and registration date |
| **Orders** | 10 | Sales transactions, linked to Customers by `CustomerID` (foreign key) |
| **Employees** | 10 | Employee department, hire date and salary |

---

## 🧾 All 17 Queries

### 🔗 Joins
| # | Query | Concept |
|---|---|---|
| 1 | Retrieve all orders and customer details where orders exist | `INNER JOIN` |
| 2 | Retrieve all customers and their orders (if any) | `LEFT JOIN` |
| 3 | Retrieve all orders and their customers (if any) | `RIGHT JOIN` |
| 4 | Retrieve all customers and all orders, regardless of matching | `FULL OUTER JOIN` (using `LEFT JOIN` + `UNION` + `RIGHT JOIN`) |

### 🧩 Subqueries
| # | Query | Concept |
|---|---|---|
| 5 | Customers who placed orders above the average amount | Subquery + `AVG()` |
| 6 | Employees with salary above the average salary | Subquery + `AVG()` |

### 📅 Date Functions
| # | Query | Concept |
|---|---|---|
| 7 | Extract year and month from `OrderDate` | `YEAR()`, `MONTH()` |
| 8 | Days between order date and current date | `DATEDIFF()`, `CURDATE()` |
| 9 | Format `OrderDate` as `DD-MMM-YYYY` | `DATE_FORMAT()` |

### 🔤 String Functions
| # | Query | Concept |
|---|---|---|
| 10 | Join first name and last name into a full name | `CONCAT()` |
| 11 | Replace 'John' with 'Jonathan' | `REPLACE()` |
| 12 | First name in uppercase, last name in lowercase | `UPPER()`, `LOWER()` |
| 13 | Remove extra spaces from the email | `TRIM()` |

### 📊 Window Functions
| # | Query | Concept |
|---|---|---|
| 14 | Running total of `TotalAmount` | `SUM() OVER (ORDER BY ...)` |
| 15 | Rank orders by `TotalAmount` | `RANK() OVER (...)` |

### 🎯 CASE Expressions
| # | Query | Concept |
|---|---|---|
| 16 | Discount based on amount (> 1000: 10% off, > 500: 5% off) | `CASE` |
| 17 | Categorize salaries as High, Medium or Low | `CASE` |

---

## 💡 Sample Queries and Results

**Q2: LEFT JOIN** (customer 9 has no order, so the order columns show `NULL`)
```sql
SELECT c.CustomerID, c.FirstName, c.LastName,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

**Q4: FULL OUTER JOIN** (MySQL has no `FULL OUTER JOIN`, so it is built with `UNION`)
```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```

**Q5: Customers with orders above the average** (average order amount is about 2314.15)
```sql
SELECT * FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID FROM Orders
    WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders)
);
```
Result: customers **1, 5, 7 and 10**.

**Q15: RANK()**
```sql
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS AmountRank
FROM Orders;
```
| OrderID | TotalAmount | AmountRank |
|---|---|---|
| 110 | 6450.80 | 1 |
| 106 | 5350.25 | 2 |
| 104 | 4120.00 | 3 |
| 108 | 3180.50 | 4 |
| 107 | 1249.00 | 5 |
| ... | ... | ... |

**Q16: CASE (discount)**
```sql
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% off'
           WHEN TotalAmount > 500  THEN '5% off'
           ELSE 'No discount'
       END AS Discount
FROM Orders;
```
| Discount | Orders |
|---|---|
| 10% off | 104, 106, 107, 108, 110 |
| 5% off | 103, 105, 109 |
| No discount | 101, 102 |

**Q17: CASE (salary category)**
```sql
SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 55000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;
```
| Category | Salary range | Employees |
|---|---|---|
| High | 55000 and above | 7 |
| Medium | 50000 to 54999 | 2 |
| Low | below 50000 | 1 |

---

## 🧠 SQL Concepts Covered

| Category | Concepts |
|---|---|
| **DDL** | `CREATE DATABASE`, `CREATE TABLE`, primary key, foreign key |
| **DML** | `INSERT` |
| **Joins** | `INNER`, `LEFT`, `RIGHT`, `FULL OUTER` (with `UNION`) |
| **Subqueries** | Nested `SELECT` with `IN` and `AVG()` |
| **Date functions** | `YEAR()`, `MONTH()`, `DATEDIFF()`, `CURDATE()`, `DATE_FORMAT()` |
| **String functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| **Window functions** | `SUM() OVER`, `RANK() OVER` |
| **Conditional logic** | `CASE WHEN ... THEN ... ELSE ... END` |

---

## ▶️ How to Run

1. Install **MySQL 8.0 or newer** and **MySQL Workbench**. Window functions (`RANK()`, `SUM() OVER`) need version 8.0+. Check yours with `SELECT VERSION();`
2. Open `data_transformer_project.sql` in MySQL Workbench.
3. Run the whole script (**Ctrl + Shift + Enter**).
4. Check the result grid after each `SELECT`.

> The script starts with `DROP DATABASE IF EXISTS data_transformer;`, so you can run it again and again without errors.

> Query 8 uses the current date (`CURDATE()`), so its result changes every day.

---

## 📁 Project Structure

```
data-transformer-sql-project/
├── data_transformer_project.sql
└── README.md
```

---

## 👤 Author

**SHAIKH AYAN**
GitHub: [SHAIKKH-000](https://github.com/SHAIKH-000)

⭐ If you liked this project, give it a star!
