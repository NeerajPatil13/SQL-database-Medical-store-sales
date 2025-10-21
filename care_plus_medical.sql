-- Create database and use database 
CREATE DATABASE CareplusMedicalStore;
USE CareplusMedicalStore;

-- creating  Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL,
    Descriptions TEXT
);

-- creating Suppliers Table
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(150) NOT NULL,
    ContactNumber VARCHAR(20),
    Email VARCHAR(100),
    Address TEXT
);


-- 3. Medicines Table
CREATE TABLE Medicines (
    MedicineID INT PRIMARY KEY AUTO_INCREMENT,
    MedicineName VARCHAR(150) NOT NULL,
    CategoryID INT,
    Brand VARCHAR(100),
    Price DECIMAL(10,2) NOT NULL,
    ExpiryDate DATE,
	Stock INT DEFAULT 0,
    SupplierID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- creating  Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    customer_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone bigint,
    City varchar(200)
);

--  creating Orders Table (medicine stored directly in order)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    MedicineID INT,
    Quantity INT NOT NULL,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status varchar(200) DEFAULT 'Pending',
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (MedicineID) REFERENCES Medicines(MedicineID)
);

-- creating  Payments Table
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod varchar(200) NOT NULL,
    PaymentStatus varchar(200) DEFAULT 'Pending',
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


-- inserting categories
INSERT INTO Categories (CategoryName, Descriptions) VALUES
('Pain Relief', 'Medicines to relieve pain and inflammation'),
('Antibiotics', 'Medicines to treat bacterial infections'),
('Vitamins & Supplements', 'Nutritional and dietary supplements'),
('Cough & Cold', 'Medicines for cough, cold, and flu relief'),
('Digestive Health', 'Medicines for acidity, indigestion, and stomach issues'),
('Skin Care', 'Ointments, creams, and skin medicines'),
('Diabetes Care', 'Medicines and supplements for diabetes management'),
('Heart Care', 'Medicines for heart and blood pressure'),
('Eye Care', 'Eye drops and vision support medicines'),
('First Aid', 'Basic first aid and emergency care products');


-- inserting suppliers 
INSERT INTO Suppliers (SupplierName, ContactNumber, Email, Address) VALUES
('Apollo Pharma Distributors', '9876543210', 'apollo@pharma.com', 'Kalyan, Maharashtra'),
('Medilife Healthcare', '9823456789', 'sales@medilife.com', 'Thane, Maharashtra'),
('HealthPlus Suppliers', '9765432109', 'info@healthplus.com', 'Dadar, Maharashtra'),
('Sunrise Medicos', '9654321098', 'sunrise@medicos.com', 'Mumbai, Maharashtra'),
('WellCare Pharma', '9543210987', 'contact@wellcare.com', 'Borivali, Maharashtra'),
('LifeLine Distributors', '9432109876', 'lifeline@distributors.com', 'Kalyan, Maharashtra'),
('MediSure Supplies', '9321098765', 'medisure@supply.com', 'Thane, Maharashtra'),
('TrustCare Pharma', '9210987654', 'trustcare@pharma.com', 'Dadar, Maharashtra'),
('Bharat Medicos', '9109876543', 'bharat@medicos.com', 'Mumbai, Maharashtra'),
('Ayushman Distributors', '9008765432', 'ayushman@distributors.com', 'Borivali, Maharashtra');

