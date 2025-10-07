-- Create Database--
Create database GlobalGadget;
use GlobalGadget;

---Create Tables---
-- Customer Table--
CREATE TABLE Customers(

	[Customer_ID] INT IDENTITY(1,1) PRIMARY KEY,
	[First_name]		nvarchar (20)	NOT NULL,
	[last_name]		nvarchar(20) NOT NULL,
	[Billing_address] Text NOT NULL,
	[username] nvarchar(50) UNIQUE NOT NULL,
	[password_hash]   varchar(200) NOT NULL,
	[email]           varchar(100) NULL,
	[phone_number]    varchar(20),
	[date_of_birth]   Date   NOT NULL,
	[preferred_payment] varchar(30) NOT NULL,
	[account_status] varchar(20) NOT NULL DEFAULT 'active',
	[deactivation_date] Date NULL
	);	

    ALTER TABLE Customers
ADD CONSTRAINT PK_Customers PRIMARY KEY (Customer_ID);

ALTER TABLE Customers
ADD username nvarchar(50) Unique NOT NULL;
select * from Customers;

	------- create Suppliers table------------------------------------------
	CREATE TABLE Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(100) NOT NULL,
    ContactName NVARCHAR(100) NOT NULL,
    ContactEmail NVARCHAR(100) NOT NULL,
    ContactPhone NVARCHAR(20) NULL,
    Address NVARCHAR(200) NOT NULL
);
---------create products table-------------------------------------
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(150) NOT NULL,
    Category NVARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0), -- must be positive
    SupplierID INT NOT NULL,
    CONSTRAINT FK_Products_Supplier FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

--------create Inventory table-----------------------------------
CREATE TABLE Inventory (
    InventoryID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    StockLevel INT NOT NULL CHECK (StockLevel >= 0),
    LastUpdated DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Inventory_Product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

------------create Orders table----------------------------------------------
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    ShippingMethod NVARCHAR(50) NOT NULL,
    Status NVARCHAR(20) CHECK (Status IN ('Pending','Processing','Shipped','Delivered','Cancelled')) NOT NULL,
    CONSTRAINT FK_Orders_Customer FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID)
);

------------create orderDetails table--------------------------
CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_OrderDetails_Order FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-----------create Reviews table-------------------
CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    Customer_ID INT NOT NULL,
    ProductID INT NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    ReviewText NVARCHAR(500) NULL,
    ReviewDate DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Reviews_Customer FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    CONSTRAINT FK_Reviews_Product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

----Insert values into tables----------------------------------------------------------------
INSERT INTO Suppliers (SupplierName, ContactName, ContactEmail, ContactPhone, Address)
VALUES
('TechWorld Ltd', 'Alice Brown', 'alice@techworld.com', '1234567890', '123 Tech Street'),
('GadgetPro', 'Brian Smith', 'brian@gadgetpro.com', '2234567890', '456 Innovation Road'),
('NextGen Electronics', 'Carol Jones', 'carol@nextgen.com', '3234567890', '789 Future Ave'),
('SmartHub Supplies', 'David Lee', 'david@smarthub.com', '4234567890', '101 Smart Blvd'),
('FutureTech', 'Eva Green', 'eva@futuretech.com', '5234567890', '202 AI Drive'),
('GlobalElectro', 'Frank White', 'frank@globalelectro.com', '6234567890', '303 Global St'),
('MegaGadgets', 'Grace Hill', 'grace@megagadgets.com', '7234567890', '404 Mega Plaza');

INSERT INTO Products (ProductName, Category, Price, SupplierID)
VALUES
('Smartphone X', 'Electronics', 799.99, 1),
('Laptop Pro 15', 'Electronics', 1299.00, 2),
('Wireless Earbuds', 'Electronics', 149.50, 3),
('Smartwatch Z', 'Electronics', 299.99, 4),
('Premium Blender', 'Home Appliances', 199.99, 5),
('Gaming Console', 'Electronics', 499.00, 6),
('4K Television', 'Electronics', 899.00, 7);

INSERT INTO Inventory (ProductID, StockLevel)
VALUES
(1, 50),
(2, 20),
(3, 100),
(4, 30),
(5, 15),
(6, 40),
(7, 25);

INSERT INTO Customers (First_name, Last_name, Billing_address, password_hash, email, phone_number, date_of_birth, preferred_payment, account_status, deactivation_date,username)
VALUES
('John',   'Doe',      '1 Main Street',   'hash_pass123', 'john@example.com', '5551111', '1980-05-15', 'Credit Card', 'active', NULL,'johnd'),
('Mary',   'Johnson',  '2 High Street',     'hash_pass456', 'mary@example.com', '5552222', '1975-03-20', 'PayPal', 'active', NULL,'maryj'),
('Peter',  'Parker',   '3 Low Street',    'hash_web123', 'peter@dailybugle.com', '5553333', '1990-07-10', 'Debit Card', 'active', NULL,'spiderman'),
('Bruce',  'Wayne',    '100 Gotham St',    'hash_darkknight', 'bruce@wayne.com', '5554444', '1972-02-19', 'Credit Card', 'deactivated', '2024-01-01','batman'),
('Clark',  'Kent',     '200 Metropolis',  'hash_krypton', 'clark@dailyplanet.com', '5555555', '1985-06-18', 'Credit Card', 'active', NULL,'superman'),
('Diana',  'Prince',   '300 Amazon Rd',  'hash_lasso', 'diana@amazon.com', '5556666', '1988-12-25', 'PayPal', 'active', NULL,'wonderwoman'),
('Tony',   'Stark',    '10880 Malibu',  'hash_starktech','tony@stark.com', '5557777', '1970-05-29', 'Debit Card', 'active', NULL,'ironman');

