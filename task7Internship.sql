-- Create sample tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert sample data
INSERT INTO Customers VALUES (1, 'Alice', 'New York');
INSERT INTO Customers VALUES (2, 'Bob', 'Los Angeles');
INSERT INTO Customers VALUES (3, 'Charlie', 'Chicago');

INSERT INTO Orders VALUES (101, 1, '2025-01-10', 250.00);
INSERT INTO Orders VALUES (102, 1, '2025-02-12', 400.00);
INSERT INTO Orders VALUES (103, 2, '2025-02-15', 150.00);
INSERT INTO Orders VALUES (104, 3, '2025-03-01', 300.00);

---------------------------------------------------
-- Task 7: Creating Views
---------------------------------------------------

-- 1. Simple View (select specific columns)
CREATE VIEW CustomerInfo AS
SELECT CustomerID, CustomerName, City
FROM Customers;

-- Usage
SELECT * FROM CustomerInfo;

-- 2. Complex View (join two tables)
CREATE VIEW CustomerOrders AS
SELECT c.CustomerName, c.City, o.OrderID, o.OrderDate, o.Amount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Usage
SELECT * FROM CustomerOrders;

-- 3. Aggregated View (total amount per customer)
CREATE VIEW CustomerTotalOrders AS
SELECT c.CustomerName, SUM(o.Amount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName;

-- Usage
SELECT * FROM CustomerTotalOrders;

-- 4. Using Views for Security (hiding sensitive columns)
CREATE VIEW SecureOrders AS
SELECT OrderID, CustomerID, Amount
FROM Orders;

-- Usage
SELECT * FROM SecureOrders;

---------------------------------------------------
-- Drop Views (if needed)
DROP VIEW CustomerInfo;
DROP VIEW CustomerOrders;
DROP VIEW CustomerTotalOrders;
DROP VIEW SecureOrders;