-- inserting meds
INSERT INTO Medicines (MedicineName, CategoryID, Brand, Price, ExpiryDate, Stock, SupplierID) VALUES
('Paracetamol 500mg', 1, 'Calpol', 12.50, '2026-05-12', 120, 1),
('Ibuprofen 400mg', 1, 'Brufen', 25.00, '2027-03-20', 80, 2),
('Amoxicillin 500mg', 2, 'Mox', 55.00, '2025-12-30', 50, 3),
('Ciprofloxacin 500mg', 2, 'Ciplox', 60.00, '2026-08-15', 40, 4),
('Vitamin C 500mg', 3, 'Celin', 35.00, '2027-09-10', 200, 5),
('Multivitamin Tablets', 3, 'Supradyn', 85.00, '2027-02-15', 150, 6),
('Cough Syrup 100ml', 4, 'Ascoril', 45.00, '2025-10-12', 60, 7),
('Cold Tablet', 4, 'D-Cold Total', 30.00, '2026-01-25', 90, 8),
('Antacid Syrup 200ml', 5, 'Digene', 50.00, '2026-06-05', 70, 9),
('Ointment 15g', 6, 'BoroPlus', 25.00, '2026-11-15', 110, 10),
('Metformin 500mg', 7, 'Glycomet', 45.00, '2027-03-12', 130, 1),
('Amlodipine 5mg', 8, 'Amlong', 40.00, '2026-12-20', 85, 2),
('Eye Drops 10ml', 9, 'Refresh Tears', 110.00, '2025-09-30', 55, 3),
('Cotton Roll 100g', 10, 'Medicare', 15.00, '2028-01-01', 300, 4),
('Dettol Antiseptic 500ml', 10, 'Dettol', 180.00, '2028-05-10', 95, 5),
('Azithromycin 500mg', 2, 'Azithral', 70.00, '2026-09-15', 65, 6),
('Calcium Tablets 500mg', 3, 'Shelcal', 90.00, '2027-11-05', 140, 7),
('ORS Powder 21g', 5, 'Electral', 18.00, '2028-03-12', 250, 8),
('Burn Ointment 25g', 6, 'Silverex', 65.00, '2026-07-20', 75, 9),
('Blood Pressure Monitor', 8, 'Omron', 1850.00, '2030-01-01', 20, 10);


-- inserting customers (15 rows)
INSERT INTO Customers (CustomerID, customer_Name, Email, Phone, City) VALUES
(1, 'Santosh Salunke', 'santoshsalunke@gmail.com', 9876543210, 'Ambernath'),
(2, 'Aanay Shrivastav', 'aanayshrivastav@gmail.com', 9823456789, 'Kalyan'),
(3, 'Divyal Patil', 'divyalpatil@gmail.com', 9765432109, 'Badlapur'),
(4, 'Avinash Shukla', 'avinashshukla@gmail.com', 9654321098, 'Ulhasnagar'),
(5, 'Neeraj Patil', 'meerajpatil@gmail.com', 9543210987, 'Vitthalwadi'),
(6, 'Aniket Yadav', 'aniketyadav@gmail.com', 9432109876, 'Thakurli'),
(7, 'Rohan Nair', 'rohannair@gmail.com', 9321098765, 'Dombivili'),
(8, 'Pooja Mehta', 'poojamehta@gmail.com', 9210987654, 'Thakurli'),
(9, 'Ankit Yadav', 'ankityadav@gmail.com', 9109876543, 'Ambernath'),
(10, 'Kiran Das', 'kirandas@gmail.com', 9008765432, 'Badlapur'),
(11, 'Deepak Choudhary', 'deepakchoudhary@gmail.com', 8897654321, 'Badlapur'),
(12, 'Meera Joshi', 'meerajoshi@gmail.com', 8786543210, 'Badlapur'),
(13, 'Sahil Khan', 'sahilkhan@gmail.com', 8675432109, 'kalyan'),
(14, 'Ishita Banerjee', 'ishitabanerjee@gmail.com', 8564321098, 'ulhasnagar'),
(15, 'Aditya Kulkarni', 'adityakulkarni@gmail.com', 8453210987, 'Aurangabad');

-- inserting order_items
INSERT INTO Orders (CustomerID, MedicineID, Quantity, Status, TotalAmount) VALUES
(1, 1, 2, 'Completed', 25.00),
(2, 3, 1, 'Pending', 55.00),
(3, 5, 3, 'Completed', 105.00),
(4, 6, 2, 'Shipped', 170.00),
(5, 8, 1, 'Completed', 30.00),
(6, 2, 1, 'Pending', 25.00),
(7, 10, 4, 'Completed', 100.00),
(8, 11, 2, 'Completed', 90.00),
(9, 12, 3, 'Shipped', 120.00),
(10, 4, 1, 'Pending', 60.00),
(11, 7, 1, 'Completed', 45.00),
(12, 14, 5, 'Completed', 75.00),
(13, 15, 1, 'Completed', 180.00),
(14, 13, 1, 'Pending', 110.00),
(15, 9, 2, 'Shipped', 100.00);