INSERT INTO Orders (Customer_ID, OrderDate, ShippingMethod, Status)
VALUES
(1, '2025-09-20', 'Standard', 'Delivered'),
(2, '2025-09-21', 'Express', 'Delivered'),
(3, '2025-09-22', 'Standard', 'Processing'),
(4, '2025-09-23', 'Standard', 'Cancelled'),
(5, '2025-09-24', 'Express', 'Shipped'),
(6, '2025-09-25', 'Standard', 'Pending'),
(7, '2025-09-26', 'Express', 'Delivered');

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 799.99),
(1, 3, 2, 149.50),
(2, 2, 1, 1299.00),
(2, 5, 1, 199.99),
(3, 6, 1, 499.00),
(4, 4, 1, 299.99),
(5, 7, 2, 899.00),
(6, 3, 3, 149.50),
(7, 1, 1, 799.99),
(7, 2, 1, 1299.00);

INSERT INTO Reviews (Customer_ID, ProductID, Rating, ReviewText)
VALUES
(1, 1, 5, 'Amazing phone, super fast!'),
(1, 3, 4, 'Great sound quality, but battery could be better.'),
(2, 2, 5, 'Perfect laptop for work.'),
(2, 5, 3, 'Blender works well, but a bit noisy.'),
(7, 1, 4, 'Good phone, a little pricey.'),
(7, 2, 5, 'Outstanding laptop performance.'),
(7, 7, 5, 'Best TV I’ve ever owned.');

select * from Reviews;

------PART 2-----------------------------------------------------
--Check used to ensure price is above 0----

--Question 3-------------------------------
SELECT DISTINCT c.Customer_ID, c.First_name, c.Last_name, c.date_of_birth, c.email
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE DATEDIFF(YEAR, c.date_of_birth, GETDATE()) > 40
  AND p.Category = 'Premium';
  ---No customer falls under this category

  ----Creating a Stored Procedure--------------------------------------------------------
  ----Question 4------------------------

CREATE PROCEDURE SearchProductsByName
    @SearchTerm NVARCHAR(100)
AS
BEGIN
    SELECT DISTINCT p.ProductID, p.ProductName, p.Category, p.Price, o.OrderDate
    FROM Products p
    JOIN OrderDetails od ON p.ProductID = od.ProductID
    JOIN Orders o ON od.OrderID = o.OrderID
    WHERE p.ProductName LIKE '%' + @SearchTerm + '%'
    ORDER BY o.OrderDate DESC;
END;
GO
--B----
CREATE PROCEDURE GetTodayCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT o.OrderID, p.ProductName, p.Category, s.SupplierName, o.OrderDate
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    JOIN Suppliers s ON p.SupplierID = s.SupplierID
    WHERE o.Customer_ID = @CustomerID
      AND CAST(o.OrderDate AS DATE) = CAST(GETDATE() AS DATE);
END;
GO

-----c---------------
CREATE PROCEDURE UpdateSupplierDetails
    @SupplierID INT,
    @SupplierName NVARCHAR(100),
    @ContactName NVARCHAR(100),
    @ContactEmail NVARCHAR(100),
    @ContactPhone NVARCHAR(20),
    @Address NVARCHAR(200)
AS
BEGIN
    UPDATE Suppliers
    SET SupplierName = @SupplierName,
        ContactName = @ContactName,
        ContactEmail = @ContactEmail,
        ContactPhone = @ContactPhone,
        Address = @Address
    WHERE SupplierID = @SupplierID;
END;
GO

--------D----------------
CREATE PROCEDURE DeleteDeliveredOrder
    @OrderID INT
AS
BEGIN
    DELETE FROM OrderDetails WHERE OrderID = @OrderID;

    DELETE FROM Orders
    WHERE OrderID = @OrderID
      AND Status = 'Delivered';
END;
GO

-------Question 5----------------------------------------------------------------
CREATE VIEW vw_CustomerOrdersSummary
AS
SELECT 
    o.OrderID,
    o.OrderDate,
    c.First_name + ' ' + c.Last_name AS CustomerName,
    SUM(od.Quantity * od.UnitPrice) AS TotalCost,
    p.Category AS ProductCategory,
    s.SupplierName,
    r.Rating,
    r.ReviewText
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
JOIN Suppliers s ON p.SupplierID = s.SupplierID
LEFT JOIN Reviews r 
       ON r.ProductID = p.ProductID 
      AND r.Customer_ID = c.Customer_ID
GROUP BY 
    o.OrderID, o.OrderDate, c.First_name, c.Last_name,
    p.Category, s.SupplierName, r.Rating, r.ReviewText;

    SELECT * FROM vw_CustomerOrdersSummary; -----To view-------------------

    ---------Question 6-----------------------------------
    --Create a triggers------------
    CREATE TRIGGER trg_RestoreStockOnCancel
ON Orders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Only run if the order status changed to 'Cancelled'
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN deleted d ON i.OrderID = d.OrderID
        WHERE i.Status = 'Cancelled' AND d.Status <> 'Cancelled'
    )
    BEGIN
        UPDATE inv
        SET inv.StockLevel = inv.StockLevel + od.Quantity
        FROM Inventory inv
        JOIN OrderDetails od ON inv.ProductID = od.ProductID
        JOIN inserted i ON od.OrderID = i.OrderID
        WHERE i.Status = 'Cancelled';
    END
END;
GO

------Question 7--------------
SELECT 
    COUNT(DISTINCT o.OrderID) AS DeliveredElectronicsOrders
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.Status = 'Delivered'
  AND p.Category = 'Electronics';

  ---END---
