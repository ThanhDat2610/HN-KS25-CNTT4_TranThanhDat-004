CREATE DATABASE HACKATHON;
USE HACKATHON;

CREATE TABLE Customer(
	customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    customer_phone VARCHAR(15) NOT NULL UNIQUE,
    customer_address VARCHAR(255) NOT NULL
);

CREATE TABLE Product(
	product_id VARCHAR(5) PRIMARY KEY NOT NULL,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(20) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    order_quantity INT NOT NULL,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment(
	payment_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    order_id INT NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATE NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


INSERT INTO Customer
VALUES
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0987654321', 'Ha Noi'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0987654322', 'Ho Chi Minh'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0987654323', 'Danang'),
('C004', 'Phan Hoang Nam', 'nam.pham@example.com', '0987654324', 'Hue'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0987654325', 'Hai Phong');

INSERT INTO Product
VALUES
('P001', 'Laptop Dell', 'Electronics', 15000.00, 10),
('P002', 'iPhone 15', 'Electronics', 20000.00, 5),
('P003','T-Shirt', 'Clothing', 200.00, 50),
('P004', 'Running Shoes','Footwear', 1500.00, 20),
('P005', 'Table Lamp', 'Furniture', 500.00,15);

INSERT INTO Orders
VALUES
(1, 'C001', 'P001', '2025-06-01', 1, 15000.00),
(2, 'C002', 'P003', '2025-06-02', 2, 400.00),
(3, 'C003', 'P002', '2025-06-03', 1, 20000.00),
(4, 'C001', 'P004', '2025-06-03', 1, 1500.00),
(5, 'C005', 'P001', '2025-06-04', 2, 30000.00);

INSERT INTO Payment
VALUES
(1, 1, 'Banking','2025-06-01', 'Paid'),
(2, 2, 'Cash','2025-06-02',  'Paid'),
(3, 3, 'Credit Card','2025-06-03',  'Paid'),
(4, 1,'Banking',  '2025-06-04', 'Pending'),
(5, 5, 'Credit Card','2025-06-05',  'Paid');

-- 3
UPDATE Customer
SET customer_phone = '0999888777'
WHERE customer_id = 'C001';

-- 4
UPDATE Product
SET stock_quantity = stock_quantity + 50, product_price = product_price * 1.1
WHERE product_id = 'P003';
-- 5
DELETE FROM Payment
WHERE payment_status = 'Pending';

DELETE FROM Payment
WHERE payment_status = 'Banking';

-- 6
SELECT product_id, product_name, product_price FROM Product WHERE category = 'Electronics';

-- 7 
SELECT customer_name, customer_email, customer_address FROM Customer WHERE customer_name LIKE 'Nguyen%';

-- 8 
SELECT order_id, order_date, total_amount FROM Orders ORDER BY total_amount DESC;

-- 9
SELECT * FROM Payment ORDER BY payment_date DESC LIMIT 3;

-- 10
SELECT product_id, product_name FROM Product LIMIT 3 OFFSET 2;

-- 11
SELECT order_id, customer_name, product_name, total_amount 
FROM Orders o 
JOIN Customer c ON c.customer_id = o.customer_id
JOIN Product p ON p.product_id = o.product_id
WHERE total_amount > 1000;

-- 12. 
-- 13. 
SELECT category , SUM(total_amount) AS Total_Revenue
FROM Orders o
JOIN Product p ON P.product_id = o.product_id
GROUP BY category;

-- 14.
SELECT customer_name, COUNT(order_id) AS Order_Count
FROM Orders o 
JOIN Customer c ON c.customer_id = o.customer_id
GROUP BY customer_name
HAVING Order_Count >= 2;

-- 15.
SELECT order_id, customer_name, total_amount 
FROM Orders o
JOIN Customer c ON c.customer_id = o.customer_id
WHERE total_amount >(SELECT AVG(total_amount) FROM Orders );

-- 16 
SELECT customer_name, customer_phone 
FROM Customer 
WHERE customer_id IN 
(SELECT customer_id 
FROM Product p 
JOIN Customer c ON c.customer_id = p.customer_id 
WHERE category = 'Electronics');

-- 17
SELECT order_id, customer_name, product_name, payment_method, payment_status 
FROM Orders o 
JOIN Customer c ON c.customer_id = o.customer_id
JOIN Product p ON p.product_id = o.product_id
JOIN Payment pa ON pa.order_id = o.order_id;