-- inserting in payments
INSERT INTO Payments (OrderID, Amount, PaymentMethod, PaymentStatus) VALUES
(1, 25.00, 'UPI', 'Completed'),
(2, 55.00, 'Cash', 'Pending'),
(3, 105.00, 'Credit Card', 'Completed'),
(4, 170.00, 'Debit Card', 'Completed'),
(5, 30.00, 'UPI', 'Completed'),
(6, 25.00, 'Cash', 'Pending'),
(7, 100.00, 'UPI', 'Completed'),
(8, 90.00, 'Net Banking', 'Completed'),
(9, 120.00, 'Debit Card', 'Completed'),
(10, 60.00, 'Cash', 'Pending'),
(11, 45.00, 'UPI', 'Completed'),
(12, 75.00, 'Cash', 'Completed'),
(13, 180.00, 'UPI', 'Completed'),
(14, 110.00, 'Credit Card', 'Pending'),
(15, 100.00, 'Debit Card', 'Completed');

-- show tables 
select* from medicines;
select* from categories;
select* from suppliers;
select* from customers;
select* from orders;
select* from payments;



-- sorting filtering
--  Medicines expiring in 2026
SELECT MedicineName, ExpiryDate
FROM Medicines
WHERE YEAR(ExpiryDate) = 2026;

-- Customers from Kalyan
SELECT * FROM Customers
WHERE City = 'Kalyan';

--  Most expensive medicines
SELECT MedicineName, Price
FROM Medicines
ORDER BY Price DESC
LIMIT 5;

--  Low stock medicines (less than 50)
SELECT MedicineName, Stock
FROM Medicines
WHERE Stock < 50;

--  Orders with Pending status
SELECT * FROM Orders
WHERE Status = 'Pending';

-- Reports
-- Total sales amount
SELECT SUM(TotalAmount) AS TotalSales FROM Orders;

--  Total orders per customer
SELECT c.customer_Name, COUNT(o.OrderID) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.customer_Name;

-- Total revenue per medicine
SELECT m.MedicineName, SUM(o.TotalAmount) AS Revenue
FROM Medicines m
JOIN Orders o ON m.MedicineID = o.MedicineID
GROUP BY m.MedicineName
ORDER BY Revenue DESC;


-- Mark an order as Completed
UPDATE Orders
SET Status = 'Completed'
WHERE OrderID = 3;

--  update stock (analysis: customer bought a product)
UPDATE medicines
SET 
    stock = stock - 1
WHERE
   MedicineName= "Azithromycin 500mg";

-- Update payment status to Paid
UPDATE Payments
SET PaymentStatus = 'Paid'
WHERE PaymentID = 1;


-- Orders with customer name and medicine name
SELECT o.OrderID, c.customer_Name, m.MedicineName, o.Quantity, o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Medicines m ON o.MedicineID = m.MedicineID;

--  Medicines with category and supplier name
SELECT m.MedicineName, c.CategoryName, s.SupplierName
FROM Medicines m
JOIN Categories c ON m.CategoryID = c.CategoryID
JOIN Suppliers s ON m.SupplierID = s.SupplierID;

-- Payments with order details and customer name
SELECT p.PaymentID, c.customer_Name, p.Amount, p.PaymentMethod, p.PaymentStatus
FROM Payments p
JOIN Orders o ON p.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID;
 
 --  Customers who ordered at least one medicine
SELECT DISTINCT c.CustomerID, c.customer_Name, c.City
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;

--  Medicines with their supplier and category details
SELECT m.MedicineName, m.Brand, c.CategoryName, s.SupplierName, s.ContactNumber
FROM Medicines m
JOIN Categories c ON m.CategoryID = c.CategoryID
JOIN Suppliers s ON m.SupplierID = s.SupplierID;

--  Orders with full details (Customer, Medicine, Supplier)
SELECT o.OrderID, c.customer_Name, m.MedicineName, s.SupplierName, o.Quantity, o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Medicines m ON o.MedicineID = m.MedicineID
JOIN Suppliers s ON m.SupplierID = s.SupplierID;

-- Payments with related Customer and Medicine
SELECT p.PaymentID, c.customer_Name, m.MedicineName, p.Amount, p.PaymentMethod, p.PaymentStatus
FROM Payments p
JOIN Orders o ON p.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Medicines m ON o.MedicineID = m.MedicineID;

-- Suppliers who provided medicines that were ordered
SELECT DISTINCT s.SupplierID, s.SupplierName, s.Address
FROM Suppliers s
JOIN Medicines m ON s.SupplierID = m.SupplierID
JOIN Orders o ON m.MedicineID = o.MedicineID;

