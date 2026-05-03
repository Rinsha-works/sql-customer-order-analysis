-- ============================================================
-- FILE 01: CREATE TABLES
-- FrostOnline SQL Customer Order Analysis Project
-- ============================================================

CREATE DATABASE IF NOT EXISTS frostonline;
USE frostonline;

-- TABLE 1: categories
CREATE TABLE IF NOT EXISTS categories (
  CategoryID      INT PRIMARY KEY,
  CategoryName    VARCHAR(50) NOT NULL,
  DescriptionText VARCHAR(255)
);

-- TABLE 2: customers
CREATE TABLE IF NOT EXISTS customers (
  CustomerID   INT PRIMARY KEY,
  CustomerName VARCHAR(100) NOT NULL,
  ContractName VARCHAR(100),
  Address      VARCHAR(255),
  City         VARCHAR(50),
  PostalCode   VARCHAR(20),
  Country      VARCHAR(50)
);

-- TABLE 3: employees
CREATE TABLE IF NOT EXISTS employees (
  EmployeeID INT PRIMARY KEY,
  LastName   VARCHAR(50) NOT NULL,
  FirstName  VARCHAR(50) NOT NULL,
  BirthDate  DATE,
  Photo      VARCHAR(100),
  Notes      TEXT
);

-- TABLE 4: shippers
CREATE TABLE IF NOT EXISTS shippers (
  ShipperID   INT PRIMARY KEY,
  ShipperName VARCHAR(100) NOT NULL,
  Phone       VARCHAR(20)
);

-- TABLE 5: suppliers
CREATE TABLE IF NOT EXISTS suppliers (
  SupplierID    INT PRIMARY KEY,
  SuppliersName VARCHAR(100) NOT NULL,
  ContactName   VARCHAR(100),
  Address       VARCHAR(255),
  City          VARCHAR(50),
  PostalCode    VARCHAR(20),
  Country       VARCHAR(50),
  Phone         VARCHAR(30)
);

-- TABLE 6: products (depends on suppliers, categories)
CREATE TABLE IF NOT EXISTS products (
  ProductID   INT PRIMARY KEY,
  ProductName VARCHAR(100) NOT NULL,
  SuppliersID INT,
  CategoryID  INT,
  Unit        VARCHAR(50),
  Price       DECIMAL(10,2),
  FOREIGN KEY (SuppliersID) REFERENCES suppliers(SupplierID),
  FOREIGN KEY (CategoryID)  REFERENCES categories(CategoryID)
);

-- TABLE 7: orders (depends on customers, employees, shippers)
CREATE TABLE IF NOT EXISTS orders (
  OrderID    INT PRIMARY KEY,
  CustomerID INT,
  EmployeeID INT,
  OrderDate  DATE,
  ShipperID  INT,
  FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
  FOREIGN KEY (EmployeeID) REFERENCES employees(EmployeeID),
  FOREIGN KEY (ShipperID)  REFERENCES shippers(ShipperID)
);

-- TABLE 8: ordersdetails (depends on orders, products)
CREATE TABLE IF NOT EXISTS ordersdetails (
  OrderDetailID INT PRIMARY KEY,
  OrderID       INT,
  ProductID     INT,
  Quantity      INT,
  FOREIGN KEY (OrderID)   REFERENCES orders(OrderID),
  FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);

-- Verify
SHOW TABLES;
