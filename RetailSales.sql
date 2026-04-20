CREATE DATABASE RetailSales;
USE RetailSales;

CREATE TABLE Customers(
customer_id INT PRIMARY KEY,
name VARCHAR(25) NOT NULL,
city VARCHAR(25) NOT NULL);

CREATE TABLE Products(
product_id INT PRIMARY KEY,
name VARCHAR(25) NOT NULL,
category VARCHAR(25) NOT NULL,
price DECIMAL(10,2) NOT NULL);

CREATE TABLE Orders(
order_id INT PRIMARY KEY,
customer_id INT NOT NULL,
date DATE NOT NULL,
FOREIGN KEY(customer_id) REFERENCES Customers(Customer_id)
);

CREATE TABLE Order_Items(
order_id INT,
product_id INT,
quantity INT NOT NULL,
PRIMARY KEY (order_id, product_id),
FOREIGN KEY (order_id) references orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id));
  
-- Populating the tables: 

-- 1. Customers Table

INSERT INTO Customers (customer_id, name, city) VALUES
(1, 'Alice', 'New York'),
(2, 'Bob', 'Los Angeles'),
(3, 'Charlie', 'Chicago'),
(4, 'David', 'Houston'),
(5, 'Eva', 'Phoenix'),
(6, 'Frank', 'Dallas'),
(7, 'Grace', 'San Diego'),
(8, 'Helen', 'San Jose'),
(9, 'Ian', 'Austin'),
(10, 'Jack', 'Seattle');
 
-- 2. PRODUCTS TABLE 

INSERT INTO Products (product_id, name, category, price) VALUES
(101, 'Laptop', 'Electronics', 1200.00),
(102, 'Phone', 'Electronics', 800.00),
(103, 'Tablet', 'Electronics', 500.00),
(104, 'Chair', 'Furniture', 150.00),
(105, 'Desk', 'Furniture', 300.00),
(106, 'Headphones', 'Accessories', 200.00),
(107, 'Monitor', 'Electronics', 350.00),
(108, 'Keyboard', 'Accessories', 100.00),
(109, 'Mouse', 'Accessories', 50.00),
(110, 'Bookshelf', 'Furniture', 250.00);

-- 3. ORDERS TABLE

INSERT INTO Orders (order_id, customer_id, date) VALUES
(1001, 5, '2024-01-10'),
(1002, 3, '2024-01-12'),
(1003, 1, '2024-01-15'),
(1004, 4, '2024-02-05'),
(1005, 3, '2024-02-10'),
(1006, 2, '2024-02-18'),
(1007, 1, '2024-03-03'),
(1008, 1, '2024-03-12'),
(1009, 2, '2024-04-08'),
(1010, 4, '2024-04-20'); 

-- 4. ORDER_ITEMS TABLE 

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1001, 101, 1),
(1001, 104, 2),
(1002, 102, 1),
(1002, 109, 2),
(1003, 103, 1),
(1003, 108, 1),
(1004, 101, 1),
(1004, 107, 2),
(1005, 105, 1),
(1005, 104, 1),
(1006, 106, 2),
(1006, 109, 1),
(1007, 107, 1),
(1007, 108, 2),
(1008, 102, 1),
(1008, 103, 1),
(1009, 110, 1),
(1009, 104, 3),
(1010, 101, 1),
(1010, 106, 1);
 
-- Data Analysis

-- 1.Find top-selling products

SELECT P.*, SUM(O.quantity) AS total_quantity
FROM order_items O JOIN products P ON O.product_id = P.product_id
GROUP BY O.product_id 
ORDER BY total_quantity DESC; 
 
-- 2. Identify most valuable customers

Select C.*, SUM(OI.quantity*P.price) as total_revenue
From orders O join order_items OI on O.order_id = OI.order_id
join Products P on P.product_id = OI.product_id
join Customers C on C.customer_id = o.customer_id
group by O.customer_id, C.name
order by total_revenue desc;
 
-- 3. Monthly revenue calculation

SELECT DATE_FORMAT(O.date, '%M %Y') AS month_year, SUM(P.price * OI.quantity) AS total_revenue
FROM Orders O 
JOIN Order_items OI ON O.order_id = OI.order_id
JOIN Products P ON P.product_id = OI.product_id
GROUP BY month_year
ORDER BY MIN(O.date);
 
-- 4. Category-wise sales analysis

SELECT P.category, SUM(P.price * OI.quantity) AS total_revenue
FROM products P JOIN order_items OI ON P.product_id = OI.product_id
GROUP BY P.category
ORDER BY total_revenue DESC;

-- 5. Detect inactive customers

SELECT C.customer_id, C.name, MAX(O.date) AS last_order_date
FROM Customers C LEFT JOIN Orders O ON C.customer_id = O.customer_id
GROUP BY C.customer_id, C.name 
ORDER BY last_order_date;