-- Total sales per city
SELECT c.City, SUM(o.TotalAmount) AS TotalSales
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.City
ORDER BY TotalSales DESC;

--  Top 3 customers by total purchase amount
SELECT c.customer_Name, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.customer_Name
ORDER BY TotalSpent DESC
LIMIT 3;

--  Top-selling medicines by quantity sold
SELECT m.MedicineName, SUM(o.Quantity) AS TotalQuantitySold
FROM Medicines m
JOIN Orders o ON m.MedicineID = o.MedicineID
GROUP BY m.MedicineName
ORDER BY TotalQuantitySold DESC;

--  Revenue generated by each supplier
SELECT s.SupplierName, SUM(o.TotalAmount) AS SupplierRevenue
FROM Suppliers s
JOIN Medicines m ON s.SupplierID = m.SupplierID
JOIN Orders o ON m.MedicineID = o.MedicineID
GROUP BY s.SupplierName
ORDER BY SupplierRevenue DESC;

--  Monthly sales report
SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS Month, SUM(o.TotalAmount) AS MonthlySales
FROM Orders o
GROUP BY Month
ORDER BY Month ASC;

 -- Customers with the highest order count
SELECT c.customer_Name, COUNT(o.OrderID) AS OrderCount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.customer_Name
ORDER BY OrderCount DESC;

--  Suppliers providing more than 3 types of medicines
SELECT s.SupplierName, COUNT(m.MedicineID) AS TotalMedicines
FROM Suppliers s
JOIN Medicines m ON s.SupplierID = m.SupplierID
GROUP BY s.SupplierName
HAVING TotalMedicines > 3;


--  Medicines expiring in next 6 months
SELECT MedicineName, ExpiryDate
FROM Medicines
WHERE ExpiryDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 6 MONTH)
ORDER BY ExpiryDate ASC;

--  Customers who have spent more than ₹2000
SELECT c.customer_Name, SUM(o.TotalAmount) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.customer_Name
HAVING TotalSpent > 2000
ORDER BY TotalSpent DESC;

--  Most expensive medicines with stock details
SELECT MedicineName, Price, Stock
FROM Medicines
ORDER BY Price DESC;

--  top cities with most customers
SELECT 
    city, COUNT(*) AS customers
FROM
    customers
GROUP BY city
ORDER BY customers DESC;

--  most selling Medicine
SELECT 
    m.medicinename, SUM(o.quantity) AS total_sold
FROM
    orders o
        JOIN
    medicines m  ON o.medicineid = m.medicineid
GROUP BY m.medicinename
ORDER BY total_sold DESC
LIMIT 5;

--  payment method usage
SELECT 
    paymentmethod, COUNT(*) AS transactions
FROM
    payments
GROUP BY paymentmethod
ORDER BY transactions DESC;


--  orders by date
SELECT 
    orderdate, COUNT(*) AS total_orders
FROM
    orders
GROUP BY orderdate
ORDER BY orderdate;

--  avg order value per customer
SELECT 
    c.customer_name, AVG(o.totalamount) AS avg_order_ammount
FROM
    customers c
        JOIN
    orders o ON c.customerid = o.customerid
GROUP BY c.customer_name;
 -- rank per category
SELECT 
    c.CategoryName,
    m.MedicineName,
    SUM(o.Quantity) AS TotalSold,
    RANK() OVER (PARTITION BY c.CategoryName ORDER BY SUM(o.Quantity) DESC) AS SalesRank
FROM Orders o
JOIN Medicines m ON o.MedicineID = m.MedicineID
JOIN Categories c ON m.CategoryID = c.CategoryID
GROUP BY c.CategoryName, m.MedicineName
ORDER BY c.CategoryName, SalesRank;


-- meds sold mopre than avg
SELECT 
    m.MedicineName,
    SUM(o.Quantity) AS TotalSold
FROM Orders o
JOIN Medicines m ON o.MedicineID = m.MedicineID
GROUP BY m.MedicineName
HAVING SUM(o.Quantity) > (
    SELECT AVG(TotalQty)
    FROM (
        SELECT SUM(o2.Quantity) AS TotalQty
        FROM Orders o2
        JOIN Medicines m2 ON o2.MedicineID = m2.MedicineID
        GROUP BY m2.MedicineName
    ) AS sub
)
ORDER BY TotalSold DESC;
